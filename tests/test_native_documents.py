"""Run native Docassemble PDF integration checks inside the local container."""
from pathlib import Path
from tempfile import TemporaryDirectory
from types import SimpleNamespace
import importlib.util
import json
import shutil
import subprocess
import unittest
import yaml
from pypdf import PdfReader
from PIL import Image, ImageDraw

ROOT = Path(__file__).resolve().parents[1]
DATA = ROOT / 'docassemble/ApplicationForNameChange/data'
BLOCKS = list(yaml.safe_load_all((DATA / 'questions/native_documents.yml').read_text(encoding='utf-8')))


class NativeConfiguration(unittest.TestCase):
    def test_attachments_use_native_flattening_and_bounded_helvetica(self):
        for name in ('Application_for_name_change.yml', 'fee_waiver_pdf.yml'):
            blocks = yaml.safe_load_all((DATA / 'questions' / name).read_text(encoding='utf-8'))
            attachment = next(b['attachment'] for b in blocks if b and b.get('attachment', {}).get('pdf template file'))
            self.assertEqual(attachment['editable'], "i != 'final'")
            self.assertTrue(attachment['pdftk'])
            self.assertIn('native_pdf_font', attachment['rendering font'])
        for filename in ('Application_for_name_change.pdf', 'FEE102.pdf'):
            reader = PdfReader(DATA / 'templates' / filename)
            for page in reader.pages:
                for ref in page.get('/Annots', []):
                    widget = ref.get_object()
                    if widget.get('/FT') == '/Tx':
                        self.assertEqual(widget['/DA'], '/Helv 10 Tf 0 g')
                        if not int(widget.get('/Ff', 0)) & 4096:
                            self.assertLessEqual(float(widget['/Rect'][3])-float(widget['/Rect'][1]), 14.01)
        self.assertFalse((DATA.parent / 'document_layout.py').exists())
        self.assertFalse((DATA.parent / 'pdf_layout.py').exists())

    def test_extra_household_rows_reach_help_before_mapping(self):
        code = next(b['code'] for b in BLOCKS if b and 'native_fee_capacity_checked = True' in b.get('code', ''))
        class Help(Exception): pass
        def ask(event):
            self.assertEqual(event, 'native_form_capacity_help')
            raise Help()
        state = dict(fee_financial_details=True, fee_full_details=False,
                     fee_household_people=[SimpleNamespace(relationship='child', monthly_take_home=0)]*8, force_ask=ask)
        with self.assertRaises(Help): exec(code, state)


try:
    NATIVE = importlib.util.find_spec('docassemble.base.pdftk') is not None
except ModuleNotFoundError:
    NATIVE = False


@unittest.skipUnless(NATIVE, 'Native Docassemble PDF engine runs in Docker')
class NativePDF(unittest.TestCase):
    def setUp(self):
        from docassemble.base.config import daconfig
        daconfig['system version'] = '1.10.7'
        from docassemble.base import pdftk
        self.engine = pdftk
        self.folder = TemporaryDirectory()
        self.addCleanup(self.folder.cleanup)

    def render(self, template, values, name, font='LiberationSans-Regular.ttf', editable=False, images=None):
        result = self.engine.fill_template(str(DATA / 'templates' / template),
                    data_strings=[(k, str(v)) for k, v in values.items()], editable=editable,
                    use_pdftk=True, replacement_font=str(DATA / 'static/fonts' / font), images=images)
        path = Path(self.folder.name) / name
        shutil.move(result, path)
        reader = PdfReader(path)
        self.assertEqual(len(reader.pages), 6)
        if not editable:
            self.assertFalse(reader.get_fields())
            self.assertFalse(any(a.get_object().get('/Subtype') == '/Widget' for p in reader.pages for a in p.get('/Annots', [])))
        return path

    def test_all_five_dobs_unicode_and_minor_signature_stay_on_court_pages(self):
        from pdf_assertions import field_text
        from check_rendered_application import check
        values = {'users1_name_first': 'Robin', 'users1_name_last': 'Dvořák',
                  'minor_fourteen_years_old_name_full': 'Avery Original',
                  'minor_typed_signature': '/s/ Avery Original', 'minor_signature_date': '12/04/2026'}
        dates = ['01/02/2010', '02/29/2012', '12/31/2013', '09/08/2014', '10/11/2015']
        values.update({f'children{i}_birthdate': d for i, d in enumerate(dates, 1)})
        path = self.render('Application_for_name_change.pdf', values, 'Application_for_name_change.pdf')
        check(path)
        for i, d in enumerate(dates, 1): self.assertEqual(field_text(path, f'children{i}_birthdate'), d)
        text = subprocess.check_output(['pdftotext', str(path), '-']).decode('utf-8')
        self.assertIn('Dvořák', text)
        self.assertIn('/s/ Avery Original', text)

    def test_native_fee_flattening_x_checkboxes_and_unicode(self):
        from pdf_assertions import field_text
        values = {'applicant_name': '美咲 山田', 'fee_signature_text': '/s/ 美咲 山田', 'income_job': 'Yes', 'income_other': 'No', 'expense_housing': '2000.00'}
        path = self.render('FEE102.pdf', values, 'fee_waiver_affidavit.pdf', font='NotoSansSC-Regular.ttf')
        self.assertEqual(field_text(path, 'income_job'), '/Yes')
        self.assertEqual(field_text(path, 'income_other'), '/Off')
        self.assertEqual(field_text(path, 'expense_housing'), '2000.00')
        text = subprocess.check_output(['pdftotext', str(path), '-']).decode('utf-8')
        self.assertIn('美咲', text)
        self.assertIn('山田', text)

    def test_native_drawn_signatures_are_on_existing_signing_pages(self):
        image = Image.new('RGB', (400, 80), 'white')
        ImageDraw.Draw(image).line([(10,60),(60,10),(90,65),(170,20),(290,55),(380,30)], fill='black', width=3)
        signature = Path(self.folder.name) / 'signature.png'; image.save(signature)
        for template, names in [('Application_for_name_change.pdf', ['applicant_drawn_signature', 'minor_drawn_signature']), ('FEE102.pdf', ['fee_drawn_signature'])]:
            path = self.render(template, {}, template, images=[(n, {'fullpath': str(signature)}) for n in names])
            source, final = PdfReader(DATA / 'templates' / template), PdfReader(path)
            self.assertEqual(len(final.pages[5].images), len(source.pages[5].images)+len(names))
            for i in range(5): self.assertEqual(len(final.pages[i].images), len(source.pages[i].images))

    def test_native_previews_retain_fields_for_review_fingerprints(self):
        path = self.render('FEE102.pdf', {'applicant_name': 'Robin Dvořák'}, 'preview.pdf', editable=True)
        self.assertEqual(PdfReader(path).get_fields()['applicant_name']['/V'], 'Robin Dvořák')

    def test_long_answers_stop_before_final_download_without_changing_the_answer(self):
        code = next(b['code'] for b in BLOCKS if b and 'native_pdf_fit_checked = True' in b.get('code', ''))
        geometry = json.loads((DATA / 'sources/native_pdf_fields.json').read_text())
        class Help(Exception): pass
        def ask(event):
            self.assertEqual(event, 'native_form_capacity_help')
            raise Help()
        for template, field, answer, fits in [('Application_for_name_change.pdf', 'users1_name_first', 'Robin', True),
                                            ('Application_for_name_change.pdf', 'users1_name_first', 'START ' + 'Lengthy declaration. '*300 + ' END', False),
                                            ('Application_for_name_change.pdf', 'name_of_person_and_description_of_person_with_claim_interest_or_lien', 'Robin Original. Lot 1, Block 2, Example Addition, Ramsey County.', True),
                                            ('Application_for_name_change.pdf', 'name_of_person_and_description_of_person_with_claim_interest_or_lien', 'Robin Original. ' + 'Lot 1, Block 2, Example Addition, Ramsey County. '*30, False),
                                            ('FEE102.pdf', 'applicant_name', 'Robin', True)]:
            preview = self.render(template, {field: answer}, 'preview.pdf', editable=True)
            document = SimpleNamespace(title='Application for Name Change', as_pdf=lambda key: SimpleNamespace(path=lambda: str(preview)))
            person = SimpleNamespace(packet_signature_output='', packet_signed_date='', packet_signed_place='')
            fee_document = document if template == 'FEE102.pdf' else object()
            state = dict(native_pdf_font='LiberationSans-Regular.ttf', native_pdf_geometry=geometry,
                         path_and_mimetype=lambda ref: (str(DATA / 'static/fonts/LiberationSans-Regular.ttf'), None),
                         users=[person], spouse_included=False, native_minor_signers=[], county_and_state_where_signed='',
                         native_capacity_documents=[document], Fee_waiver_affidavit=fee_document, force_ask=ask)
            if fits:
                exec(code, state)
                self.assertTrue(state['native_pdf_fit_checked'])
                import pickle
                saved = {k: v for k, v in state.items() if k.startswith('native_') and k not in ('native_capacity_documents', 'native_document')}
                self.assertEqual(pickle.loads(pickle.dumps(saved))['native_values'], state['native_values'])
            else:
                with self.assertRaises(Help): exec(code, state)
                self.assertEqual(PdfReader(preview).get_fields()[field]['/V'], answer)


if __name__ == '__main__': unittest.main()

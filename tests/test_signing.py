from io import BytesIO
from pathlib import Path
from tempfile import TemporaryDirectory
from types import SimpleNamespace
import unittest
import ast
import yaml

from pypdf import PdfReader, PdfWriter
from pypdf.generic import NameObject, TextStringObject
from reportlab.pdfgen.canvas import Canvas

from docassemble.ApplicationForNameChange.signing import packet_fingerprint, clear_packet_signatures
from docassemble.ApplicationForNameChange.pdf_layout import checkbox_appearance, repair_application


class PacketSigning(unittest.TestCase):
    def test_signature_change_actions_clear_consent_and_limit_person_arguments(self):
        source = Path(__file__).resolve().parents[1] / 'docassemble/ApplicationForNameChange/data/questions/signatures.yml'
        blocks = [block for block in yaml.safe_load_all(source.read_text(encoding='utf-8')) if block]
        people = [SimpleNamespace(instanceName='users[0]')]
        for requested in ['users[0]', 'spouses[99]']:
            cleared, asked = [], []
            state = dict(signature_timing='now', signature_people=people,
                         action_argument=lambda key: requested,
                         clear_packet_signatures=lambda people, undefine: cleared.extend(people),
                         undefine=lambda name: None, force_ask=asked.append)
            code = next(block['code'] for block in blocks if block.get('event') == 'change_packet_person_signature')
            exec(code, state)
            if requested == 'users[0]':
                self.assertEqual(cleared, people)
                self.assertEqual(asked, ['users[0].packet_signature_method'])
            else:
                self.assertFalse(cleared)
                self.assertEqual(asked, ['review_packet_signatures'])

    def test_changed_packet_requires_updated_draft_review_before_resigning(self):
        source = Path(__file__).resolve().parents[1] / 'docassemble/ApplicationForNameChange/data/questions/Application_for_name_change.yml'
        flow = next(block['code'] for block in yaml.safe_load_all(source.read_text(encoding='utf-8')) if block and block.get('mandatory'))
        branch = next(node for node in ast.walk(ast.parse(flow)) if isinstance(node, ast.If) and 'signed_packet_context != current_signature_context' in ast.unparse(node.test))
        code = compile(ast.fix_missing_locations(ast.Module(body=[branch], type_ignores=[])), str(source), 'exec')
        for previous, reset, review in [(None, True, False), ('old', True, True), ('new', False, False)]:
            with self.subTest(previous=previous):
                cleared = []
                state = dict(current_signature_context='new', signature_timing='now', packet_people=[], clear_packet_signatures=lambda people, undefine: cleared.append(True))
                state['defined'] = lambda name: name in state
                state['undefine'] = lambda name: state.pop(name, None)
                if previous is not None:
                    state['signed_packet_context'] = previous
                if review:
                    with self.assertRaises(NameError):
                        exec(code, state)
                    self.assertNotIn('signature_timing', state)
                else:
                    exec(code, state)
                    self.assertEqual(state['signature_timing'], 'now')
                self.assertEqual(bool(cleared), reset)
                self.assertEqual(state['signed_packet_context'], 'new')

    def test_application_signature_widgets_belong_to_the_signing_page(self):
        path = Path(__file__).resolve().parents[1] / 'docassemble/ApplicationForNameChange/data/templates/Application_for_name_change.pdf'
        reader = PdfReader(path)
        signatures = [ref.get_object() for ref in reader.pages[5]['/Annots']
                      if ref.get_object().get('/FT') == '/Sig']
        self.assertEqual(len(signatures), 2)
        for widget in signatures:
            self.assertEqual(widget['/P'].indirect_reference, reader.pages[5].indirect_reference)

    def test_final_output_removes_only_image_placement_widgets_and_remains_editable(self):
        path = Path(__file__).resolve().parents[1] / 'docassemble/ApplicationForNameChange/data/templates/Application_for_name_change.pdf'
        with TemporaryDirectory() as folder:
            output = Path(folder) / 'output.pdf'
            repair_application(path, output)
            original = PdfReader(path).get_fields()
            final = PdfReader(output).get_fields()
            self.assertEqual(set(original) - set(final), {'applicant_drawn_signature', 'spouse_drawn_signature'})
            self.assertTrue(any(field['/FT'] == '/Tx' for field in final.values()))
            self.assertTrue(any(field['/FT'] == '/Btn' for field in final.values()))
            for page in PdfReader(output).pages:
                self.assertFalse(any(ref.get_object().get('/FT') == '/Sig' for ref in page.get('/Annots', [])))

    def test_review_fingerprint_ignores_metadata_but_catches_checkbox_and_name_edits(self):
        with TemporaryDirectory() as folder:
            paths = [Path(folder) / name for name in ['original.pdf', 'metadata.pdf', 'checkbox.pdf', 'name.pdf']]
            buffer = BytesIO()
            canvas = Canvas(buffer)
            canvas.drawString(72, 740, 'Application for Name Change')
            canvas.acroForm.checkbox(name='request', x=72, y=700, checked=True)
            canvas.acroForm.textfield(name='new_name', x=100, y=650, value='Robin Newname')
            canvas.showPage(); canvas.save()
            for index, path in enumerate(paths):
                writer = PdfWriter(); writer.clone_document_from_reader(PdfReader(buffer))
                writer.add_metadata({'/CreationDate': str(index)})
                if index in (2, 3):
                    field = writer.pages[0]['/Annots'][index - 2].get_object()
                    field[NameObject('/V')] = NameObject('/Off') if index == 2 else TextStringObject('Robin Reviewed')
                writer.write(path)
            hashes = [packet_fingerprint([('application', path)]) for path in paths]
            self.assertEqual(hashes[0], hashes[1])
            self.assertNotEqual(hashes[0], hashes[2])
            self.assertNotEqual(hashes[0], hashes[3])

    def test_signature_reset_targets_each_person_without_changing_names(self):
        removed = []
        people = [SimpleNamespace(instanceName='users[0]'), SimpleNamespace(instanceName='children[2]')]
        clear_packet_signatures(people, removed.append)
        self.assertIn('users[0].packet_signature_consent', removed)
        self.assertIn('children[2].packet_signature_image', removed)
        self.assertFalse(any('.name.' in item for item in removed))

    def test_checked_mark_is_two_crossing_lines_not_a_tick(self):
        writer = PdfWriter()
        checked = checkbox_appearance(writer, [0, 0, 10, 10], True).get_object().get_data()
        unchecked = checkbox_appearance(writer, [0, 0, 10, 10], False).get_object().get_data()
        self.assertIn(b'1.6 1.6 m 8.4 8.4 l 1.6 8.4 m 8.4 1.6 l', checked)
        self.assertNotIn(b' l', unchecked)

    def test_each_minor_gets_only_their_selected_signature(self):
        from test_pdf_layout import PortableApplication
        with TemporaryDirectory() as folder:
            source, output = [Path(folder) / name for name in ('source.pdf', 'signed.pdf')]
            PortableApplication().source(source, {'name': 'Parent Example'})
            repair_application(source, output, [
                dict(name='Avery Original', signature='/s/ Avery Original', date='December 1, 2026', place='Hennepin County, Minnesota'),
                dict(name='Casey Original', signature='', date='', place=''),
            ])
            text = '\n'.join(page.extract_text() for page in PdfReader(output).pages)
            self.assertIn('/s/ Avery Original', text)
            self.assertNotIn('/s/ Casey Original', text)
            self.assertIn('Hennepin County, Minnesota', text)


if __name__ == '__main__':
    unittest.main()

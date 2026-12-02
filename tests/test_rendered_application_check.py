"""Exercise the independent CI checker on current signing output and broken fields."""
from pathlib import Path
from tempfile import TemporaryDirectory
import unittest

from pypdf import PdfReader, PdfWriter
from pypdf.generic import NameObject, TextStringObject

from check_rendered_application import check, TEMPLATE, IMAGE_PLACEMENT_FIELDS
from docassemble.ApplicationForNameChange.pdf_layout import repair_application


class RenderedApplicationCheck(unittest.TestCase):
    def test_current_signature_output_passes_the_complete_pdf_check(self):
        with TemporaryDirectory() as folder:
            output = Path(folder) / 'application.pdf'
            repair_application(TEMPLATE, output)
            result = check(output)
            expected = set(PdfReader(TEMPLATE).get_fields()) - IMAGE_PLACEMENT_FIELDS
            self.assertEqual(result['fields'], len(expected))
            self.assertGreater(result['checkbox_states'], 0)

    def test_same_field_count_with_a_missing_answer_is_rejected(self):
        with TemporaryDirectory() as folder:
            output, broken = [Path(folder) / name for name in ('application.pdf', 'broken.pdf')]
            repair_application(TEMPLATE, output)
            writer = PdfWriter(clone_from=output)
            field = writer.root_object['/AcroForm']['/Fields'][0].get_object()
            missing = str(field['/T'])
            field[NameObject('/T')] = TextStringObject('unexpected_replacement')
            writer.write(broken)
            with self.assertRaisesRegex(AssertionError, 'field mismatch') as error:
                check(broken)
            self.assertIn(missing, str(error.exception))
            self.assertIn('unexpected_replacement', str(error.exception))

    def test_changed_field_type_is_rejected(self):
        with TemporaryDirectory() as folder:
            output, broken = [Path(folder) / name for name in ('application.pdf', 'broken.pdf')]
            repair_application(TEMPLATE, output)
            writer = PdfWriter(clone_from=output)
            field = writer.root_object['/AcroForm']['/Fields'][0].get_object()
            field[NameObject('/FT')] = NameObject('/Btn' if field['/FT'] == '/Tx' else '/Tx')
            writer.write(broken)
            with self.assertRaisesRegex(AssertionError, 'field type changed'):
                check(broken)


if __name__ == '__main__':
    unittest.main()

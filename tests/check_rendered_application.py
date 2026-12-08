"""Independently check the native final application's structure and content."""
import argparse
import json
from pathlib import Path
from pypdf import PdfReader

TEMPLATE = Path(__file__).resolve().parents[1] / 'docassemble/ApplicationForNameChange/data/templates/Application_for_name_change.pdf'


def check(path):
    reader = PdfReader(path)
    assert len(reader.pages) == 6, 'Application must retain exactly six court pages'
    assert not reader.get_fields(), 'Final output retains editable fields'
    assert not any(ref.get_object().get('/Subtype') == '/Widget'
                   for page in reader.pages for ref in page.get('/Annots', [])), 'Final output retains widgets'
    form = reader.trailer['/Root'].get('/AcroForm')
    assert not form or not form.get_object().get('/Fields'), 'Final form tree retains fields'
    assert 'Application for Name Change' in reader.pages[0].extract_text(), 'Court form text is missing'
    assert all(page.extract_text().strip() for page in reader.pages), 'Empty page'
    return dict(fields=0, flattened=True, pages=6)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('pdf')
    print(json.dumps(check(parser.parse_args().pdf)))

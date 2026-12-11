"""Read visible answers from flattened PDFs, without rendering metadata."""
import json
from pathlib import Path
import subprocess
import sys
import tempfile
import xml.etree.ElementTree as ET
from decimal import Decimal
from PIL import Image

ROOT = Path(__file__).resolve().parents[1]
GEOMETRY = json.loads((ROOT / 'docassemble/ApplicationForNameChange/data/sources/native_pdf_fields.json').read_text())


def field_text(path, name):
    template = 'FEE102.pdf' if 'fee_' in Path(path).name.lower() else 'Application_for_name_change.pdf'
    field = GEOMETRY[template][name]
    x1, y1, x2, y2 = field['rect']
    if field['kind'] == '/Btn':
        with tempfile.TemporaryDirectory() as folder:
            prefix = str(Path(folder) / 'box')
            subprocess.run(['pdftoppm', '-f', str(field['page']), '-singlefile', '-scale-to', '1584', '-png', str(path), prefix], check=True, stdout=subprocess.DEVNULL, stderr=subprocess.PIPE)
            image = Image.open(prefix + '.png').convert('L')
            scale = image.height / 792
            crop = image.crop(((x1+(x2-x1)*.35)*scale, (792-y2+(y2-y1)*.35)*scale,
                               (x2-(x2-x1)*.35)*scale, (792-y1-(y2-y1)*.35)*scale))
            return '/Yes' if min(crop.getdata()) < 100 else '/Off'
    root = ET.fromstring(subprocess.check_output(['pdftotext', '-bbox-layout', str(path), '-']))
    page = root.findall('.//{*}page')[field['page']-1]
    height = float(page.attrib['height'])
    words = []
    for word in page.findall('.//{*}word'):
        a = word.attrib
        cx = (float(a['xMin']) + float(a['xMax'])) / 2
        cy = (float(a['yMin']) + float(a['yMax'])) / 2
        if x1 <= cx <= x2 and height-y2 <= cy <= height-y1:
            words.append(word.text or '')
    return ' '.join(words)


if __name__ == '__main__':
    path, operation, expected = sys.argv[1:]
    if operation in ('expenses', 'equity'):
        names = [n for n in GEOMETRY['FEE102.pdf'] if
                 (n.startswith('expense_') and not n.endswith('_description') if operation == 'expenses' else n.endswith('_equity'))]
        amounts = [field_text(path, n) for n in names]
        actual = sum((Decimal(v) for v in amounts if v), Decimal(0))
        assert actual == Decimal(expected), str(actual)
    else:
        actual = field_text(path, operation)
        assert actual == expected, repr(actual) + ' != ' + repr(expected)

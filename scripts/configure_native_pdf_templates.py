"""Build-time PDF field styles for native Docassemble filling; never used at runtime."""
from pathlib import Path
import json
from pypdf import PdfReader, PdfWriter
from pypdf.generic import (ArrayObject, BooleanObject, DecodedStreamObject, DictionaryObject,
                           FloatObject, NameObject, NumberObject, TextStringObject)

ROOT = Path(__file__).resolve().parents[1]
DATA = ROOT / 'docassemble/ApplicationForNameChange/data'


def checkbox_appearance(writer, rect, checked):
    width, height = float(rect[2]-rect[0]), float(rect[3]-rect[1])
    stream = DecodedStreamObject()
    content = (f'1.1 w {width*.16} {height*.16} m {width*.84} {height*.84} l S '
               f'{width*.16} {height*.84} m {width*.84} {height*.16} l S') if checked else ''
    stream.set_data(content.encode('ascii'))
    stream.update({NameObject('/Type'):NameObject('/XObject'),NameObject('/Subtype'):NameObject('/Form'),
                   NameObject('/BBox'):ArrayObject([FloatObject(n) for n in (0,0,width,height)]),
                   NameObject('/Resources'):DictionaryObject()})
    return writer._add_object(stream)


def configure(path, minor=False):
    writer = PdfWriter(clone_from=path)
    form = writer.root_object['/AcroForm']
    fonts = form.setdefault(NameObject('/DR'),DictionaryObject()).setdefault(NameObject('/Font'),DictionaryObject())
    fonts[NameObject('/Helv')] = writer._add_object(DictionaryObject({NameObject('/Type'):NameObject('/Font'),
        NameObject('/Subtype'):NameObject('/Type1'),NameObject('/BaseFont'):NameObject('/Helvetica'),
        NameObject('/Encoding'):NameObject('/WinAnsiEncoding')}))
    if minor:
        names = set(writer.get_fields() or {})
        for name, kind, rect in [('minor_typed_signature','/Tx',[335,225.2,540,239.2]),
                                  ('minor_drawn_signature','/Sig',[335,225.2,540,249.2]),
                                  ('minor_signature_date','/Tx',[101,225.2,218,239.2])]:
            if name in names:
                continue
            widget = DictionaryObject({NameObject('/Type'):NameObject('/Annot'),NameObject('/Subtype'):NameObject('/Widget'),
                NameObject('/FT'):NameObject(kind),NameObject('/T'):TextStringObject(name),
                NameObject('/TU'):TextStringObject(name.replace('_',' ').capitalize()),NameObject('/F'):NumberObject(4),
                NameObject('/Rect'):ArrayObject([FloatObject(n) for n in rect]),NameObject('/P'):writer.pages[5].indirect_reference})
            ref=writer._add_object(widget)
            form['/Fields'].append(ref);writer.pages[5]['/Annots'].append(ref)
    fields = {}
    for page_number,page in enumerate(writer.pages,1):
        for ref in page.get('/Annots',[]):
            widget = ref.get_object();field=widget
            while '/T' not in field and '/Parent' in field:
                field=field['/Parent']
            if '/T' not in field:
                continue
            kind=str(field.get('/FT'));rect=widget['/Rect']
            multiline=bool(int(field.get('/Ff',0)) & 4096)
            field.pop('/NameChangeLineHeight', None)
            if kind=='/Tx':
                field[NameObject('/DA')]=TextStringObject('/Helv 10 Tf 0 g')
                widget[NameObject('/DA')]=TextStringObject('/Helv 10 Tf 0 g')
                if not multiline:
                    rect[3]=FloatObject(min(float(rect[3]),float(rect[1])+14))
            elif kind=='/Btn':
                states=set(widget.get('/AP',{}).get('/N',{})) | {'/Off'}
                widget[NameObject('/AP')]=DictionaryObject({NameObject('/N'):DictionaryObject({
                    NameObject(state):checkbox_appearance(writer,rect,state!='/Off') for state in states})})
            fields[str(field['/T'])]=dict(page=page_number,rect=[float(n) for n in rect],kind=kind,multiline=multiline)
    form[NameObject('/NeedAppearances')]=BooleanObject(True)
    writer.write(path)
    return fields


def build():
    fields = {name:configure(DATA/'templates'/name,minor=name.startswith('Application_'))
              for name in ['Application_for_name_change.pdf','FEE102.pdf']}
    (DATA/'sources/native_pdf_fields.json').write_text(json.dumps(fields,indent=2)+'\n',encoding='utf-8')
    # The coverage ranges let YAML choose a native rendering font without
    # silently dropping characters. Font parsing happens only at build time.
    from reportlab.pdfbase.ttfonts import TTFont
    coverage={}
    for name in ['LiberationSans-Regular.ttf','NotoSansSC-Regular.ttf']:
        chars=sorted(c for c,glyph in TTFont('Coverage',str(DATA/'static/fonts'/name)).face.charToGlyph.items() if glyph)
        ranges=[]
        for c in chars:
            if ranges and c==ranges[-1][1]+1:
                ranges[-1][1]=c
            else:
                ranges.append([c,c])
        coverage[name]=ranges
    (DATA/'sources/native_font_coverage.json').write_text(json.dumps(coverage)+'\n',encoding='utf-8')


if __name__=='__main__':
    build()

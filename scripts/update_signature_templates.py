"""Add optional signatures only to the signer's own pre-filing documents."""
from pathlib import Path
from docx import Document


def expression(person, attribute, blank=''):
    # Preview versions must remain unsigned, including after a previous signing.
    value = f"({person}.{attribute} | default(''))"
    if attribute == 'packet_signature_output':
        value = f"({value} if {value} is string else {person}.{attribute}.show(width='1.5in'))"
    if blank:
        value += f" or '{blank}'"
    return "{{ (" + value + ") if (i | default('final')) == 'final' else '" + blank + "' }}"


def update_templates(folder):
    path = folder / 'criminal_history_releases.docx'
    doc = Document(path)
    matches = [p for p in doc.paragraphs if p.text.startswith('Your Signature')]
    assert len(matches) == 1
    matches[0].text = 'Your Signature: ' + expression('person', 'packet_signature_output', '__________________________')
    doc.save(path)
    path = folder / 'inmate_name_change_affidavit.docx'
    doc = Document(path)
    matches = [p for p in doc.paragraphs if p.text.strip().startswith('Dated:')]
    assert len(matches) == 1
    matches[0].text = 'Dated: ' + expression('users[0]', 'packet_signed_date', '____________________')
    matches = [p for p in doc.paragraphs if p.text.strip().startswith('Signature')]
    assert len(matches) == 1
    matches[0].text = 'Signature: ' + expression('users[0]', 'packet_signature_output', '__________________________')
    location = 'County and state where signed: ' + expression('users[0]', 'packet_signed_place', '____________________')
    existing = [p for p in doc.paragraphs if p.text.startswith('County and state where signed:')]
    if existing:
        existing[0].text = location
    else:
        next_p = matches[0]._p.getnext()
        from docx.text.paragraph import Paragraph
        Paragraph(next_p, matches[0]._parent).insert_paragraph_before(location)
    doc.save(path)


if __name__ == '__main__':
    update_templates(Path(__file__).resolve().parents[1] / 'docassemble/ApplicationForNameChange/data/templates')

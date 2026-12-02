"""Keep signatures tied to the reviewed packet, without signing for other people."""
import hashlib
import json

from pypdf import PdfReader

__all__ = ['packet_fingerprint', 'clear_packet_signatures']


def packet_fingerprint(files):
    """Hash visible draft content and canonical fields, ignoring PDF metadata.

    Text alone misses checkbox selections and values in unflattened widgets.
    Drafts never include signatures, so signing itself does not change this hash.
    """
    documents = []
    for name, path in files:
        reader = PdfReader(path)
        documents.append({
            'name': name,
            'pages': [page.extract_text() for page in reader.pages],
            'fields': {name: str(field.get('/V', ''))
                       for name, field in (reader.get_fields() or {}).items()},
        })
    return hashlib.sha256(json.dumps(documents, sort_keys=True, ensure_ascii=False).encode('utf-8')).hexdigest()


def clear_packet_signatures(people, undefine):
    for person in people:
        for attribute in ('packet_signature_method', 'packet_signature_image',
                          'packet_signature_consent', 'packet_signature_place',
                          'packet_signature_date'):
            undefine(person.instanceName + '.' + attribute)

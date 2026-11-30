from pathlib import Path
import unittest

from mako.template import Template
import yaml


QUESTIONS = Path(__file__).resolve().parents[1] / 'docassemble/ApplicationForNameChange/data/questions/Application_for_name_change.yml'


def review_template(field):
    blocks = yaml.safe_load_all(QUESTIONS.read_text(encoding='utf-8'))
    review = next(block['review'] for block in blocks if block and block.get('event') == 'review_Application_for_name_change')
    return Template(next(item['button'] for item in review if item.get('Edit') == field))


class ReviewNames(unittest.TestCase):
    def test_adult_review_uses_edited_fields_before_resume(self):
        text = review_template('request_for_applicant_name_change').render(
            request_for_applicant_name_change=True, applicant_requested_name='Robin Oldcached',
            users1_name_first_change='Robin', users1_name_middle_change='', users1_name_last_change='Reviewed')
        self.assertIn('Robin Reviewed', text)
        self.assertNotIn('Oldcached', text)

    def test_birth_record_review_uses_edited_fields_before_resume(self):
        text = review_template('request_for_applicant_name_change_on_birth_record').render(
            request_for_applicant_name_change_on_birth_record=True, birth_requested_name='Robin Oldcached',
            users1_name_first_change_birth_record='Robin', users1_name_middle_change_birth_record='',
            users1_name_last_change_birth_record='Reviewed')
        self.assertIn('Robin Reviewed', text)
        self.assertNotIn('Oldcached', text)

    def test_spouse_review_uses_edited_fields_before_resume(self):
        text = review_template('request_applicant_spouse_name_change').render(
            request_applicant_spouse_name_change=True, spouse_requested_name='Jamie Oldcached',
            spouses_name_first_change='Jamie', spouses_name_middle_change='', spouses_name_last_change='Reviewed')
        self.assertIn('Jamie Reviewed', text)
        self.assertNotIn('Oldcached', text)

    def test_unrequested_changes_do_not_ask_for_name_fields(self):
        for field in ['request_for_applicant_name_change', 'request_for_applicant_name_change_on_birth_record',
                      'request_applicant_spouse_name_change']:
            with self.subTest(field=field):
                self.assertIn('No change', review_template(field).render(**{field: False}))

import unittest
from pathlib import Path
from types import SimpleNamespace
from textwrap import dedent
import yaml

SOURCE = Path(__file__).resolve().parents[1]/'docassemble/ApplicationForNameChange/data/questions/Application_for_name_change.yml'
FLOW = next(b['code'] for b in yaml.safe_load_all(SOURCE.read_text(encoding='utf-8')) if b and b.get('mandatory'))


def rule(start, end, state, result):
    code = FLOW.split('# '+start+'.\n',1)[1].split('# '+end+'.',1)[0]
    exec(dedent(code), state)
    return state[result]


def parent_authority_route(role, basis=None, disputed=False):
    person = SimpleNamespace(name_change_parent_role=role,name_change_parent_basis=basis,name_change_authority_uncertain=disputed)
    return rule('Parent authority rule','End parent authority rule',dict(eligibility_child=person),'parent_child_referral_kind')


def parent_notice_group(statuses):
    return rule('Parent notice group rule','End parent notice group rule',
                dict(included_children=[SimpleNamespace(name_change_other_parent_status=s) for s in statuses]),'parent_notice_group_active')


def parent_notice_method(county, address_known, confirmed_method=None):
    return rule('County notice method rule','End county notice method rule',
                dict(district_court_county=county,parent_address_known=address_known,parent_service_method=confirmed_method),'parent_service_method_active')


class FamilyEligibility(unittest.TestCase):
    def test_supported_parentage_and_referrals(self):
        for basis in ('birth_certificate', 'court_order'):
            self.assertEqual(parent_authority_route('legal_parent', basis), 'supported')
            self.assertEqual(parent_authority_route('legal_parent', basis, True), 'parentage_review')
        for role in ('guardian', 'next_of_kin', 'spouse_parent', 'caregiver', 'unsure'):
            self.assertEqual(parent_authority_route(role), 'authority')
        for basis in ('other_basis', 'unsure', None):
            self.assertEqual(parent_authority_route('legal_parent', basis), 'parentage_review')

    def test_mixed_parent_groups_require_review(self):
        self.assertEqual(parent_notice_group([]), 'none')
        for status in ('one_known', 'none_unknown'):
            self.assertEqual(parent_notice_group([status] * 3), status)
        for status in ('none_unknown', 'none_known', 'joining_spouse', 'multiple', 'special', 'unsure'):
            self.assertEqual(parent_notice_group(['one_known', status]), 'notice_review')

    def test_county_notice_methods(self):
        for county in ('Hennepin', 'HENNEPIN COUNTY'):
            self.assertEqual(parent_notice_method(county, True, 'personal_service'), 'certified_mail')
            self.assertEqual(parent_notice_method(county, False), 'notice_review')
        for method in ('personal_service', 'certified_mail'):
            self.assertEqual(parent_notice_method('Ramsey', True, method), method)
        self.assertEqual(parent_notice_method('Ramsey', True, 'unsure'), 'notice_review')
        self.assertEqual(parent_notice_method('Ramsey', False), 'publication_request')

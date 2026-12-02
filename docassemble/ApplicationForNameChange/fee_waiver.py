"""Map interview answers to the official six-page FEE102 without rewriting it."""
from decimal import Decimal
import json
from pathlib import Path

__all__ = ['official_fee_values']

BENEFITS = [
    'SSI', 'MSA or Emergency MSA', 'GA or Emergency GA', 'SNAP',
    'MFIP, DWP, or Work Participation Cash Benefit', 'MinnesotaCare or Medical Assistance',
    'Medicare part D extra help or government payment of part B premiums',
    'Emergency Assistance or county crisis funds', 'Energy or Fuel Assistance',
]
INCOME_TYPES = ['job', 'unemployment', 'social_security', 'child_support', 'spousal_support', 'trust', 'other']
EXPENSES = ['housing', 'utilities', 'food', 'car_payments', 'car_insurance', 'spousal_support',
            'child_support', 'childcare', 'medical', 'phone', 'other']


def selected(value):
    if value is None:
        return set()
    if isinstance(value, dict):
        return {key for key, checked in value.items() if checked}
    return set(value.true_values())


def money(value):
    return f'{Decimal(str(value or 0)):.2f}'


def attr(item, name):
    return item[name] if isinstance(item, dict) else getattr(item, name)


def official_fee_values(data):
    specs = json.loads((Path(__file__).parent / 'data/templates/FEE102-fields.json').read_text(encoding='utf-8'))
    values = {name: False if spec['type'] == 'checkbox' else '' for name, spec in specs.items()}
    extra = []
    def overflow(ref, page, label, text):
        extra.append((ref, page, label, text))
        return '[' + ref + ']'
    for key in ['district_court_county', 'judicial_district', 'docket_number', 'packet_caption',
                'applicant_name', 'address', 'city_state_zip', 'phone', 'email']:
        values[key] = str(data.get(key) or '')
    values['case_type'] = 'Name Change'
    values['including_pleadings'] = True
    legal = bool(data.get('fee_legal_services'))
    financial = bool(data.get('fee_financial_details'))
    full = bool(data.get('fee_full_details')) and financial
    values['legal_services'] = legal
    if legal:
        values['lawyer_name'] = data.get('fee_lawyer_name') or ''
        values['lawyer_program'] = data.get('fee_lawyer_program') or ''
    else:
        assistance = data.get('fee_public_assistance')
        values['no_assistance'] = assistance == 'none'
        values['receives_assistance'] = assistance in ('listed', 'other')
        values['listed_assistance'] = assistance == 'listed'
        values['other_assistance'] = assistance == 'other'
        if assistance == 'listed':
            benefits = selected(data.get('fee_benefits'))
            for index, benefit in enumerate(BENEFITS):
                values[f'benefit_{index}'] = benefit in benefits
        if assistance == 'other':
            values['other_program'] = data.get('fee_other_program') or ''
    if financial:
        values['household_size'] = str(data['fee_household_size'])
        people = list(data.get('fee_household_people') or [])
        relationship = lambda p: attr(p, 'relationship_detail') if attr(p, 'relationship') == 'dependent' else attr(p, 'relationship')
        for index, person in enumerate(people[:7]):
            row = index + 1
            if index == 6 and len(people) > 7:
                rows = '\n'.join(f"{attr(p, 'full_name')}, age {attr(p, 'age')}, {relationship(p)}" for p in people[6:])
                values[f'household_{row}_name'] = overflow('H5', 3, '5. Additional household members', rows)
            else:
                values[f'household_{row}_name'] = attr(person, 'full_name')
                values[f'household_{row}_age'] = str(attr(person, 'age'))
                values[f'household_{row}_relationship'] = relationship(person)
        if not people:
            values['household_1_name'] = 'None'
        types = selected(data.get('fee_income_types'))
        for kind in INCOME_TYPES:
            values['income_' + kind] = kind in types
        if 'other' in types:
            values['income_other_details'] = data.get('fee_income_sources') or ''
        average = bool(data.get('fee_income_is_average'))
        values['average_income'] = average
        values['monthly_average' if average else 'monthly_total'] = money(data['fee_monthly_income'])
        unmarried = bool(data.get('not_married'))
        values['not_married'] = unmarried
        values['married'] = not unmarried
        values['separated'] = not unmarried and bool(data.get('fee_separated'))
        values['getting_divorce'] = not unmarried and bool(data.get('fee_getting_divorce'))
        if not unmarried:
            if data.get('fee_spouse_income_known'):
                values['spouse_income'] = money(data['fee_spouse_monthly_income'])
                values['spouse_income_sources'] = data.get('fee_spouse_income_sources') or ''
            else:
                values['spouse_income_unknown'] = data.get('fee_spouse_income_unknown_reason') or ''
        earners = [p for p in people if attr(p, 'relationship') != 'spouse' and Decimal(str(attr(p, 'monthly_take_home'))) > 0]
        values['no_other_income'] = not earners
        values['has_other_income'] = bool(earners)
        for index, person in enumerate(earners[:3]):
            row = index + 1
            if index == 2 and len(earners) > 3:
                rows = '\n'.join(f"{attr(p, 'full_name')}: ${money(attr(p, 'monthly_take_home'))} monthly take-home; {attr(p, 'income_source')}" for p in earners[2:])
                values[f'other_income_{row}_name'] = overflow('I8', 4, '8. Additional household income', rows)
            else:
                values[f'other_income_{row}_name'] = attr(person, 'full_name')
                values[f'other_income_{row}_amount'] = money(attr(person, 'monthly_take_home'))
                values[f'other_income_{row}_source'] = attr(person, 'income_source')
        annual = Decimal(str(data['fee_yearly_income']))
        threshold = data.get('fee_poverty_threshold')
        values['yearly_income'] = money(annual)
        below = annual < Decimal(str(threshold)) if threshold is not None else bool(data.get('fee_below_poverty_guideline'))
        above = annual > Decimal(str(threshold)) if threshold is not None else False
        values['below_poverty'] = below
        values['above_poverty'] = above
        if below:
            values['below_household_size'] = str(data['fee_household_size'])
        elif above:
            values['above_household_size'] = str(data['fee_household_size'])
        else:
            note = ('The yearly household income is exactly 125% of the applicable poverty guideline. Neither the less-than nor more-than box is checked.' if threshold is not None else 'The current poverty guideline comparison has not established whether this income equals or exceeds 125%. Neither comparison box is checked.')
            note += ' Review Instructions - Request to Waive Court Fees and Costs and ask court staff how to complete the comparison before filing.'
            values['yearly_income'] += ' ' + overflow('P9', 4, '9. Poverty guideline comparison', note)
    if full:
        for name in EXPENSES:
            values['expense_' + name] = money(data['fee_expense_' + name])
        values['expense_other_description'] = data.get('fee_expense_other_description') or ''
        for name in ['debt', 'cash', 'accounts']:
            values[name] = money(data['fee_' + name])
        properties = list(data.get('fee_property') or [])
        for kind, capacity, ref in [('vehicle', 2, 'V13'), ('home', 1, 'H13'), ('real_estate', 1, 'R13'), ('personal', 3, 'P13')]:
            items = [item for item in properties if attr(item, 'kind') == kind]
            for index, item in enumerate(items[:capacity]):
                prefix = f'{kind}_{index + 1}'
                if index == capacity - 1 and len(items) > capacity:
                    rows = '\n'.join(f"{attr(p, 'description')}; value ${money(attr(p, 'estimated_value'))}; owed ${money(attr(p, 'amount_owed'))}; equity ${money(Decimal(str(attr(p, 'estimated_value'))) - Decimal(str(attr(p, 'amount_owed'))))}" for p in items[index:])
                    target = prefix + ('_equity' if capacity == 1 else '_description')
                    values[target] = overflow(ref, 5, '13. Additional ' + kind.replace('_', ' ') + ' property', rows)
                else:
                    values[prefix + '_equity'] = money(Decimal(str(attr(item, 'estimated_value'))) - Decimal(str(attr(item, 'amount_owed'))))
                    if capacity != 1:
                        values[prefix + '_description'] = attr(item, 'description')
                    else:
                        # The official home/real-estate lines have no description space.
                        values[prefix + '_equity'] += ' ' + overflow(ref + 'D', 5, '13. ' + kind.replace('_', ' ').title() + ' details', str(attr(item, 'description')))
        if not properties:
            values['vehicle_1_description'] = 'None'
        values['other_reasons'] = data.get('fee_other_reasons') or ''
    values['_continuations'] = extra
    return values

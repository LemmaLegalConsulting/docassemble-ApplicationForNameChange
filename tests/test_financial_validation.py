from decimal import Decimal
from types import SimpleNamespace as Person
import unittest
import ast
from pathlib import Path
import yaml
from textwrap import dedent
from mako.template import Template

Q = Path(__file__).resolve().parents[1]/'docassemble/ApplicationForNameChange/data/questions'
BLOCKS = list(yaml.safe_load_all((Q/'Application_for_name_change.yml').read_text(encoding='utf-8')))
FLOW = next(b['code'] for b in BLOCKS if b and b.get('mandatory'))


def fee_threshold(size, year):
    import json
    state = dict(fee_household_size=size,today=lambda:Person(year=year),
                 fee_guideline_table=json.loads((Q.parent/'sources/poverty_guidelines.json').read_text()))
    code=FLOW.split('# Current-year guideline calculation; never reuse a prior year\'s table.\n',1)[1].split('# End guideline calculation.',1)[0]
    exec(dedent(code),state)
    return state['fee_poverty_threshold']


def property_total(items):
    node=next(n for n in ast.walk(ast.parse(FLOW)) if isinstance(n,ast.Assign) and any(isinstance(t,ast.Name) and t.id=='fee_property_total_equity' for t in n.targets))
    return eval(compile(ast.Expression(node.value),'<equity>','eval'),dict(Decimal=Decimal,fee_property=items))


def review(people=(), items=(), full=False):
    question=next(b for b in yaml.safe_load_all((Q/'financial_validation.yml').read_text(encoding='utf-8')) if b and b.get('id')=='review fee finances')
    return Template(question['subquestion']).render(fee_household_size=len(people)+1,fee_household_people=people,
             fee_yearly_income=36000,fee_poverty_threshold=None,fee_below_poverty_guideline=not full,
             fee_expense_total=0,fee_property=items,fee_property_total_equity=property_total(items),
             currency=lambda n:'$'+format(n,',.2f'), action_button_html=lambda *a,**kw:'',url_action=lambda *a,**kw:'')


def requested_name_complete(first, middle, last):
    block=next(b for b in BLOCKS if b and b.get('id')=='child requested name')
    def reject(*a,**kw): raise ValueError('Incomplete name')
    state=dict(x=Person(requested_first=first,requested_middle=middle,requested_last=last),validation_error=reject)
    try: exec(block['validation code'],state)
    except ValueError: return False
    return True


class FinancialValidation(unittest.TestCase):
    def test_current_thresholds_and_larger_households(self):
        self.assertEqual(fee_threshold(1, 2026), Decimal('19950.00'))
        self.assertEqual(fee_threshold(8, 2026), Decimal('69650.00'))
        self.assertEqual(fee_threshold(9, 2026), Decimal('76750.00'))

    def test_unknown_year_does_not_reuse_stale_guidelines(self):
        self.assertIsNone(fee_threshold(2, 2027))

    def test_future_year_manual_answer_is_invalidated_after_household_edits(self):
        source=Path(__file__).resolve().parents[1]/'docassemble/ApplicationForNameChange/data/questions/Application_for_name_change.yml'
        blocks=list(yaml.safe_load_all(source.read_text(encoding='utf-8')))
        flow=next(block['code'] for block in blocks if block and block.get('mandatory'))
        branch=next(node for node in ast.walk(ast.parse(flow)) if isinstance(node,ast.If) and ast.unparse(node.test)=='fee_poverty_threshold is None')
        compiled=compile(ast.fix_missing_locations(ast.Module(body=[branch],type_ignores=[])),str(source),'exec')
        for size,year,prior,invalidates in [(2,2027,'2027:2',False),(1,2027,'2027:2',True),(2,2028,'2027:2',True)]:
            with self.subTest(size=size,year=year):
                values={'fee_poverty_threshold':None,'fee_household_size':size,'fee_manual_context':prior,'fee_manual_below_guideline':True,'today':lambda:Person(year=year)}
                values['defined']=lambda name:name in values
                values['undefine']=lambda name:values.pop(name,None)
                exec(compiled,values)
                self.assertEqual('fee_manual_below_guideline' not in values,invalidates)
                self.assertEqual(values['fee_manual_context'],f'{year}:{size}')

    def test_expense_totals_use_decimal_money(self):
        node=next(n for n in ast.walk(ast.parse(FLOW)) if isinstance(n,ast.Assign) and any(isinstance(t,ast.Name) and t.id=='fee_expense_total' for t in n.targets))
        state={n.id:0 for n in ast.walk(node.value) if isinstance(n,ast.Name) and n.id.startswith('fee_expense_')}
        state.update(fee_expense_housing=1000,fee_expense_utilities=150,fee_expense_food=300,fee_expense_car_payments=100,fee_expense_car_insurance=75,fee_expense_medical=50,fee_expense_phone=40,fee_expense_other=25,Decimal=Decimal)
        self.assertEqual(eval(compile(ast.Expression(node.value),'<expenses>','eval'),state),Decimal('1740.00'))
        state.update(fee_expense_housing=0.1,fee_expense_utilities=0.2)
        for name in state:
            if name.startswith('fee_expense_') and name not in ('fee_expense_housing','fee_expense_utilities'):state[name]=0
        self.assertEqual(eval(compile(ast.Expression(node.value),'<expenses>','eval'),state),Decimal('0.30'))

    def test_money_inputs_use_native_currency_validation(self):
        questions=list(yaml.safe_load_all((Q/'financial_validation.yml').read_text(encoding='utf-8')))
        money=[f for b in questions if b for f in b.get('fields',[]) if f.get('datatype')=='currency']
        self.assertGreaterEqual(len(money),15)
        self.assertTrue(all(f.get('min')==0 for f in money))
        self.assertNotIn('money_total(',FLOW)
        self.assertFalse((Q.parent.parent/'validation.py').exists())

    def test_income_review_compares_exact_cents_in_the_interview_flow(self):
        source=Path(__file__).resolve().parents[1]/'docassemble/ApplicationForNameChange/data/questions/Application_for_name_change.yml'
        flow=next(block['code'] for block in yaml.safe_load_all(source.read_text(encoding='utf-8')) if block and block.get('mandatory'))
        condition=next(node.test for node in ast.walk(ast.parse(flow)) if isinstance(node,ast.If) and isinstance(node.test,ast.Compare) and any(isinstance(value,ast.Name) and value.id=='fee_monthly_income_estimate' for value in node.test.comparators))
        compiled=compile(ast.Expression(condition),str(source),'eval')
        for income,estimate,needs_review in [(0.12,'0.12',False),(20000.04,'20000.04',False),(0.11,'0.12',True)]:
            with self.subTest(income=income):
                self.assertEqual(eval(compiled,{'Decimal':Decimal,'fee_yearly_income':income,'fee_monthly_income_estimate':Decimal(estimate)}),needs_review)

    def test_guideline_boundary_and_manual_fallback_in_the_interview_flow(self):
        source=Path(__file__).resolve().parents[1]/'docassemble/ApplicationForNameChange/data/questions/Application_for_name_change.yml'
        flow=next(block['code'] for block in yaml.safe_load_all(source.read_text(encoding='utf-8')) if block and block.get('mandatory'))
        assignment=next(node for node in ast.walk(ast.parse(flow)) if isinstance(node,ast.Assign) and any(isinstance(target,ast.Name) and target.id=='fee_below_poverty_guideline' for target in node.targets))
        compiled=compile(ast.Expression(assignment.value),str(source),'eval')
        for income,threshold,manual,expected in [(19949.99,Decimal('19950'),False,True),(19950,Decimal('19950'),True,False),(19950.01,Decimal('19950'),False,False),(6000,None,True,True),(36000,None,False,False)]:
            with self.subTest(income=income,threshold=threshold):
                self.assertEqual(eval(compiled,{'Decimal':Decimal,'fee_yearly_income':income,'fee_poverty_threshold':threshold,'fee_manual_below_guideline':manual}),expected)

    def test_property_equity_preserves_underwater_loans(self):
        items=[Person(kind='vehicle',description='2015 Example',estimated_value=5000,amount_owed=6000),Person(kind='personal',description='Savings bonds',estimated_value=200,amount_owed=0)]
        result=review(items=items,full=True)
        self.assertIn('equity $-1,000.00',result)
        self.assertIn('Total equity: $-800.00',result)
        self.assertEqual(property_total([]), Decimal('0.00'))
        self.assertIn('None',review(full=True))

    def test_household_totals_and_income_update_after_removal(self):
        spouse=Person(full_name='Jamie Spouse',age=40,relationship='spouse')
        child=Person(full_name='Avery Child',age=17,relationship='child',monthly_take_home=125,income_source='Part-time job')
        self.assertIn('Avery Child, age 17, child',review([spouse,child]))
        self.assertNotIn('Avery Child',review([spouse]))
        self.assertIn('None',review())

    def test_other_dependent_retains_the_actual_relationship(self):
        person=Person(full_name='Pat Relative',age=65,relationship='dependent',relationship_detail='mother')
        self.assertIn('Pat Relative, age 65, mother',review([person]))

    def test_complete_child_names_allow_unicode_and_blank_nonapplicants(self):
        self.assertTrue(requested_name_complete('','',''))
        self.assertTrue(requested_name_complete('  José  ','','Nguyễn-Smith'))
        for parts in [('Avery','',''),('','Only Middle',''),('','','Original'),('   ','','Original')]:
            with self.subTest(parts=parts):
                self.assertFalse(requested_name_complete(*parts))

if __name__=='__main__':
    unittest.main()

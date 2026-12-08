"""Native people keep their answers; removed notice recipients require review."""
import ast
import importlib.util
from pathlib import Path
import pickle
from types import SimpleNamespace as Person
import unittest
import yaml

Q=Path(__file__).resolve().parents[1]/'docassemble/ApplicationForNameChange/data/questions'
BLOCKS=list(yaml.safe_load_all((Q/'Application_for_name_change.yml').read_text(encoding='utf-8')))
FLOW=next(b['code'] for b in BLOCKS if b and b.get('mandatory'))


class NativeFamilyAnswers(unittest.TestCase):
    def test_requested_names_are_attributes_of_the_child(self):
        question=next(b for b in BLOCKS if b and b.get('id')=='child requested name')
        self.assertEqual(question['generic object'],'ALIndividual')
        self.assertEqual([next(iter(f.values())) for f in question['fields']],['x.requested_first','x.requested_middle','x.requested_last'])
        self.assertNotIn('synchronize_child_name_rows',FLOW)
        self.assertNotIn('felony_recipient_row_changes',FLOW)
        self.assertFalse((Q.parent.parent/'editing.py').exists())

    def notice_flow(self, people, selected):
        notice=Person(person=selected,kind='minnesota',authority='Example prosecutor')
        state=dict(felony_count=1,felony_notices=[notice],packet_people=people,packet_new_names=['New '+p.name.full() for p in people],felony_notice_data=[])
        state['defined']=lambda name:'person' in vars(notice)
        state['undefine']=lambda name:vars(notice).pop('person',None)
        loop=next(n for n in ast.walk(ast.parse(FLOW)) if isinstance(n,ast.For) and 'felony_notice_data.append' in ast.unparse(n))
        code=compile(ast.fix_missing_locations(ast.Module(body=[loop],type_ignores=[])),'<native notice flow>','exec')
        return notice,state,code

    def test_removed_recipient_requires_reselection(self):
        applicant=Person(name=Person(full=lambda:'Robin Original'))
        spouse=Person(name=Person(full=lambda:'Jamie Spouse'))
        notice,state,code=self.notice_flow([applicant],spouse)
        with self.assertRaises(AttributeError):exec(code,state)
        self.assertTrue(notice.recipient_removed)
        self.assertNotIn('person',vars(notice))
        self.assertEqual(state['felony_notice_data'],[])

    def test_reordered_people_keep_the_selected_object(self):
        applicant=Person(name=Person(full=lambda:'Robin Original'))
        spouse=Person(name=Person(full=lambda:'Jamie Spouse'))
        child=Person(name=Person(full=lambda:'Avery Child'))
        for people in ([applicant,child],[applicant,spouse,child]):
            notice,state,code=self.notice_flow(people,child)
            exec(code,state)
            self.assertIs(notice.person,child)
            self.assertEqual(state['felony_notice_data'][0]['current_name'],'Avery Child')
            self.assertEqual(state['felony_notice_data'][0]['requested_name'],'New Avery Child')

    def test_prior_per_child_answers_migrate_once_without_overwriting_new_answers(self):
        child=Person(instanceName='children[0]',name_change_requested_parts=('Avery','','Newname'),requested_first='Edited')
        loop=next(n for n in ast.walk(ast.parse(FLOW)) if isinstance(n,ast.For) and ast.unparse(n.target)=='child'
                  and ast.unparse(n.iter)=='children' and 'name_change_requested_parts' in ast.unparse(n))
        state=dict(children=[child],defined=lambda name:name.rsplit('.',1)[1] in vars(child))
        exec(compile(ast.fix_missing_locations(ast.Module(body=[loop],type_ignores=[])),'<native name migration>','exec'),state)
        self.assertEqual((child.requested_first,child.requested_middle,child.requested_last),('Edited','','Newname'))
        self.assertNotIn('name_change_requested_parts',vars(child))


try:
    NATIVE=importlib.util.find_spec('docassemble.AssemblyLine.al_general') is not None
except ModuleNotFoundError:
    NATIVE=False


@unittest.skipUnless(NATIVE,'ALPeopleList integration runs in Docker')
class NativePeopleList(unittest.TestCase):
    def test_deletion_and_readdition_preserve_answers_and_object_aliases(self):
        from docassemble.base.config import daconfig
        daconfig['system version']='1.10.7'
        from docassemble.AssemblyLine.al_general import ALPeopleList
        children=ALPeopleList('children')
        for first in ['Avery','Blair','Casey']:
            child=children.appendObject()
            child.requested_first=first
            child.requested_middle=''
            child.requested_last='Newname'
        selected=children[1]
        del children[0]
        self.assertIs(children[0],selected)
        self.assertEqual([c.requested_first for c in children.elements],['Blair','Casey'])
        added=children.appendObject()
        self.assertNotIn('requested_first',vars(added))
        restored,restored_selected=pickle.loads(pickle.dumps((children,selected)))
        self.assertIs(restored[0],restored_selected)
        self.assertEqual(restored[0].requested_first,'Blair')

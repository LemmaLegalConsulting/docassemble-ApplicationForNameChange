"""Child DOBs must remain readable inside all five application table cells."""
from datetime import date
from pathlib import Path
from types import SimpleNamespace
import unittest

import yaml
ROOT = Path(__file__).resolve().parents[1]
DATA = ROOT / 'docassemble/ApplicationForNameChange/data'


class Children(list):
    def number_gathered(self):
        return len(self)


class ChildDOBFormat(unittest.TestCase):
    def mappings(self):
        blocks = yaml.safe_load_all((DATA / 'questions/Application_for_name_change.yml').read_text(encoding='utf-8'))
        attachment = next(block['attachment'] for block in blocks
                          if block and block.get('attachment', {}).get('pdf template file'))
        return {name: value for row in attachment['fields'] for name, value in row.items()
                if name.startswith('children') and name.endswith('_birthdate')}

    def render(self, expression, children, no_minor_children=False):
        return eval(expression.strip()[2:-1].strip(),
                    dict(children=children, no_minor_children=no_minor_children))

    def test_all_five_numeric_dobs_stay_in_their_original_table_cells(self):
        dates = [date(2010, 1, 2), date(2012, 2, 29), date(2013, 12, 31), date(2014, 9, 8), date(2015, 10, 11)]
        children = Children(SimpleNamespace(birthdate=SimpleNamespace(
            format=lambda pattern='long', d=d: d.strftime('%m/%d/%Y' if pattern == 'MM/dd/yyyy' else '%B %d, %Y')))
                            for d in dates)
        values = {name: self.render(expression, children) for name, expression in self.mappings().items()}
        self.assertEqual(list(values.values()), [d.strftime('%m/%d/%Y') for d in dates])
    def test_unused_child_rows_remain_blank(self):
        for count in range(6):
            children = Children(SimpleNamespace(birthdate=SimpleNamespace(format=lambda pattern: '01/02/2010'))
                                for _ in range(count))
            for i, expression in enumerate(self.mappings().values()):
                self.assertEqual(self.render(expression, children), '01/02/2010' if i < count else '')
                self.assertEqual(self.render(expression, children, no_minor_children=True), '')

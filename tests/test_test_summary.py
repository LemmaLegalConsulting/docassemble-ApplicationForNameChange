"""Focused runs stay explicit and later results replace earlier failures."""
import json
from pathlib import Path
from tempfile import TemporaryDirectory
import unittest
from scripts.summarize_alkiln import ROOT, summarize


class TestSummary(unittest.TestCase):
    def report(self, path, name, status):
        path.mkdir()
        (path/'cucumber.json').write_text(json.dumps([{'elements':[{'type':'scenario','name':name,'steps':[{'name':'private step data','result':{'status':status}}]}]}]))

    def test_focused_coverage_and_newest_status_are_reported_truthfully(self):
        with TemporaryDirectory(dir=ROOT) as folder:
            old,new=Path(folder)/'old',Path(folder)/'new'
            self.report(old,'Example','failed');self.report(new,'Example','passed')
            report=summarize([(old,'oldcommit'),(new,'newcommit')],{'Example','Another feature'})
            self.assertEqual(report['passed'],1)
            self.assertFalse(report['complete_suite'])
            self.assertEqual(report['missing_scenarios'],['Another feature'])
            self.assertEqual(report['runs'][0]['failed'],1)
            self.assertNotIn('private step data',json.dumps(report))

    def test_full_coverage_includes_all_expected_feature_scenarios(self):
        with TemporaryDirectory(dir=ROOT) as folder:
            first,second=Path(folder)/'first',Path(folder)/'second'
            self.report(first,'Example','passed');self.report(second,'Another feature','passed')
            self.assertTrue(summarize([(first,'a'),(second,'b')],{'Example','Another feature'})['complete_suite'])

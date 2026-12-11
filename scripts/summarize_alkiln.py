"""Summarize full or focused ALKiln runs without session data or step arguments."""
import argparse
from datetime import datetime, timezone
import hashlib
import json
from pathlib import Path
import re
import subprocess

ROOT = Path(__file__).resolve().parents[1]
SOURCES = ROOT/'docassemble/ApplicationForNameChange/data/sources'


def summarize(run_inputs, expected_names):
    latest, runs = {}, []
    for folder, commit in run_inputs:
        features = json.loads((folder/'cucumber.json').read_text(encoding='utf-8'))
        rows = []
        for feature in features:
            for scenario in feature.get('elements', []):
                if scenario.get('type') != 'scenario':
                    continue
                steps = scenario.get('steps', [])
                row = dict(name=scenario['name'], tags=[t['name'] for t in scenario.get('tags', [])],
                           status='passed' if steps and all(s.get('result', {}).get('status') == 'passed' for s in steps) else 'failed',
                           steps=sum(not s.get('hidden') for s in steps),
                           duration_seconds=round(sum(s.get('result', {}).get('duration', 0) for s in steps)/1e9, 3),
                           application_commit=commit, local_artifacts=str(folder.relative_to(ROOT)))
                rows.append(row)
                latest[row['name']] = row
        runs.append(dict(application_commit=commit, local_artifacts=str(folder.relative_to(ROOT)),
                         scenario_count=len(rows), passed=sum(r['status'] == 'passed' for r in rows),
                         failed=sum(r['status'] != 'passed' for r in rows)))
    return dict(generated_at_utc=datetime.now(timezone.utc).isoformat(),
                package='ApplicationForNameChange', aggregation='Latest run for each scenario',
                complete_suite=set(latest) == set(expected_names),
                missing_scenarios=sorted(set(expected_names)-set(latest)),
                unexpected_scenarios=sorted(set(latest)-set(expected_names)),
                scenario_count=len(latest), passed=sum(r['status'] == 'passed' for r in latest.values()),
                step_count=sum(r['steps'] for r in latest.values()), runs=runs,
                scenarios=sorted(latest.values(), key=lambda r: r['name']))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('runs', nargs='+', help='ARTIFACT_DIR COMMIT pairs, oldest first')
    parser.add_argument('--require-full-suite', action='store_true')
    parser.add_argument('--output', type=Path, default=ROOT/'validation/alkiln-results.json')
    args = parser.parse_args()
    if len(args.runs) % 2:
        parser.error('Provide ARTIFACT_DIR COMMIT pairs.')
    inputs = []
    for folder_name, revision in zip(args.runs[::2], args.runs[1::2]):
        folder = (ROOT/folder_name).resolve()
        if not folder.is_relative_to(ROOT):
            parser.error('Artifact directories must be inside this checkout.')
        commit = subprocess.check_output(['git', 'rev-parse', revision], cwd=ROOT, text=True).strip()
        inputs.append((folder, commit))
    fixtures = sorted(SOURCES.glob('*.feature'))
    expected = set().union(*(set(re.findall(r'^\s*Scenario(?: Outline)?:\s*(.+)$', p.read_text(encoding='utf-8'), re.M)) for p in fixtures))
    report = summarize(inputs, expected)
    paths = fixtures + [ROOT/'tests/steps.cjs', ROOT/'tests/run_alkiln_ci.py', ROOT/'tests/run_local_docker.py']
    report['fixture_and_harness_sha256'] = {p.relative_to(ROOT).as_posix(): hashlib.sha256(p.read_bytes()).hexdigest() for p in paths}
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(json.dumps(report, indent=2)+'\n', encoding='utf-8')
    print(f"{report['passed']}/{report['scenario_count']} scenarios passed; full suite: {report['complete_suite']}")
    return 0 if report['scenario_count'] and report['passed'] == report['scenario_count'] and (report['complete_suite'] or not args.require_full_suite) else 1


if __name__ == '__main__':
    raise SystemExit(main())

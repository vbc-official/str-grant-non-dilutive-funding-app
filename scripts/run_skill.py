#!/usr/bin/env python3
"""Python runner and input validator for str-grant-non-dilutive-funding-app."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "399",
  "slug": "str-grant-non-dilutive-funding-app",
  "title": "Structuring Non-Dilutive R&D Grant and Innovation Award Applications",
  "description": "Plans and structures competitive non-dilutive R&D grant applications (such as SBIR/STTR, Horizon, or national innovation funds) by aligning technical milestones, budget justification, and commercialization plans.",
  "category": "Startup, SaaS & Business Finance",
  "language": "en",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Grant Solicitation / RFP",
      "detail": "Official funding announcement, eligibility rules, award cap, and submission deadline."
    },
    {
      "field": "Technical Innovation Scope",
      "detail": "Core technical risk/hypothesis, preliminary data, and 6-24 month R&D work packages."
    },
    {
      "field": "Team & Partner Credentials",
      "detail": "PI/founder bios, academic sub-awardees, and letters of commercial support."
    },
    {
      "field": "Project Budget & Cash Flow",
      "detail": "Direct labor, equipment, subcontracts, indirect rate, and reimbursement vs advance rules."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Screen Opportunity Fit and Compliance Cost",
      "actions": [
        "Verify eligibility criteria, IP/march-in rights, and whether the award is cost-reimbursable or milestone-advance.",
        "Ensure the grant timeline and deliverables do not distract the team from paying customers."
      ]
    },
    {
      "stepTitle": "Map Specific Aims and Technical Work Packages",
      "actions": [
        "Break the R&D project into 2-3 Specific Aims with quantitative pass/fail technical milestones.",
        "Cite preliminary data or benchmarks demonstrating why your approach overcomes current state-of-the-art limits."
      ]
    },
    {
      "stepTitle": "Build Compliant Budget and Justification",
      "actions": [
        "Calculate direct labor hours, fringe benefits, materials, sub-awards (respecting minimum % prime work rules), and indirect/F&A costs.",
        "Model working capital needed if the agency reimburses expenses 30-90 days in arrears."
      ]
    },
    {
      "stepTitle": "Draft Commercialization and Impact Narrative",
      "actions": [
        "Present bottoms-up market sizing, target buyers, IP strategy, and letters of support/LOIs from industry partners.",
        "Tie technical success directly to follow-on private capital or customer revenue."
      ]
    },
    {
      "stepTitle": "Execute Red-Team Review and Portal Submission",
      "actions": [
        "Score the full draft against the solicitation's published evaluation rubric 7 days before the deadline.",
        "Verify all registrations (e.g., SAM/UEI/portal IDs) and submit >= 48 hours early to avoid portal outages."
      ]
    }
  ],
  "rules": [
    "Net Grant Value = Gross Award - (Proposal Prep Cost + Compliance/Audit Overhead + Distraction Opportunity Cost).",
    "Working Capital Bridge Required = Monthly Reimbursable Burn * Expected Agency Reimbursement Lag (Months).",
    "Submit all mandatory portal registrations >= 4 weeks before deadline; submit final application >= 48 hours early."
  ],
  "pitfalls": [
    "Chasing 'grant drift' by building bespoke research projects that have zero overlap with commercial customers.",
    "Underestimating registration lead times (often 3-6 weeks) and missing the submission portal cutoff.",
    "Running out of cash while waiting 60-90 days for cost-reimbursable grant invoices to clear."
  ],
  "checklist": [
    "Grant Fit & Cash-Flow Lag Go/No-Go Scorecard",
    "Specific Aims and Quantitative Technical Milestone Matrix",
    "Compliant Line-Item Budget and Budget Justification",
    "Commercialization Narrative, Letters of Support Checklist, and Red-Team Rubric Review"
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())

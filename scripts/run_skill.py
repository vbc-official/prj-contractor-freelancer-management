#!/usr/bin/env python3
"""Python runner and input validator for prj-contractor-freelancer-management."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "449",
  "slug": "prj-contractor-freelancer-management",
  "title": "Scoping Milestones, IP Assignment, and QA for External Contractors",
  "description": "Structures Statement of Work (SOW) milestones, IP/confidentiality protections, onboarding access controls, and deliverable QA gates for external contractors and agencies.",
  "category": "Operations, Projects & Leadership",
  "language": "en",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Deliverable Scope & Timeline",
      "detail": "Exact outputs required, target dates, and budget/rate structure."
    },
    {
      "field": "Legal & Compliance Needs",
      "detail": "MSA/SOW template, IP assignment, NDA, and worker-classification rules."
    },
    {
      "field": "Internal Point of Contact",
      "detail": "Single internal owner managing briefs, reviews, and invoice approvals."
    },
    {
      "field": "Access & Tooling Needs",
      "detail": "Minimum repositories, staging environments, or docs needed."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Lock Legal, IP, and Classification Guardrails",
      "actions": [
        "Execute MSA/SOW with explicit Work-Made-for-Hire / IP Assignment, confidentiality, and non-solicitation terms before kickoff.",
        "Verify independent-contractor classification compliance (avoid treating contractors like W-2 employees with fixed schedules/titles)."
      ]
    },
    {
      "stepTitle": "Define Outcome-Based Milestones and Acceptance Criteria",
      "actions": [
        "Break the SOW into 2-4 concrete milestones (e.g., M1: Architecture/Wireframes 25%, M2: Staging Build 50%, M3: QA & Handover 25%).",
        "Attach objective Acceptance Criteria and a 5-business-day internal review/QA window to each milestone."
      ]
    },
    {
      "stepTitle": "Provision Least-Privilege Onboarding",
      "actions": [
        "Grant scoped access only to required staging/project folders using dedicated contractor accounts with expiration dates.",
        "Deliver a concise kickoff brief covering brand/code standards, repo conventions, and communication cadence."
      ]
    },
    {
      "stepTitle": "Run Mid-Milestone Check-Ins and QA Gates",
      "actions": [
        "Inspect early work-in-progress at 25-30% of each milestone to catch misunderstandings before rework compounds.",
        "Verify deliverables against SOW acceptance criteria before approving milestone invoices."
      ]
    },
    {
      "stepTitle": "Execute Handover and Immediate Offboarding",
      "actions": [
        "Require full source files, documentation, and a 30-minute walkthrough before releasing the final milestone payment.",
        "Revoke all system, Slack, and repo access on the contract end date."
      ]
    }
  ],
  "rules": [
    "Contract-Before-Access Rule: zero repo, data, or Slack access until signed SOW + IP Assignment is on file.",
    "Payment Gate Formula: Invoice Approval = Milestone Delivered + Acceptance Criteria Passed + Source/Docs Committed.",
    "Retainage Rule: hold 20-30% of total contract value for final QA, documentation, and clean handover."
  ],
  "pitfalls": [
    "Letting a contractor start work on a verbal handshake while legal reviews the SOW, creating IP ownership ambiguity.",
    "Approving hourly invoices without inspecting intermediate output, resulting in budget exhaustion before usable delivery.",
    "Forgetting to revoke contractor access after the project ends."
  ],
  "checklist": [
    "Signed SOW with Milestone Schedule, Acceptance Criteria, and IP Assignment.",
    "Contractor Onboarding & Least-Privilege Access Checklist (with expiry date).",
    "Milestone QA Sign-Off & Invoice Approval Log.",
    "Final Handover & Access Revocation Checklist."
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

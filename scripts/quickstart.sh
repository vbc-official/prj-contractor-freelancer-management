#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="449"
SKILL_SLUG="prj-contractor-freelancer-management"
REPO_URL="https://github.com/vbc-official/prj-contractor-freelancer-management.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Deliverable Scope & Timeline" "Exact outputs required, target dates, and budget/rate structure."
  printf '  - %s: %s\n' "Legal & Compliance Needs" "MSA/SOW template, IP assignment, NDA, and worker-classification rules."
  printf '  - %s: %s\n' "Internal Point of Contact" "Single internal owner managing briefs, reviews, and invoice approvals."
  printf '  - %s: %s\n' "Access & Tooling Needs" "Minimum repositories, staging environments, or docs needed."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Signed SOW with Milestone Schedule, Acceptance Criteria, and IP Assignment."
  printf '%s\n' "2. [ ] Contractor Onboarding & Least-Privilege Access Checklist (with expiry date)."
  printf '%s\n' "3. [ ] Milestone QA Sign-Off & Invoice Approval Log."
  printf '%s\n' "4. [ ] Final Handover & Access Revocation Checklist."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Lock Legal, IP, and Classification Guardrails"
  printf '   - %s\n' "Execute MSA/SOW with explicit Work-Made-for-Hire / IP Assignment, confidentiality, and non-solicitation terms before kickoff."
  printf '   - %s\n' "Verify independent-contractor classification compliance (avoid treating contractors like W-2 employees with fixed schedules/titles)."
  printf '%s\n' "2. Define Outcome-Based Milestones and Acceptance Criteria"
  printf '   - %s\n' "Break the SOW into 2-4 concrete milestones (e.g., M1: Architecture/Wireframes 25%, M2: Staging Build 50%, M3: QA & Handover 25%)."
  printf '   - %s\n' "Attach objective Acceptance Criteria and a 5-business-day internal review/QA window to each milestone."
  printf '%s\n' "3. Provision Least-Privilege Onboarding"
  printf '   - %s\n' "Grant scoped access only to required staging/project folders using dedicated contractor accounts with expiration dates."
  printf '   - %s\n' "Deliver a concise kickoff brief covering brand/code standards, repo conventions, and communication cadence."
  printf '%s\n' "4. Run Mid-Milestone Check-Ins and QA Gates"
  printf '   - %s\n' "Inspect early work-in-progress at 25-30% of each milestone to catch misunderstandings before rework compounds."
  printf '   - %s\n' "Verify deliverables against SOW acceptance criteria before approving milestone invoices."
  printf '%s\n' "5. Execute Handover and Immediate Offboarding"
  printf '   - %s\n' "Require full source files, documentation, and a 30-minute walkthrough before releasing the final milestone payment."
  printf '   - %s\n' "Revoke all system, Slack, and repo access on the contract end date."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Contract-Before-Access Rule: zero repo, data, or Slack access until signed SOW + IP Assignment is on file."
  printf '  * %s\n' "Payment Gate Formula: Invoice Approval = Milestone Delivered + Acceptance Criteria Passed + Source/Docs Committed."
  printf '  * %s\n' "Retainage Rule: hold 20-30% of total contract value for final QA, documentation, and clean handover."
    ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac

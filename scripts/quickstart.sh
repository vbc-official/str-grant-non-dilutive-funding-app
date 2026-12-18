#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="399"
SKILL_SLUG="str-grant-non-dilutive-funding-app"
REPO_URL="https://github.com/vbc-official/str-grant-non-dilutive-funding-app.git"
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
  printf '  - %s: %s\n' "Grant Solicitation / RFP" "Official funding announcement, eligibility rules, award cap, and submission deadline."
  printf '  - %s: %s\n' "Technical Innovation Scope" "Core technical risk/hypothesis, preliminary data, and 6-24 month R&D work packages."
  printf '  - %s: %s\n' "Team & Partner Credentials" "PI/founder bios, academic sub-awardees, and letters of commercial support."
  printf '  - %s: %s\n' "Project Budget & Cash Flow" "Direct labor, equipment, subcontracts, indirect rate, and reimbursement vs advance rules."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Grant Fit & Cash-Flow Lag Go/No-Go Scorecard"
  printf '%s\n' "2. [ ] Specific Aims and Quantitative Technical Milestone Matrix"
  printf '%s\n' "3. [ ] Compliant Line-Item Budget and Budget Justification"
  printf '%s\n' "4. [ ] Commercialization Narrative, Letters of Support Checklist, and Red-Team Rubric Review"
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Screen Opportunity Fit and Compliance Cost"
  printf '   - %s\n' "Verify eligibility criteria, IP/march-in rights, and whether the award is cost-reimbursable or milestone-advance."
  printf '   - %s\n' "Ensure the grant timeline and deliverables do not distract the team from paying customers."
  printf '%s\n' "2. Map Specific Aims and Technical Work Packages"
  printf '   - %s\n' "Break the R&D project into 2-3 Specific Aims with quantitative pass/fail technical milestones."
  printf '   - %s\n' "Cite preliminary data or benchmarks demonstrating why your approach overcomes current state-of-the-art limits."
  printf '%s\n' "3. Build Compliant Budget and Justification"
  printf '   - %s\n' "Calculate direct labor hours, fringe benefits, materials, sub-awards (respecting minimum % prime work rules), and indirect/F&A costs."
  printf '   - %s\n' "Model working capital needed if the agency reimburses expenses 30-90 days in arrears."
  printf '%s\n' "4. Draft Commercialization and Impact Narrative"
  printf '   - %s\n' "Present bottoms-up market sizing, target buyers, IP strategy, and letters of support/LOIs from industry partners."
  printf '   - %s\n' "Tie technical success directly to follow-on private capital or customer revenue."
  printf '%s\n' "5. Execute Red-Team Review and Portal Submission"
  printf '   - %s\n' "Score the full draft against the solicitation's published evaluation rubric 7 days before the deadline."
  printf '   - %s\n' "Verify all registrations (e.g., SAM/UEI/portal IDs) and submit >= 48 hours early to avoid portal outages."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Net Grant Value = Gross Award - (Proposal Prep Cost + Compliance/Audit Overhead + Distraction Opportunity Cost)."
  printf '  * %s\n' "Working Capital Bridge Required = Monthly Reimbursable Burn * Expected Agency Reimbursement Lag (Months)."
  printf '  * %s\n' "Submit all mandatory portal registrations >= 4 weeks before deadline; submit final application >= 48 hours early."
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

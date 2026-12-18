import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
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
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}

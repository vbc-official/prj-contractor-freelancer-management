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

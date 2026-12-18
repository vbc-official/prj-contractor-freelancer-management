# Scoping Milestones, IP Assignment, and QA for External Contractors (Quản trị phạm vi cột mốc, quyền IP và QA cho nhà thầu ngoài)

> **Category / Danh mục:** Operations, Projects & Leadership | **Repository:** `vbc-official/prj-contractor-freelancer-management` | **License:** MIT

- **EN:** Structures Statement of Work (SOW) milestones, IP/confidentiality protections, onboarding access controls, and deliverable QA gates for external contractors and agencies.
- **VI:** **Quản trị phạm vi cột mốc, quyền IP và QA cho nhà thầu ngoài** - Cấu trúc các cột mốc hợp đồng SOW, điều khoản bảo vệ sở hữu trí tuệ và bảo mật, kiểm soát quyền truy cập khi onboarding và cổng nghiệm thu QA cho freelancer và agency.

---

## 1. Overview & Core Capabilities / Tổng quan & Chức năng

This bilingual SEO skill equips AI agents and practitioners with a complete, repeatable execution workflow for **Scoping Milestones, IP Assignment, and QA for External Contractors** (**Quản trị phạm vi cột mốc, quyền IP và QA cho nhà thầu ngoài**):
1. **Input Schema Enforcement / Kiểm tra đầu vào:** Validates 4 required input fields before execution begins.
2. **Structured 5-Step Workflow / Quy trình 5 bước chuẩn:** Guides execution from discovery and standards checks through final deliverable generation.
3. **Guardrails & Quality Gate / Kiểm soát chất lượng:** Enforces domain rules, highlights common failure modes, and provides a 4-item verification checklist.

## 2. When to Use & Sample Prompts / Khi nào sử dụng & Câu lệnh mẫu

- Engaging a freelance specialist, design agency, or dev shop for bounded project work.
- Replacing open-ended hourly billing with outcome-based milestones and objective acceptance criteria.
- Ensuring clean IP ownership, least-privilege security access, and smooth offboarding.

**Sample Prompts (EN / VI):**
- *"Use `prj-contractor-freelancer-management` to execute Scoping Milestones, IP Assignment, and QA for External Contractors for my current project."*
- *"Áp dụng skill `prj-contractor-freelancer-management` (Quản trị phạm vi cột mốc, quyền IP và QA cho nhà thầu ngoài) cho dự án hiện tại và xuất checklist nghiệm thu."*
- *"Generate the required input template and verification checklist for Scoping Milestones, IP Assignment, and QA for External Contractors."*

## 3. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn

- Pay for verified milestone deliverables, not vague hours, wherever scope can be defined.
- Never grant system access or start work before a signed contract with explicit IP Assignment and NDA clauses is in place.
- Treat contractor QA with the same rigor as internal work - define acceptance tests before work begins.

## 4. Required Inputs / Dữ liệu đầu vào

| Input Field | Requirement & Format |
| :--- | :--- |
| **Deliverable Scope & Timeline** | Exact outputs required, target dates, and budget/rate structure. |
| **Legal & Compliance Needs** | MSA/SOW template, IP assignment, NDA, and worker-classification rules. |
| **Internal Point of Contact** | Single internal owner managing briefs, reviews, and invoice approvals. |
| **Access & Tooling Needs** | Minimum repositories, staging environments, or docs needed. |

**Sample JSON Payload (`input.json`):**
```json
{
  "Deliverable Scope & Timeline": "<Exact outputs required, target dates, and budget>",
  "Legal & Compliance Needs": "<MSA/SOW template, IP assignment, NDA, and worker>",
  "Internal Point of Contact": "<Single internal owner managing briefs, reviews, >",
  "Access & Tooling Needs": "<Minimum repositories, staging environments, or d>"
}
```

## 5. Step-by-Step Workflow / Quy trình thực hiện từng bước

### Step 1: Lock Legal, IP, and Classification Guardrails
  - Execute MSA/SOW with explicit Work-Made-for-Hire / IP Assignment, confidentiality, and non-solicitation terms before kickoff.
  - Verify independent-contractor classification compliance (avoid treating contractors like W-2 employees with fixed schedules/titles).

### Step 2: Define Outcome-Based Milestones and Acceptance Criteria
  - Break the SOW into 2-4 concrete milestones (e.g., M1: Architecture/Wireframes 25%, M2: Staging Build 50%, M3: QA & Handover 25%).
  - Attach objective Acceptance Criteria and a 5-business-day internal review/QA window to each milestone.

### Step 3: Provision Least-Privilege Onboarding
  - Grant scoped access only to required staging/project folders using dedicated contractor accounts with expiration dates.
  - Deliver a concise kickoff brief covering brand/code standards, repo conventions, and communication cadence.

### Step 4: Run Mid-Milestone Check-Ins and QA Gates
  - Inspect early work-in-progress at 25-30% of each milestone to catch misunderstandings before rework compounds.
  - Verify deliverables against SOW acceptance criteria before approving milestone invoices.

### Step 5: Execute Handover and Immediate Offboarding
  - Require full source files, documentation, and a 30-minute walkthrough before releasing the final milestone payment.
  - Revoke all system, Slack, and repo access on the contract end date.

## 6. Rules, Formulas & Guardrails / Quy tắc & Định mức kiểm soát

- Contract-Before-Access Rule: zero repo, data, or Slack access until signed SOW + IP Assignment is on file.
- Payment Gate Formula: Invoice Approval = Milestone Delivered + Acceptance Criteria Passed + Source/Docs Committed.
- Retainage Rule: hold 20-30% of total contract value for final QA, documentation, and clean handover.

## 7. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu

### Common Pitfalls to Avoid
- [!] Letting a contractor start work on a verbal handshake while legal reviews the SOW, creating IP ownership ambiguity.
- [!] Approving hourly invoices without inspecting intermediate output, resulting in budget exhaustion before usable delivery.
- [!] Forgetting to revoke contractor access after the project ends.

### Verification Checklist
- [ ] Signed SOW with Milestone Schedule, Acceptance Criteria, and IP Assignment.
- [ ] Contractor Onboarding & Least-Privilege Access Checklist (with expiry date).
- [ ] Milestone QA Sign-Off & Invoice Approval Log.
- [ ] Final Handover & Access Revocation Checklist.

## 8. Installation & Repository Layout / Hướng dẫn Cài đặt & Cấu trúc Kho

### Quick Install / Cài đặt nhanh
```bash
git clone https://github.com/vbc-official/prj-contractor-freelancer-management.git
```

- **Antigravity Plugin:** Copy this repository into `%USERPROFILE%\.gemini\config\plugins\prj-contractor-freelancer-management` (Windows) or `~/.gemini/config/plugins/prj-contractor-freelancer-management` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** Copy `skills/prj-contractor-freelancer-management/` into `.agents/skills/prj-contractor-freelancer-management` or `.claude/skills/prj-contractor-freelancer-management`.

### Repository Layout / Cấu trúc tệp
```text
prj-contractor-freelancer-management/
├── SKILL.md                              # Bilingual EN/VI agent instruction specification
├── skills/prj-contractor-freelancer-management/SKILL.md         # Plugin-compatible skill path
├── plugin.json                           # Antigravity plugin manifest
├── README.md                             # Bilingual EN/VI user & SEO guide
└── assets/icon.svg
```

## License / Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).

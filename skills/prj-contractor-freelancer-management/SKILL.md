---
name: prj-contractor-freelancer-management
description: >-
  Use when: Engaging a freelance specialist, design agency, or dev shop for bounded project work. Structures Statement of Work (SOW) milestones, IP/confidentiality protections, onboarding access controls, and deliverable QA gates for external contractors and agencies. Produces: Signed SOW with Milestone Schedule, Acceptance Criteria, and IP Assignment. | Kích hoạt khi cần: Quản trị phạm vi cột mốc, quyền IP và QA cho nhà thầu ngoài - Cấu trúc các cột mốc hợp đồng SOW, điều khoản bảo vệ sở hữu trí tuệ và bảo mật, kiểm soát quyền truy cập khi onboarding và cổng nghiệm thu QA cho freelancer và agency..
---

# Scoping Milestones, IP Assignment, and QA for External Contractors (Quản trị phạm vi cột mốc, quyền IP và QA cho nhà thầu ngoài)

> **Language Rule / Quy tắc ngôn ngữ:** Respond in the user's language (English or Vietnamese) or bilingually when requested.
> **Category / Danh mục:** Operations, Projects & Leadership | **Repository:** `vbc-official/prj-contractor-freelancer-management`
> **VI Summary:** Cấu trúc các cột mốc hợp đồng SOW, điều khoản bảo vệ sở hữu trí tuệ và bảo mật, kiểm soát quyền truy cập khi onboarding và cổng nghiệm thu QA cho freelancer và agency.

## 1. When to Use / Khi nào kích hoạt
- Engaging a freelance specialist, design agency, or dev shop for bounded project work.
- Replacing open-ended hourly billing with outcome-based milestones and objective acceptance criteria.
- Ensuring clean IP ownership, least-privilege security access, and smooth offboarding.

## 2. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn
- Pay for verified milestone deliverables, not vague hours, wherever scope can be defined.
- Never grant system access or start work before a signed contract with explicit IP Assignment and NDA clauses is in place.
- Treat contractor QA with the same rigor as internal work - define acceptance tests before work begins.

## 3. Required Inputs / Dữ liệu đầu vào
| Input Field | Requirement & Format |
| :--- | :--- |
| **Deliverable Scope & Timeline** | Exact outputs required, target dates, and budget/rate structure. |
| **Legal & Compliance Needs** | MSA/SOW template, IP assignment, NDA, and worker-classification rules. |
| **Internal Point of Contact** | Single internal owner managing briefs, reviews, and invoice approvals. |
| **Access & Tooling Needs** | Minimum repositories, staging environments, or docs needed. |

## 4. Step-by-Step Workflow / Quy trình thực hiện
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

## 5. Rules, Formulas & Guardrails / Quy tắc kiểm soát
- Contract-Before-Access Rule: zero repo, data, or Slack access until signed SOW + IP Assignment is on file.
- Payment Gate Formula: Invoice Approval = Milestone Delivered + Acceptance Criteria Passed + Source/Docs Committed.
- Retainage Rule: hold 20-30% of total contract value for final QA, documentation, and clean handover.

## 6. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu
### Common Pitfalls to Avoid
- [!] Letting a contractor start work on a verbal handshake while legal reviews the SOW, creating IP ownership ambiguity.
- [!] Approving hourly invoices without inspecting intermediate output, resulting in budget exhaustion before usable delivery.
- [!] Forgetting to revoke contractor access after the project ends.

### Verification Checklist
- [ ] Signed SOW with Milestone Schedule, Acceptance Criteria, and IP Assignment.
- [ ] Contractor Onboarding & Least-Privilege Access Checklist (with expiry date).
- [ ] Milestone QA Sign-Off & Invoice Approval Log.
- [ ] Final Handover & Access Revocation Checklist.

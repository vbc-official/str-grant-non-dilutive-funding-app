# Structuring Non-Dilutive R&D Grant and Innovation Award Applications (Cấu trúc hồ sơ xin tài trợ R&D và quỹ đổi mới không pha loãng cổ phần)

> **Category / Danh mục:** Startup, SaaS & Business Finance | **Repository:** `vbc-official/str-grant-non-dilutive-funding-app` | **License:** MIT

- **EN:** Plans and structures competitive non-dilutive R&D grant applications (such as SBIR/STTR, Horizon, or national innovation funds) by aligning technical milestones, budget justification, and commercialization plans.
- **VI:** **Cấu trúc hồ sơ xin tài trợ R&D và quỹ đổi mới không pha loãng cổ phần** - Lập kế hoạch và hoàn thiện hồ sơ xin tài trợ R&D không pha loãng (như SBIR/STTR, Horizon hoặc quỹ đổi mới quốc gia) bằng cách gắn kết mốc kỹ thuật, giải trình ngân sách và kế hoạch thương mại hóa.

---

## 1. Overview & Core Capabilities / Tổng quan & Chức năng

This bilingual SEO skill equips AI agents and practitioners with a complete, repeatable execution workflow for **Structuring Non-Dilutive R&D Grant and Innovation Award Applications** (**Cấu trúc hồ sơ xin tài trợ R&D và quỹ đổi mới không pha loãng cổ phần**):
1. **Input Schema Enforcement / Kiểm tra đầu vào:** Validates 4 required input fields before execution begins.
2. **Structured 5-Step Workflow / Quy trình 5 bước chuẩn:** Guides execution from discovery and standards checks through final deliverable generation.
3. **Guardrails & Quality Gate / Kiểm soát chất lượng:** Enforces domain rules, highlights common failure modes, and provides a 4-item verification checklist.

## 2. When to Use & Sample Prompts / Khi nào sử dụng & Câu lệnh mẫu

- Applying for government R&D grants, university spinout awards, or climate/deep-tech innovation funds.
- Extending startup runway without equity dilution by funding high-risk technical R&D.
- Auditing whether a grant's reporting overhead and timeline fit the company's commercial roadmap.

**Sample Prompts (EN / VI):**
- *"Use `str-grant-non-dilutive-funding-app` to execute Structuring Non-Dilutive R&D Grant and Innovation Award Applications for my current project."*
- *"Áp dụng skill `str-grant-non-dilutive-funding-app` (Cấu trúc hồ sơ xin tài trợ R&D và quỹ đổi mới không pha loãng cổ phần) cho dự án hiện tại và xuất checklist nghiệm thu."*
- *"Generate the required input template and verification checklist for Structuring Non-Dilutive R&D Grant and Innovation Award Applications."*

## 3. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn

- Pursue grants only when the funded R&D milestones directly advance your core commercial product roadmap.
- Treat grant reviewers like technical investors: prove scientific feasibility, clear milestones, and credible commercialization.
- Budget indirect rates, audit/compliance costs, and reimbursement cash-flow lag accurately before applying.

## 4. Required Inputs / Dữ liệu đầu vào

| Input Field | Requirement & Format |
| :--- | :--- |
| **Grant Solicitation / RFP** | Official funding announcement, eligibility rules, award cap, and submission deadline. |
| **Technical Innovation Scope** | Core technical risk/hypothesis, preliminary data, and 6-24 month R&D work packages. |
| **Team & Partner Credentials** | PI/founder bios, academic sub-awardees, and letters of commercial support. |
| **Project Budget & Cash Flow** | Direct labor, equipment, subcontracts, indirect rate, and reimbursement vs advance rules. |

**Sample JSON Payload (`input.json`):**
```json
{
  "Grant Solicitation / RFP": "<Official funding announcement, eligibility rules>",
  "Technical Innovation Scope": "<Core technical risk/hypothesis, preliminary data>",
  "Team & Partner Credentials": "<PI/founder bios, academic sub-awardees, and lett>",
  "Project Budget & Cash Flow": "<Direct labor, equipment, subcontracts, indirect >"
}
```

## 5. Step-by-Step Workflow / Quy trình thực hiện từng bước

### Step 1: Screen Opportunity Fit and Compliance Cost
  - Verify eligibility criteria, IP/march-in rights, and whether the award is cost-reimbursable or milestone-advance.
  - Ensure the grant timeline and deliverables do not distract the team from paying customers.

### Step 2: Map Specific Aims and Technical Work Packages
  - Break the R&D project into 2-3 Specific Aims with quantitative pass/fail technical milestones.
  - Cite preliminary data or benchmarks demonstrating why your approach overcomes current state-of-the-art limits.

### Step 3: Build Compliant Budget and Justification
  - Calculate direct labor hours, fringe benefits, materials, sub-awards (respecting minimum % prime work rules), and indirect/F&A costs.
  - Model working capital needed if the agency reimburses expenses 30-90 days in arrears.

### Step 4: Draft Commercialization and Impact Narrative
  - Present bottoms-up market sizing, target buyers, IP strategy, and letters of support/LOIs from industry partners.
  - Tie technical success directly to follow-on private capital or customer revenue.

### Step 5: Execute Red-Team Review and Portal Submission
  - Score the full draft against the solicitation's published evaluation rubric 7 days before the deadline.
  - Verify all registrations (e.g., SAM/UEI/portal IDs) and submit >= 48 hours early to avoid portal outages.

## 6. Rules, Formulas & Guardrails / Quy tắc & Định mức kiểm soát

- Net Grant Value = Gross Award - (Proposal Prep Cost + Compliance/Audit Overhead + Distraction Opportunity Cost).
- Working Capital Bridge Required = Monthly Reimbursable Burn * Expected Agency Reimbursement Lag (Months).
- Submit all mandatory portal registrations >= 4 weeks before deadline; submit final application >= 48 hours early.

## 7. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu

### Common Pitfalls to Avoid
- [!] Chasing 'grant drift' by building bespoke research projects that have zero overlap with commercial customers.
- [!] Underestimating registration lead times (often 3-6 weeks) and missing the submission portal cutoff.
- [!] Running out of cash while waiting 60-90 days for cost-reimbursable grant invoices to clear.

### Verification Checklist
- [ ] Grant Fit & Cash-Flow Lag Go/No-Go Scorecard
- [ ] Specific Aims and Quantitative Technical Milestone Matrix
- [ ] Compliant Line-Item Budget and Budget Justification
- [ ] Commercialization Narrative, Letters of Support Checklist, and Red-Team Rubric Review

## 8. Installation & Repository Layout / Hướng dẫn Cài đặt & Cấu trúc Kho

### Quick Install / Cài đặt nhanh
```bash
git clone https://github.com/vbc-official/str-grant-non-dilutive-funding-app.git
```

- **Antigravity Plugin:** Copy this repository into `%USERPROFILE%\.gemini\config\plugins\str-grant-non-dilutive-funding-app` (Windows) or `~/.gemini/config/plugins/str-grant-non-dilutive-funding-app` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** Copy `skills/str-grant-non-dilutive-funding-app/` into `.agents/skills/str-grant-non-dilutive-funding-app` or `.claude/skills/str-grant-non-dilutive-funding-app`.

### Repository Layout / Cấu trúc tệp
```text
str-grant-non-dilutive-funding-app/
├── SKILL.md                              # Bilingual EN/VI agent instruction specification
├── skills/str-grant-non-dilutive-funding-app/SKILL.md         # Plugin-compatible skill path
├── plugin.json                           # Antigravity plugin manifest
├── README.md                             # Bilingual EN/VI user & SEO guide
└── assets/icon.svg
```

## License / Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).

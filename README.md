# Wahana Visi Indonesia Database System (`db_wvi`)

A relational database design and implementation project for managing donations, earmarked fund pools, partner NGOs, humanitarian programs, beneficiary allocations, and donor reviews for **Wahana Visi Indonesia (WVI)**.

Developed as a Final Project for the **Database Design** course (2026).

---

## Background & Objectives

WVI previously tracked donor records, donation histories, sponsored child profiles, and fund disbursement logs across fragmented tools (internal web databases, CRM, spreadsheets, and manual messaging channels). This project consolidates those workflows into a single normalized relational database (`db_wvi`) to:

1. Centralize donor profiles and incoming donation transactions.
2. Track earmarked fund pools and multi-entity disbursements across partner NGOs, humanitarian programs, and beneficiaries.
3. Monitor program funding progress against targets, beneficiary sponsorship statuses, and donor ratings.
4. Enforce data integrity through declarative SQL constraints (`PK`, `FK`, `UNIQUE`, `NOT NULL`, `DEFAULT`, and `CHECK`).
5. Answer 8 core business questions through reusable analytical SQL Views.

## Database Overview

The database `db_wvi` is normalized to **Third Normal Form (3NF)** using the `InnoDB` engine (`utf8mb4` / `utf8mb4_general_ci`) and contains **8 tables** with **121 sample rows** spanning October–December 2026:

| Table Name | Type | Row Count | Purpose |
| :--- | :--- | :---: | :--- |
| `benefactor` | Master | 12 | Donor profiles and unique contact emails (includes 2 registered donors without donations yet). |
| `fund` | Master | 10 | Earmarked philanthropic fund pools and balances (includes 1 reserve pool with 0 donations). |
| `ngo` | Master | 10 | Partner NGOs executing humanitarian programs. |
| `beneficiary` | Master | 12 | Anonymized beneficiary profiles (ages 5–16) with `Available` / `Sponsored` status. |
| `program` | Master | 10 | Humanitarian programs covering `Planned`, `In Progress`, and `Finished` statuses. |
| `donates` | Transaction | 25 | Incoming donation transactions (`Success`, `Pending`, `Failed`) across 4 payment methods. |
| `allocates` | Transaction | 22 | Multi-entity fund disbursements linking `fund`, `ngo`, `program`, and `beneficiary`. |
| `program_review` | Transaction | 20 | Donor ratings (`1.0`–`5.0`) and feedback (maximum one review per donor per program). |
| **Total** | **8 Tables** | **121** | Anonymized Q4 2026 synthetic dataset. |

## Business Rules & Integrity Constraints

Core business rules enforced at the database level include:

- **Positive amounts:** Donation amounts, allocation amounts, and program funding targets must be greater than `0` (`CHECK`).
- **Valid email & uniqueness:** Every donor requires a unique email (`NOT NULL`, `UNIQUE`); transaction references and NGO registration numbers are also `UNIQUE`.
- **Child age limit:** Beneficiary age must be between `0` and `18` (`CHECK`).
- **Controlled statuses:** Payment status (`Pending`, `Success`, `Failed`), sponsorship status (`Available`, `Sponsored`), and program status (`Planned`, `In Progress`, `Finished`) use `ENUM` with `DEFAULT` values.
- **Referential integrity:** Foreign keys link all transaction tables to parent master tables with `ON DELETE RESTRICT` and `ON UPDATE CASCADE`.
- **Review integrity:** Ratings are restricted to `1.0`–`5.0` (`CHECK`) with `UNIQUE (benefactor_id, program_id)`.

Validated constraint tests pass for duplicate entries (`#1062`), invalid foreign keys (`#1452`), invalid check values (`#4025`), restricted parent deletion (`#1451`), and default status assignment.

## Business Question Views & Key Insights

`wvi_business_questions_queries.sql` defines 8 reusable SQL Views and previews their outputs:

| No | View Name | Business Question | Key Finding (Sample Data) |
| :-: | :--- | :--- | :--- |
| 1 | `v_monthly_donations` | Total confirmed donations per month | 19 confirmed donations totaling **Rp12,700,000** (peak: Nov 2026 with 7 donations, Rp4,600,000). |
| 2 | `v_payment_method_usage` | Most frequently used payment method | **QRIS** leads in frequency (7 tx, 36.8%, Rp3,150,000); **Transfer** leads in value (6 tx, Rp5,750,000). |
| 3 | `v_top_benefactors` | Donors with the most donations | 3 donors tie with 3 donations each (Rp1,250,000–Rp2,650,000); repeat donors contribute 92.5% of confirmed funds. |
| 4 | `v_fund_donation_summary` | Fund type receiving highest donations | **Dana Infrastruktur Sekolah** leads in value (Rp2,700,000); **Dana Cadangan Darurat** has 0 donations. |
| 5 | `v_program_allocations` | Programs receiving largest allocations | **Kelas Cerdas Pelosok** leads (Rp4,800,000 across 3 allocations), out of Rp28,750,000 total active allocations. |
| 6 | `v_beneficiary_funding` | Total funding received per beneficiary | Active beneficiary funding ranges from Rp1,200,000 to **Rp3,350,000** across all 12 beneficiaries. |
| 7 | `v_program_target_achievement` | Programs achieving funding targets | **3 of 10** programs achieved `100.00%` (`Target Achieved`); lowest achievement is **16.67%**. |
| 8 | `v_program_ratings` | Programs with highest average ratings | All 8 reviewed programs score **4.30–4.85 / 5.00**, led by **Pelatihan UMKM Ibu** (4.85 avg, 2 reviews). |

## How to Run (phpMyAdmin / MariaDB / MySQL)

1. Open **phpMyAdmin** and create a new empty database named `db_wvi` (collation: `utf8mb4_general_ci`).
2. Select `db_wvi`, open the **Import** tab, upload **`wvi_main_data.sql`**, and click **Import** (or **Go**).
3. After confirming all 8 tables and 121 rows are loaded, open the **SQL** or **Import** tab and run **`wvi_business_questions_queries.sql`** to create all 8 analytical views and preview their results.

> **Environment:** MariaDB 10.4.32 / 10.11.19 (`InnoDB`), phpMyAdmin 5.2.1.

## Data Privacy Notice

All personal identities, contact numbers, emails, addresses, and beneficiary profiles in this repository are **fully anonymized/synthetic** for academic purposes while preserving realistic business workflows and relational constraints.

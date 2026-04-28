# How Is Public Money Distributed?
### A Data Analysis of Public Subsidies in the Community of Madrid

## Project Overview

Public transparency should be one of the foundations of any healthy democracy. When governments publish data on how public money is spent, citizens gain the opportunity to ask better questions.

This project uses Spain’s National Grants Database (BDNS) to explore how subsidies were distributed in the Community of Madrid between 2019 and 2026.

The goal of this project was to practice SQL while exploring a simple question: who receives public money, and how visible is that process to citizens?

---

## Dataset

**Source:** Base de Datos Nacional de Subvenciones (BDNS)  
**Scope:** Community of Madrid  
**Records analyzed:** 61,342 subsidy entries  
**Period covered:** January 2019 to February 2026

Main fields used in the analysis:

- `adjudicatario_title` – beneficiary name  
- `importe` – granted amount  
- `fecha_adjudicacion` – award date

---

## Questions Explored

This project aimed to answer a few simple but relevant questions:

1. Who receives the largest amounts of public funding?  
2. Is the money broadly distributed or concentrated among a few organizations?  
3. What are the limits of open data in practice?

---

## Tools Used

- SQL (SQLite)  
- DB Browser for SQLite  

---

## Methodology

The dataset was imported into SQLite and explored through SQL queries using:

- `COUNT()`  
- `SUM()`  
- `GROUP BY`  
- `WHERE`  
- `LIKE`  
- subqueries for percentage calculations

The focus was placed on identifying top beneficiaries, concentration patterns, total funding, and anonymized records.

---

## Key Findings

### 1. Funding is not highly concentrated, but some large recipients stand out

The top 10 beneficiaries received approximately **€72.8 million**, representing **7.8%** of the total funding analyzed.

### 2. Major recipients include established social and cultural organizations

Among the largest recipients were Cruz Roja Española, Cáritas Diocesana de Madrid, and Fundación del Teatro Real.

This suggests that part of the subsidy system supports organizations with existing infrastructure and social reach. Whether this reflects efficiency or entrenchment is a question worth exploring further.

### 3. Transparency has visible limits

Around **61.7% of records** were anonymized, representing **38% of the total funding**.

This means a significant share of public spending cannot be fully traced to clearly identified recipients, even when anonymization is legally justified.

---

## Limitations

- Data for 2026 is incomplete (ending in February).  
- Some organizations may appear under slightly different names.  
- Legal anonymization limits full beneficiary-level analysis.  
- This project focuses only on the Community of Madrid.

---

## What I Learned

Through this project I practiced:

- working with real-world public datasets  
- cleaning and exploring imperfect data  
- writing analytical SQL queries  
- interpreting numbers in context  
- communicating findings clearly

Most importantly, I learned that technical tools matter, but curiosity and critical thinking matter just as much.

---

## Next Steps

Possible future extensions:

- year-by-year trends  
- visual dashboard  
- comparison with other Spanish regions  
- breakdown by sector or funding purpose

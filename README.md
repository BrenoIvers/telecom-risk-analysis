# 🔍 Análise de Risco de Clientes — NovaTelecom Portugal
### Telecom Risk Analysis — NovaTelecom Portugal

---

## 🇵🇹 Português

### Sobre o projeto
Projeto de portfólio desenvolvido para simular o trabalho de um **Risk Analyst** numa operadora de telecomunicações portuguesa.

A análise foi conduzida com base num pedido formal da Direção de Risco e Compliance, cobrindo o primeiro semestre de 2023 (H1 2023), com foco na deteção de padrões de fraude, incumprimento de crédito e inconsistências em dados de clientes.

### Contexto de negócio
A empresa identificou um aumento de 14% nas ocorrências de incumprimento de faturação face ao semestre anterior, e alertas internos relacionados com possíveis duplicações de documentos de identificação na base de clientes.

### Objetivos da análise
1. Distribuição de clientes por tipo de risco
2. Análise de exposição a dívida — total em carteira, média por cliente, distribuição por meses de atraso
3. Deteção de documentos duplicados e identidades sintéticas
4. Score médio de risco por segmento e plano tarifário
5. Evolução mensal de adesões de alto risco (score ≥ 50)

### Ferramentas utilizadas
| Ferramenta | Uso |
|---|---|
| SQL Server (SSMS) | Extração e análise de dados |
| T-SQL | Queries, VIEWs, agregações |
| Power BI | Visualização dos resultados |

### Estrutura do repositório
```
📁 telecom-risk-analysis/
├── 📄 README.md
├── 📄 analise_risco_H1_2023.sql   ← queries principais
├── 📄 ordem_servico_risco_2023.docx ← pedido formal da análise
└── 📁 dataset/
    └── 📄 telecom_risco_clientes.csv  ← dataset sintético (10.000 clientes)
```

### Nota sobre os dados
O dataset utilizado é **sintético**, gerado especificamente para este projeto com o objetivo de simular cenários reais de risco em telecomunicações. Nenhum dado real de clientes foi utilizado. A geração de dados sintéticos para portfólio é prática comum na área de dados, em conformidade com o RGPD.

---

## 🇬🇧 English

### About the project
Portfolio project designed to simulate the work of a **Risk Analyst** at a Portuguese telecommunications company.

The analysis was conducted based on a formal request from the Risk & Compliance department, covering the first half of 2023 (H1 2023), focusing on fraud pattern detection, credit default, and customer data inconsistencies.

### Business context
The company identified a 14% increase in billing defaults compared to the previous semester, along with internal alerts related to possible identity document duplication in the active customer base.

### Analysis objectives
1. Customer distribution by risk type
2. Debt exposure analysis — total portfolio, average per customer, distribution by months overdue
3. Detection of duplicate documents and synthetic identities
4. Average risk score by customer segment and pricing plan
5. Monthly trend of high-risk onboardings (score ≥ 50)

### Tools used
| Tool | Purpose |
|---|---|
| SQL Server (SSMS) | Data extraction and analysis |
| T-SQL | Queries, VIEWs, aggregations |
| Power BI | Results visualization |

### Repository structure
```
📁 telecom-risk-analysis/
├── 📄 README.md
├── 📄 analise_risco_H1_2023.sql   ← main queries
├── 📄 ordem_servico_risco_2023.docx ← formal analysis request
└── 📁 dataset/
    └── 📄 telecom_risco_clientes.csv  ← synthetic dataset (10,000 customers)
```

### Data disclaimer
The dataset used is **synthetic**, generated specifically for this project to simulate real-world telecom risk scenarios. No real customer data was used. The use of synthetic data for portfolio purposes is standard practice in the data field, compliant with GDPR.

---

*Developed by Breno Ivers · June 2026*

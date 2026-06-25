-- ================================================================
-- PROJETO: Análise de Risco de Clientes — NovaTelecom Portugal
-- AUTOR:   Breno Ivers
-- DATA:    junho 2026
-- FONTE:   Dataset sintético para fins de portfólio
-- TOOLS:   SQL Server (SSMS)
-- ================================================================

USE Telecon_risk_Clients

GO
--VIEW PARA SER USADO NA COLETA DE DADOS APENAS DO PERIODO SOLICITADO

CREATE VIEW H1_2023 AS
SELECT 
	*
FROM
	clientes_telecom
WHERE data_adesao BETWEEN CAST('01/01/2023' AS DATETIME) AND CAST('30/06/2023' AS DATETIME)
GO

--1.Distribuição de clientes por tipo de risco 
--volume e percentagem de clientes classificados em cada categoria (Normal, Dív	ida, Fraude confirmada, Documento duplicado, Identidade sintética, Pagamento suspeito, Múltiplas contas)

--TOTAL de clientes
DECLARE @totalC FLOAT = (SELECT COUNT(*) FROM H1_2023)
--1211

SELECT 
	tipo_risco, 
	COUNT(*) AS 'Quantidade de clientes',
	FORMAT(CAST(COUNT(*) AS FLOAT)/ @totalC, 'P') AS Porcentagem
FROM 
	H1_2023
GROUP BY tipo_risco

--2.Análise de exposição a dívida 
--total de dívida em carteira, média por cliente em incumprimentos

SELECT 
	 FORMAT(SUM(divida_atual_eur), 'C', 'pt-PT') AS 'TOTAL DIVIDA',
	 COUNT(*) AS 'Total_divida_Carteira',
	 ROUND(AVG(divida_atual_eur), 2) AS 'Media de divida'
FROM
	H1_2023
WHERE meses_atraso > 0 AND divida_atual_eur > 0

--distribuição por número de meses de atraso. Identificar os segmentos com maior concentração de risco

SELECT 
	meses_atraso,
	COUNT(*) AS 'qntd_clientes'
FROM
	H1_2023
WHERE meses_atraso > 0
GROUP BY meses_atraso
ORDER BY meses_atraso DESC

--3.Deteção de documentos duplicados e identidades sintéticas
-- listagem de NIFs com mais de um registo ativo

SELECT 
	nif,
	COUNT(*) AS Ocorrencias
FROM
	H1_2023
GROUP BY nif
HAVING COUNT(*) > 1

--clientes com inconsistências entre dados de identificação

SELECT
	*
FROM
	H1_2023
WHERE LEN(nif) < 9 OR
CAST(data_nascimento AS DATETIME) < CAST('01/01/1920' AS DATETIME) OR 
CAST(data_nascimento AS DATETIME) > GETDATE()

--Calcular o impacto financeiro potencial (faturação em risco)
SELECT 
	FORMAT(SUM(divida_atual_eur), 'C', 'pt-PT') AS ImpactoFinanceiro
FROM 
	H1_2023
WHERE estado_contrato = 'Ativo' AND flag_conta_multipla > 0


--4.Score médio de risco por segmento e plano
--identificar quais os planos tarifários com maior score médio de risco.
--identificar quais os segmentos de clientes (Residencial, Empresarial, Sénior, Jovem) com maior score médio de risco.

SELECT
	plano_atual,
	segmento,
	ROUND(AVG(score_risco), 2) AS 'Score_AVGrisco',
	COUNT(*) AS 'total_clientes'
FROM	
	H1_2023
GROUP BY plano_atual, segmento
ORDER BY ROUND(AVG(score_risco), 2) DESC


--5.Evolução temporal das adesões de alto risco 
--identificar se existe concentração de contratos com score de risco elevado (≥ 50) em determinados períodos de adesão,o que pode indicar falhas nos controlos de onboarding.

SELECT 
	DATENAME(YEAR,data_adesao) AS ANO,
	DATENAME(MONTH, data_adesao) AS Mês,
	COUNT(score_risco) AS ScoreRisco
FROM
	H1_2023
WHERE score_risco >= 50
GROUP BY 
	DATENAME(YEAR,data_adesao),
	DATENAME(MONTH, data_adesao),
	DATEPART(MONTH, data_adesao),
	DATEPART(YEAR,data_adesao)
ORDER BY 
	DATEPART(MONTH, data_adesao),	
	DATEPART(YEAR,data_adesao)




	




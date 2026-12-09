**Aluna:** Suzan Christoff | **Turma:** Visualização de Dados e Business Intelligence T4

## Objetivos

Analisar os dados de RH de uma empresa fictícia com os seguintes objetivos:

1. Analisar a distribuição de salários por departamento e cargo. 
2. Analisar salários e distribuição geográfica (Cidade, Estado ou País)

## Base de dados

| Tabela        | Descrição                                      | Fato ou Dimensão |
|---------------|------------------------------------------------|------------------|
| `HR.COUNTRIES`| Id e nomes dos países onde a empresa tem funcionários e id da região/continente| DIMENSÃO|
| `HR.DEPARTMETS`      | Id e nome do departamento, id do gerente do departamento e id do endereço do departamento| DIMENSÃO                  |
| `HR.EMPLOYEES`| Id, nome e sobrenome de cada funcionário, endereço de e-mail, telefone, data de contratação, id do cargo, salário, comissão percentual,  id do gerente e id do departamento     | FATO
| `HR.JOBS`     | Id e nome do cargo, menor e maior salário do cargo       | DIMENSÃO
| `HR.JOB_HISTORY` | Id do funcionário, data de início e data de fim, id do cargo e id do departamento                  | FATO
| `HR.LOCATIONS`         | Id do endereço, nome da rua, código postal, cidade, estado/província e id do país                                   | DIMENSÃO
| `HR.REGIONS`         | Id e nome da região (continente)        | DIMENSÃO

## Contexto de negócio

A área de Recursos Humanos precisa acompanhar informações sobre funcionários, cargos, departamentos, salários e locais de trabalho para apoiar decisões do dia a dia. Esses dados ajudam a entender a estrutura da empresa, identificar padrões e apoiar análises simples que podem melhorar a gestão.

## Desafio

A equipe de análise foi chamada para estudar os dados de RH da empresa, com foco em funcionários, cargos, departamentos, salários e distribuição geográfica. O objetivo é entender melhor a distribuição dos salários, a relação entre cargos e departamentos e os padrões de remuneração por região.

A equipe de RH precisa das seguintes informações:

**Query 1 — Salário por Departamento e Cargo:**  
Objetivo: analisar a distribuição de salários por departamento e cargo.  
Relacionamento sugerido: EMPLOYEES com LEFT JOIN em DEPARTMENTS e JOBS.

**Query 2 — Funcionários por Região (com localização)**  
Objetivo: analisar salários e distribuição geográfica (Cidade, Estado ou País).  
Relacionamento sugerido: EMPLOYEES com LEFT JOIN em DEPARTMENTS, LOCATIONS, COUNTRIES e REGIONS.

## Perguntas de negócios

1. Quais departamentos e cargos pagam os maiores salários? 
2. A distribuição salarial entre os departamentos é diferente?
3. E como é a distribuição salarial entre as localidades? Quais pagam os maiores salários?
4. Funcionários com salários mais altos permanecem mais tempo na empresa?
5. Qual departamento tem maior representatividade no custo com folha salarial?
6. Há departamentos, cargos ou funcionários com ganhos muito acima da média? 
7. Quanto tempo um funcionário fica em média no mesmo cargo?






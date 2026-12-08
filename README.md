**Aluna:** Suzan Christoff | **Turma:** Visualização de Dados e Business Intelligence T4

## Objetivos

Analisar os dados de RH de uma empresa fictícia com os seguintes objetivos:

1. Analisar a distribuição de salários por departamento e cargo. 
2. Analisar salários e distribuição geográfica (Cidade, Estado ou País)

## Base de dados

| Tabela        | Descrição                                      | Fato ou Dimensão |
|---------------|------------------------------------------------|------------------|
| `HR.COUNTRIES`| Nomes dos países onde a empresa tem funcionários| DIMENSÃO|
| `HR.DEPARTMETS`      | Id e nome do departamento, id do gerente do departamento e id do endereço do departamento| DIMENSÃO                  |
| `HR.EMPLOYEES`| Id, nome e sobrenome de cada funcionário, endereço de e-mail, telefone, data de contratação, id do cargo, salário, comissão percentual,  id do gerente e id do departamento     | FATO
| `HR.JOBS`     | Id e nome do cargo, menor e maior salário do cargo       | DIMENSÃO
| `HR.JOB_HISTORY` | Id do funcionário, data de início e data de fim, id do cargo e id do departamento                  |
| `HR.LOCATIONS`         | Id do endereço, nome da rua, código postal, cidade, estado/província e id do país                                   | DIMENSÃO
| `HR.REGIONS`         | Id e nome da região (continente)        | DIMENSÃO






**Aluna:** Suzan Christoff | **Turma:** Visualização de Dados e Business Intelligence T4

## Apresentação

Este projeto tem como finalidade analisar uma base de dados de RH de uma empresa fictícia, com o intuito de compreender  de maneira mais aprofundada a distribuição salarial da empresa. Com isso, espera-se que as decisões relativas à promoções, reajustes, bônus e planos de cargos e salários deixem de depender apenas de percepções e passem a ser baseadas em dados confiáveis e organizados.

## Contexto/problema de negócio

Para tomar decisões relativas à promoções, reajustes, bônus e planos de cargos e salários, a área de Recursos Humanos precisa acompanhar informações sobre funcionários, cargos, departamentos, salários e locais de trabalho. Diante disso, 


A área de Recursos Humanos precisa acompanhar informações sobre funcionários, cargos, departamentos, salários e locais de trabalho para apoiar decisões relativas à promoções, reajustes, bônus e planos de cargos e salários


entender melhor a distribuição dos salários, a relação entre cargos e departamentos e os padrões de remuneração por região.



## Objetivos

1. Analisar a distribuição de salários por departamento e cargo, comparando média, mediana e desvio padrão.
2. Analisar salários por cidade, estado, país e região
3. Analisar distribuição geográfica
4. Comparar médias salariais entre departamentos e cargos 
5. Analisar mediana e desvio padrão para identificar assimetrias
6. Identificar distorções internas(funcionários com salário muito menor ou maior do que os valores mínimo e máximo estabelecidos para o cargo)
7. Analisar correlação entre remuneração e tempo de empresa

## Perguntas de negócio a serem respondidas

1. Quantos cargos e departamentos existem?
2. Quais departamentos e cargos pagam os maiores salários? 
2. A distribuição salarial entre os departamentos é diferente?
3. Como é a distribuição salarial entre as localidades? Quais pagam os maiores salários?
4. Salários mais altos têm relação com tempo de empresa?
5. Qual departamento tem maior representatividade no custo com folha salarial?
6. Há departamentos, cargos ou funcionários com ganhos muito acima da média? 
7. Quanto tempo um funcionário fica em média no mesmo cargo?
8. Em quais regiões estão concentrados os maiores custos com pessoal?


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

## Consultas necessárias para o levantamento das informações

**Query 1 — Salário por Departamento e Cargo:**  
Objetivo: analisar a distribuição de salários por departamento e cargo.  

**Query 2 — Funcionários e Salários por Região (com localização)**  
Objetivo: analisar salários e distribuição geográfica (Cidade, Estado ou País).  

## Resultados e insights











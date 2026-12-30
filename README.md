**Aluna:** Suzan Christoff | **Turma:** Visualização de Dados e Business Intelligence T4

## Apresentação

Projeto de análise de dados de RH que tem como objetivo contribuir para que as decisões tomadas pelos gestores da área deixem de se basear apenas em percepções e passem a ser fundamentadas em dados confiáveis e organizados.

## Contexto

Diariamente, gestores de recursos humanos precisam tomar decisões relativas a promoções, reajustes, bônus e planos de cargos e salários. Para tanto, é fundamental que tenham à disposição dados atualizados e confiáveis sobre funcionários, cargos, departamentos, salários e locais de trabalho, a fim de que essas decisões possam ser tomadas em tempo hábil e com maior assertividade.

## Objetivos

1. Entender melhor a distribuição dos salários, analisando a distribuição por departamento e cargo comparando média, mediana e desvio padrão.
2. Analisar salários por cidade, estado, país e região, identificando padrões de remuneração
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

## Consultas necessárias para o levantamento das informações

**Query 1 — Salário por Departamento e Cargo:**  
Objetivo: analisar a distribuição de salários por departamento e cargo.  

**Query 2 — Funcionários e Salários por Região (com localização)**  
Objetivo: analisar salários e distribuição geográfica (Cidade, Estado ou País).  

## Resultados e insights











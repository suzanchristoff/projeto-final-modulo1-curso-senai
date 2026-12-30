-- Conhecendo a base de dadps

-- Tabela países - há quantos países na tabela
SELECT COUNT(COUNTRY_NAME)
FROM HR.COUNTRIES

-- Tabela países - países únicos
SELECT COUNT (DISTINCT COUNTRY_NAME) AS total_unicos
FROM HR.COUNTRIES

-- Tabela países - códigos duplicados
SELECT COUNTRY_ID, COUNT(*)AS ocorrencias
FROM HR.COUNTRIES
GROUP BY COUNTRY_ID
HAVING ocorrencias > 1

-- Tabela países - contagem de id e nomes das regiões
-- Existe algum país em HR.COUNTRIES cujo REGION_ID não existe em HR.REGIONS?
SELECT C.REGION_ID, R.REGION_NAME, COUNT(*)AS ocorrencias
FROM HR.COUNTRIES C
LEFT OUTER JOIN HR.REGIONS R ON C.REGION_ID = R.REGION_ID
GROUP BY C.REGION_ID, R.REGION_NAME
ORDER BY ocorrencias DESC;

-- Tabela departamentos
SELECT *
FROM HR.DEPARTMENTS

-- Tabela departamentos - há quantos departamentos 
SELECT COUNT(DEPARTMENT_NAME)
FROM HR.DEPARTMENTS


-- Tabela localização - há quantas regiões distintas
SELECT COUNT(DISTINCT LOCATION_ID) AS total_unicos
FROM HR.LOCATIONS;

-- Há quantos departamentos em cada endereço?
SELECT D.LOCATION_ID, L.CITY, COUNT(D.DEPARTMENT_ID) AS total_departamentos
FROM HR.DEPARTMENTS D
LEFT OUTER JOIN HR.LOCATIONS L ON D.LOCATION_ID=L.LOCATION_ID
GROUP BY D.LOCATION_ID, L.CITY
ORDER BY total_departamentos DESC;

-- Tabela de cargos
-- Há quantos cargos distintos?
SELECT COUNT (DISTINCT JOB_TITLE)
FROM HR.JOBS;

-- Tabela histórico de cargos - contagem de registros
SELECT COUNT(*) 
FROM HR.JOB_HISTORY
;
-- Há quantos funcionários com histórico de data de início e fim no cargo
SELECT COUNT(*) 
FROM HR.JOB_HISTORY
;

-- Tabela funcionários
SELECT COUNT(*)
FROM HR.EMPLOYEES;

-- Tabela funcionários - quantos registros há?
SELECT COUNT (*)
FROM HR.EMPLOYEES;

-- Tabela funcionários - há funcionários com mesmo nome e sobrenome(duplicados)
SELECT FIRST_NAME, LAST_NAME, COUNT (*) as ocorrencias
FROM HR.EMPLOYEES
GROUP BY FIRST_NAME, LAST_NAME
HAVING ocorrencias >1 ;


-- Query 1 - Salários por departamento e cargo

SELECT 
E.EMPLOYEE_ID,
E.FIRST_NAME,
E.LAST_NAME,
J.JOB_TITLE,
D.DEPARTMENT_NAME,
E.SALARY

FROM HR.EMPLOYEES E 
LEFT JOIN HR.JOBS J 
    ON E.JOB_ID = J.JOB_ID

LEFT JOIN HR.DEPARTMENTS D
    ON E.DEPARTMENT_ID = D.DEPARTMENT_ID

WHERE E.SALARY IS NOT NULL;

-- Query 2 - Funcionários por região, incluindo informações de localização

SELECT 
E.EMPLOYEE_ID,
E.FIRST_NAME,
E.LAST_NAME,
E.SALARY,
L.CITY,
L.STATE_PROVINCE,
C.COUNTRY_NAME,
R.REGION_NAME

FROM HR.EMPLOYEES E
LEFT JOIN HR.DEPARTMENTS D
    ON E.DEPARTMENT_ID = D.DEPARTMENT_ID

LEFT JOIN HR.LOCATIONS L
    ON D.LOCATION_ID = L.LOCATION_ID

LEFT JOIN HR.COUNTRIES C
    ON L.COUNTRY_ID = C.COUNTRY_ID

LEFT JOIN HR.REGIONS R 
    ON C.REGION_ID = C.REGION_ID
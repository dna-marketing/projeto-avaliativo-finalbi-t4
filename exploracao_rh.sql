-- Consultas exploratórias do esquema HR (FreeSQL)
-- Objetivo: conhecer as tabelas antes de montar as Queries 1 e 2.
-- Este arquivo NÃO é a entrega das queries finais:
-- as consultas do projeto estão em query_01_rh.sql e query_02_rh.sql.

-- 1. Tabelas do esquema HR
SELECT TABLE_NAME
FROM ALL_TABLES
WHERE OWNER = 'HR'
ORDER BY TABLE_NAME;

-- 2. Tabela EMPLOYEES (Colunas e tipos de dados)
SELECT COLUMN_NAME, 
        DATA_TYPE, 
        NULLABLE
FROM ALL_TAB_COLUMNS
WHERE OWNER = 'HR' 
    AND TABLE_NAME = 'EMPLOYEES'
ORDER BY COLUMN_ID;

-- 3. Salários vazios - (Média e Mediana com NULLs)
SELECT COUNT(*)      AS total_funcionarios,
       COUNT(SALARY) AS com_salario,
       MIN(SALARY)   AS menor_salario,
       MAX(SALARY)   AS maior_salario
FROM HR.EMPLOYEES;

-- 4. Funcionários sem cargo
SELECT COUNT(*) AS funcionarios_sem_cargo
FROM HR.EMPLOYEES
WHERE JOB_ID IS NULL;


-- 5. consultando qtos funcionários não tem departamento
SELECT COUNT(*) AS funcionarios_sem_departamento
FROM HR.EMPLOYEES 
WHERE DEPARTMENT_ID IS NULL;

-- Tabela DEPARTMENTS

-- 6. Departamento sem funcionário
SELECT D.DEPARTMENT_ID,
       D.DEPARTMENT_NAME
FROM HR.DEPARTMENTS D
LEFT JOIN HR.EMPLOYEES E
  ON D.DEPARTMENT_ID = E.DEPARTMENT_ID
WHERE E.EMPLOYEE_ID IS NULL;

-- 7. Departamentos sem localização
SELECT COUNT(*) AS departamentos_sem_localizacao
FROM HR.DEPARTMENTS
WHERE LOCATION_ID IS NULL;

-- 8. O caminho até a região
SELECT L.LOCATION_ID,
       L.CITY,
       C.COUNTRY_NAME,
       R.REGION_NAME
FROM HR.LOCATIONS L
LEFT JOIN HR.COUNTRIES C ON L.COUNTRY_ID = C.COUNTRY_ID
LEFT JOIN HR.REGIONS R   ON C.REGION_ID  = R.REGION_ID
FETCH FIRST 10 ROWS ONLY;

--
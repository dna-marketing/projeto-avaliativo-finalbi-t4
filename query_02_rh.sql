-- Query 2: salários por região
-- Objetivo: reunir, para cada funcionário, o salário e o local onde trabalha
-- (cidade, país e região), para analisar como os salários se distribuem entre regiões.
git checkout -b query-02-rh

SELECT E.EMPLOYEE_ID,
       E.SALARY,
       L.CITY,
       C.COUNTRY_NAME,
       R.REGION_NAME
FROM HR.EMPLOYEES E
LEFT JOIN HR.DEPARTMENTS D
  ON E.DEPARTMENT_ID = D.DEPARTMENT_ID      -- 1º elo: do funcionário ao departamento
LEFT JOIN HR.LOCATIONS L
  ON D.LOCATION_ID = L.LOCATION_ID          -- 2º elo: do departamento à localização (cidade)
LEFT JOIN HR.COUNTRIES C
  ON L.COUNTRY_ID = C.COUNTRY_ID            -- 3º elo: da localização ao país
LEFT JOIN HR.REGIONS R
  ON C.REGION_ID = R.REGION_ID              -- 4º elo: do país à região (o código vem de C)
WHERE E.SALARY IS NOT NULL                  -- só funcionários com salário preenchido (hoje, 107 de 107)
ORDER BY E.EMPLOYEE_ID;

-- P.S.: o LEFT JOIN mantém o funcionário sem departamento (ID 178), que vem sem cidade, país e região.
-- Sem GROUP BY de propósito: o resultado tem uma linha por funcionário (107 linhas).
-- Média, mediana e outliers são calculados depois, no Python.
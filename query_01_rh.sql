-- Query 1: salários por departamento e cargo
-- Objetivo: reunir, para cada funcionário, o salário, o cargo e o departamento,
-- para analisar como os salários se distribuem entre departamentos e cargos.

SELECT E.EMPLOYEE_ID,
       E.SALARY,
       J.JOB_TITLE,
       D.DEPARTMENT_NAME
FROM HR.EMPLOYEES E

LEFT JOIN HR.JOBS J                     --troca o código do cargo (JOB_ID) pelo nome (JOB_TITLE)
  ON E.JOB_ID = J.JOB_ID
LEFT JOIN HR.DEPARTMENTS D              --troca o código do departamento pelo nome.
  ON E.DEPARTMENT_ID = D.DEPARTMENT_ID  
WHERE E.SALARY IS NOT NULL              --mantém só funcionários com salário preenchido (hoje são todos: 107 de 107)
ORDER BY E.EMPLOYEE_ID;

-- P.S:LEFT JOIN mantém o funcionário sem departamento (ID 178), que vem com o campo vazio.
-- Sem GROUP BY de propósito: o resultado tem uma linha por funcionário (107 linhas).
-- Média, mediana e outliers são calculados depois, no Python.


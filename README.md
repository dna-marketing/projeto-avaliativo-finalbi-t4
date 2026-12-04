# Projeto Avaliativo – Módulo 1
## Análise de Dados de RH com FreeSQL, SQL e Python

**Aluna:** Edna Amâncio Correia
**Turma:** Visualização de Dados e Business Intelligence T4
**Curso:** SENAI/SC – Situação de Aprendizagem (Projeto Avaliativo) – Módulo 1, Semana 13

---

## Objetivo

Praticar SQL, Python e análise de dados em uma rotina básica de analista: buscar dados de RH no banco FreeSQL com duas consultas, exportar os resultados em CSV, fazer uma Análise Exploratória de Dados (EDA) em Python e organizar tudo em um repositório no GitHub.

## Contexto

Em muitas empresas, a área de Recursos Humanos precisa acompanhar informações sobre funcionários, cargos, departamentos, salários e locais de trabalho para apoiar decisões do dia a dia. Esses dados ajudam a entender a estrutura da empresa, identificar padrões e apoiar análises simples que podem melhorar a gestão.

## Base de dados

- **Banco:** [FreeSQL](https://freesql.com/) (Oracle), acessado pelo navegador
- **Esquema:** Human Resources (HR)

| Tabela | O que guarda | Fato ou Dimensão? |
|---|---|---|
| `HR.EMPLOYEES` | Funcionários: nome, salário, comissão, cargo e departamento | FATO (principal) |
| `HR.JOB_HISTORY` | Histórico de cargos de cada funcionário (não usada nas queries) | FATO (histórico) |
| `HR.DEPARTMENTS` | Departamentos: código, nome, gerente e local | DIMENSÃO |
| `HR.JOBS` | Cargos: código, nome e faixa salarial (mínimo e máximo) | DIMENSÃO |
| `HR.LOCATIONS` | Locais: endereço, cidade, estado ou província e país | DIMENSÃO |
| `HR.COUNTRIES` | Países: código, nome e região | DIMENSÃO |
| `HR.REGIONS` | Regiões: código e nome | DIMENSÃO |

> O esquema HR é um banco transacional, não um modelo estrela. A classificação acima é uma analogia: `EMPLOYEES` concentra os valores a analisar (salário) e as demais tabelas descrevem esses dados.

**Como as tabelas se ligam:** cada tabela se liga à outra por um código que aparece nas duas.

- Funcionário + Cargo: `JOB_ID` (está em `EMPLOYEES` e em `JOBS`)
- Funcionário + Departamento: `DEPARTMENT_ID` (está em `EMPLOYEES` e em `DEPARTMENTS`)
- Departamento + Local: `LOCATION_ID` (está em `DEPARTMENTS` e em `LOCATIONS`)
- Local + País: `COUNTRY_ID` (está em `LOCATIONS` e em `COUNTRIES`)
- País + Região: `REGION_ID` (está em `COUNTRIES` e em `REGIONS`)

## Problema a ser resolvido

A equipe de RH precisa de duas informações:

1. **Salário por departamento e cargo:** como os salários se distribuem entre departamentos e cargos.
2. **Funcionários por região, com localização:** como salários e funcionários se distribuem geograficamente (cidade, estado ou país).

## Desafio

Entender melhor a distribuição dos salários, a relação entre cargos e departamentos e os padrões de remuneração por região, usando:

- duas consultas SQL, cada uma com **pelo menos dois `LEFT JOIN`**;
- um filtro com **`WHERE` simples**;
- exportação dos resultados em **CSV**;
- **EDA em Python**, com média, mediana, mínimo e máximo;
- **pelo menos um gráfico** (histograma ou boxplot).

---

## Organização das tarefas

- [x] Montar a Query 1
- [x] Montar a Query 2
- [x] Salvar as consultas em arquivos `.sql`
- [x] Exportar os dados para CSV
- [ ] Ler os CSVs no Python
- [ ] Fazer a análise exploratória
- [ ] Criar os gráficos
- [ ] Escrever os resultados no README.md
- [ ] Gravar o vídeo de apresentação (até 7 minutos)
- [ ] Revisar o projeto final
- [ ] Submeter os links no AVA (até 14/12/2026, às 22h)

---
## Consultas SQL

| Consulta | Arquivo | Pergunta que responde | Tabelas ligadas (`LEFT JOIN`) | Filtro (`WHERE`) | Resultado |
|---|---|---|---|---|---|
| Query 1 | `query_01_rh.sql` | Como os salários se distribuem entre departamentos e cargos? | EMPLOYEES com JOBS e DEPARTMENTS | `SALARY IS NOT NULL` | `query_01_rh.csv` (107 linhas) |
| Query 2 | `query_02_rh.sql` | Como os salários se distribuem entre regiões? | EMPLOYEES com DEPARTMENTS, LOCATIONS, COUNTRIES e REGIONS | `SALARY IS NOT NULL` | `query_02_rh.csv` (107 linhas) |

Antes das duas consultas, fiz uma exploração do esquema HR, registrada em `exploracao_rh.sql`.

## Como os dados foram buscados e tratados

- **Onde:** as consultas foram executadas no FreeSQL (Oracle online), no esquema HR, sem instalar nada.
- **Exploração:** conferi as tabelas, as colunas e os valores vazios. Todos os 107 funcionários têm salário e cargo, todos os departamentos têm localização, 1 funcionário não tem departamento e 16 departamentos não têm funcionários.
- **Por que `LEFT JOIN`:** ele parte da tabela de funcionários e mantém todos eles, mesmo o que não tem departamento. Com `INNER JOIN` essa pessoa sumiria sem aviso.
- **Sem `GROUP BY`:** cada consulta devolve uma linha por funcionário. Média, mediana e outliers são calculados depois, no Python.
- **Exportação:** os resultados foram exportados em CSV pelo botão Download do FreeSQL.
- **Tratamento no Python:** o funcionário sem departamento será identificado como "Sem departamento".

## Análise em Python

- Leitura dos arquivos `query_01_rh.csv` e `query_02_rh.csv`
- Estatísticas descritivas: média, mediana, valor mínimo e valor máximo
- Gráficos: histograma (distribuição de salários) e/ou boxplot (salário por departamento ou por região)
- Identificação de outliers (salários fora do padrão)

**Explicação da análise:** (a preencher)

## Principais resultados e insights

(a preencher depois da análise)

## Gráficos

(inserir aqui as imagens dos gráficos gerados)


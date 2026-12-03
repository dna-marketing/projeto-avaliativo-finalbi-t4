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

- Funcionário → Cargo: `JOB_ID` (está em `EMPLOYEES` e em `JOBS`)
- Funcionário → Departamento: `DEPARTMENT_ID` (está em `EMPLOYEES` e em `DEPARTMENTS`)
- Departamento → Local: `LOCATION_ID` (está em `DEPARTMENTS` e em `LOCATIONS`)
- Local → País: `COUNTRY_ID` (está em `LOCATIONS` e em `COUNTRIES`)
- País → Região: `REGION_ID` (está em `COUNTRIES` e em `REGIONS`)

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

- [ ] Montar a Query 1
- [ ] Montar a Query 2
- [ ] Salvar as consultas em arquivos `.sql`
- [ ] Exportar os dados para CSV
- [ ] Ler os CSVs no Python
- [ ] Fazer a análise exploratória
- [ ] Criar os gráficos
- [ ] Escrever os resultados no README.md
- [ ] Gravar o vídeo de apresentação (até 7 minutos)
- [ ] Revisar o projeto final
- [ ] Submeter os links no AVA (até 14/12/2026, às 22h)

---

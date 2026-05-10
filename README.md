# Industrialisation donnees hypermarche

## Objectif

Apprendre l'Analytics Engineering avec **dbt** sur les commandes d'un hypermarche.
Ce projet fonctionne avec **deux moteurs de donnees** :
- **DuckDB** : developpement local, rapide et gratuit
- **Snowflake** : production cloud, scalable

Projet inspire du repo [dbt_hypermarche](https://github.com/AntoineGiraud/dbt_hypermarche) d'Antoine Giraud.

## Structure du projet
## Deux modes d'execution

### Mode DuckDB (local)
`cd dbt`
`dbt build --target dev_duckdb`

### Mode Snowflake (cloud)
`cd dbt`
`dbt build --target dev_snowflake`

## Commandes dbt importantes

| Commande | Role |
|----------|------|
| `dbt seed` | Charge les CSV dans le warehouse |
| `dbt run` | Execute les modeles |
| `dbt test` | Lance les tests |
| `dbt build` | Execute modeles + tests |
| `dbt build --target dev_snowflake` | Execute sur Snowflake |
| `dbt docs generate` | Genere la documentation |
| `dbt docs serve` | Lance le serveur de doc |

## Installation

### Prerequis
- [git](https://git-scm.com/install/windows)
- [Python](https://www.python.org/downloads/) ou [uv](https://docs.astral.sh/uv/)
- [DuckDB](https://duckdb.org/install/) (pour le mode local)
- [VS Code](https://code.visualstudio.com/) (editeur recommande)

### Setup
1. `git clone https://github.com/Deem50/dbt_hypermarche.git`
2. `cd dbt_hypermarche`
3. `pip install dbt-core dbt-duckdb dbt-snowflake`
4. `cd dbt && dbt build`

## Auteur
Boubacar Dembele - Universite Toulouse Capitole

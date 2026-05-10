# Industrialisation donnees hypermarche

## Objectif

Apprendre l'Analytics Engineering avec **dbt** et **DuckDB** sur les commandes d'un hypermarche.

Projet inspire du repo [dbt_hypermarche](https://github.com/AntoineGiraud/dbt_hypermarche) d'Antoine Giraud.

## Structure du projet

- `dbt/models/stg/` : Staging (nettoyage des donnees brutes)
- `dbt/models/dtm/` : Datamart (tables finales pour l'analyse)
- `dbt/macros/` : Fonctions SQL reutilisables
- `dbt/tests/` : Tests personnalises
- `input/` : Donnees sources (CSV, Excel)
- `images/` : Images pour la documentation

## Commandes dbt importantes

| Commande | Role |
|----------|------|
| `dbt ls` | Liste les modeles |
| `dbt run` | Execute les modeles |
| `dbt test` | Lance les tests |
| `dbt build` | Execute modeles + tests |
| `dbt docs generate` | Genere la documentation |
| `dbt docs serve` | Lance le serveur de doc |

## Installation

1. `git clone https://github.com/Deem50/dbt_hypermarche.git`
2. `cd dbt_hypermarche`
3. Installer les dependances Python et dbt
4. `cd dbt && dbt build`

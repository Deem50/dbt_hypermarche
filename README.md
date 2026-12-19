# Industrialisation des données d'un hypermarché avec dbt

![dbt](https://img.shields.io/badge/dbt-core-FF694B?logo=dbt&logoColor=white)
![DuckDB](https://img.shields.io/badge/DuckDB-local-FFF000?logo=duckdb&logoColor=black)
![Snowflake](https://img.shields.io/badge/Snowflake-cloud-29B5E8?logo=snowflake&logoColor=white)

## Objectif

Mettre en pratique l'**Analytics Engineering** avec **dbt** sur les commandes d'un hypermarché :
données brutes, nettoyage, modélisation en couches, tests de qualité et documentation.

Le même projet tourne sur **deux moteurs** :
- **DuckDB** : développement local, rapide et gratuit ;
- **Snowflake** : exécution dans le cloud, comme en production.

Projet inspiré du dépôt [dbt_hypermarche](https://github.com/AntoineGiraud/dbt_hypermarche) d'Antoine Giraud.

## Architecture

```
Sources CSV (achats, retours, personnes)
        │
        ▼
stg  (vues)    stg_commande, stg_retour_commande, stg_zone_has_responsable
        │      nettoyage, typage, renommage
        ▼
dtm  (tables)  dim_client
               modèles prêts pour l'analyse et la BI
```

## Structure du projet

```
dbt/
├── dbt_project.yml        configuration du projet (couches, schémas, matérialisations)
├── profiles.yml           connexions DuckDB et Snowflake
├── macros/                macro generate_schema_name (un schéma par couche)
├── models/
│   ├── src_hypermarche.yml  déclaration des sources
│   ├── stg/                 modèles de staging et leurs tests
│   ├── dtm/                 datamart (dimensions) et leurs tests
│   ├── dashboard.yml        exposure : le tableau de bord qui consomme les données
│   └── overview.md          page d'accueil de la documentation dbt
└── tests/                 tests de données personnalisés
```

## Qualité des données

- Tests génériques `unique` et `not_null` sur les clés des dimensions ;
- test personnalisé qui détecte les produits en doublon ;
- documentation des modèles et colonnes publiée avec `dbt docs`.

## Lancer le projet

### Prérequis
- [git](https://git-scm.com/)
- [Python](https://www.python.org/downloads/) ou [uv](https://docs.astral.sh/uv/)

### Installation
```bash
git clone https://github.com/Deem50/dbt_hypermarche.git
cd dbt_hypermarche
pip install dbt-core dbt-duckdb dbt-snowflake
```

### Exécution en local (DuckDB)
```bash
cd dbt
dbt build --target dev_duckdb
```

### Exécution dans le cloud (Snowflake)
```bash
cd dbt
dbt build --target dev_snowflake
```
Le mot de passe Snowflake est lu dans une variable d'environnement, il n'est jamais écrit dans le dépôt.

## Commandes utiles

| Commande | Rôle |
|----------|------|
| `dbt run` | Exécute les modèles |
| `dbt test` | Lance les tests |
| `dbt build` | Exécute les modèles et les tests |
| `dbt docs generate` | Génère la documentation |
| `dbt docs serve` | Ouvre la documentation dans le navigateur |

## Compétences mobilisées

dbt (modèles, sources, tests, macros, exposures, documentation) · SQL · DuckDB · Snowflake · modélisation en couches (staging / datamart)

## Auteur

**Boubacar Dembele**, étudiant en data chez Decode · [LinkedIn](https://www.linkedin.com/in/boubacar-sidiki-dembele-b55069251/)

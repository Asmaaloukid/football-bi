# Projet BI : histoire du football international

Projet du module BI, Master IA 2026.
Réalisé par LOUKID Asmaa, encadrée par Pr. J. Zahir.

## Problématique

Comment le football international a-t-il évolué au fil des décennies en matière d’activité, d’équilibre des rencontres et de performances des équipes ?

## Données

Jeu de données « International football results » de Mart Jürisoo, licence CC0.

- Kaggle : https://www.kaggle.com/datasets/martj42/international-football-results-from-1872-to-2017
- GitHub : https://github.com/martj42/international_results

Les 4 fichiers CSV sont dans le dossier `raw_data/`.

## Outils

dbt-core, DuckDB et Python.

## Organisation

- `models/staging` : nettoyage et typage
- `models/intermediate` : noms actuels des équipes
- `models/dimensions` : date, équipe, tournoi, lieu
- `models/facts` : matchs, buts, tirs au but
- `models/audit` : contrôles de qualité
- `tests` : test métier (pas plus de buts enregistrés que le score)

## Lancer le projet

```
python -m venv .venv
.venv\Scripts\activate
pip install dbt-core dbt-duckdb
dbt build --profiles-dir .
```

Pour voir la documentation :

```
dbt docs generate --profiles-dir .
dbt docs serve --profiles-dir .
```

## Utilisation de l’IA

J’ai utilisé une IA (Claude) pour m’aider à corriger, compléter et documenter le projet dbt, et pour rédiger ce README.

select "ID commande" as id_commande, replace("Retourne", 'Oui', 1)::int as est_retourne
from {{ source("hypermarche", "retours") }}

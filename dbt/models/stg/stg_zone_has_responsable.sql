select "Zone geographique" as "zone", "Responsable regional" as responsable
from {{ source("hypermarche", "personnes") }}

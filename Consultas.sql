-- Estadística descriptiva 1 – Edad promedio de atletas por Juegos Olímpicos
SELECT Year, Season, AVG(Age) AS avg_age
FROM athlete_events
WHERE Age IS NOT NULL
GROUP BY Year, Season
ORDER BY Year;

-- Estadística descriptiva 2 – Distribución de atletas por sexo y región
SELECT nr.region, ae.Sex, COUNT(*) AS total_atletas
FROM athlete_events ae
JOIN noc_regions nr ON ae.NOC = nr.NOC
GROUP BY nr.region, ae.Sex
ORDER BY nr.region, ae.Sex;

-- Estadística descriptiva 3 – Altura y peso promedio por deporte
SELECT Sport,
       AVG(Height) AS avg_height,
       AVG(Weight) AS avg_weight
FROM athlete_events
WHERE Height IS NOT NULL AND Weight IS NOT NULL
GROUP BY Sport
ORDER BY Sport;

-- Estadística descriptiva 4 – Conteo de medallas por región
SELECT nr.region, COUNT(ae.Medal) AS total_medallas
FROM athlete_events ae
JOIN noc_regions nr ON ae.NOC = nr.NOC
WHERE ae.Medal IS NOT NULL
GROUP BY nr.region
ORDER BY total_medallas DESC;

-- Estadística descriptiva 5 – Variabilidad de edad por deporte
SELECT Sport,
       AVG(Age) AS avg_age,
       STDDEV(Age) AS stddev_age
FROM athlete_events
WHERE Age IS NOT NULL
GROUP BY Sport
ORDER BY avg_age;

-- Estadística descriptiva 6 – Participación de atletas por año y región
SELECT Year, nr.region, COUNT(*) AS total_atletas
FROM athlete_events ae
JOIN noc_regions nr ON ae.NOC = nr.NOC
GROUP BY Year, nr.region
ORDER BY Year, total_atletas DESC;

# Proyecto Capstone – Curso 3 Certificado SQL para Ciencia de Datos (UC Davis)

Este repositorio contiene el proyecto **Capstone** desarrollado en **SQLite** como parte del Curso 3 del Certificado de UC Davis en SQL para Ciencia de Datos.  
El trabajo incluye análisis exploratorio, estadísticas descriptivas, correlaciones y narración de hallazgos sobre la participación y rendimiento de atletas olímpicos, utilizando consultas SQL y métricas diseñadas específicamente para evaluar inclusión y eficiencia competitiva.


---

## 📂 Contenido
- `Datos/` → Archivos CSV con los datasets olímpicos (`athlete_events.csv`, `noc_regions.csv`).
- `Hitos/` → PDFs con las entregas del proyecto (Hito1–Hito4).
    - `Hito1.pdf` → Propuesta inicial del proyecto *SportsStats*: cliente, dataset olímpico, hipótesis y modelo de datos.
    - `Hito2.pdf` → Estadísticas descriptivas: edad promedio, distribución por sexo y región, altura/peso por deporte, medallas por región, variabilidad de edad y participación histórica.
    - `Hito3.pdf` → Correlaciones y métricas nuevas: edad vs deporte, altura vs peso, participación femenina vs medallas, Índice de Inclusión Olímpica (IIO) y Ratio de Eficiencia Competitiva (REC).
    - `Hito4.pdf` → Narración de hallazgos: síntesis de resultados, visualizaciones sugeridas, hipótesis revisadas, recomendaciones y próximos pasos.
- `Consultas.sql` → Archivo con las consultas SQL del Hito 2 listas para ejecutar.
- `README.md` → Documentación completa con narrativa, hallazgos y recomendaciones.

---

### Hito 1 – Propuesta de Proyecto: SportsStats

**Descripción:**  
SportsStats es una empresa dedicada al análisis de datos deportivos, con foco en los Juegos Olímpicos. El objetivo del proyecto es explorar patrones de participación y rendimiento de atletas a lo largo del tiempo, vinculando características físicas, regiones y resultados competitivos. Los hallazgos buscan aportar valor a periodistas, entrenadores y responsables de políticas deportivas.

**Preguntas iniciales:**
- ¿Qué países o regiones han mostrado mayor crecimiento en la participación de atletas en los últimos años?
- ¿Existen diferencias significativas en las características físicas (altura, peso, edad) de los atletas según el deporte practicado?
- ¿Qué regiones destacan en la obtención de medallas en deportes específicos y cómo ha cambiado esa tendencia a lo largo del tiempo?

**Hipótesis:**
- Los países con mayor inversión en deporte presentan un crecimiento sostenido en la participación olímpica.  
- Los deportes de resistencia tienden a mostrar atletas con menor peso promedio, mientras que los deportes de fuerza presentan mayor peso y altura.  
- Las regiones con tradición deportiva concentran la mayoría de las medallas en disciplinas históricas, mientras que países emergentes destacan en deportes nuevos o específicos.  

**Enfoque:**  
El análisis se centró en las tablas `athlete_events` y `noc_regions`. Se examinaron columnas como Age, Height, Weight, Sex, Sport, Event, Medal, Year y NOC para identificar patrones básicos. Se exploró la relación entre NOC y región para contextualizar los resultados por país.  
Métricas clave:
- Conteo de atletas por país y año.  
- Distribución de medallas por región y deporte.  
- Estadísticas descriptivas de altura, peso y edad según deporte.  

**Preparación de datos:**
- Cliente seleccionado: SportsStats.  
- Importación de tablas `noc_regions` y `athlete_events` desde dataset olímpico.  
- Limpieza: normalización de valores faltantes, eliminación de duplicados, tipificación de columnas.  
- Exploración inicial: conteo de registros, distribución de atletas por sexo y año.  
- Ejemplo: Christine Jacoba Aaftink aparece en múltiples Juegos, mostrando la necesidad de manejar duplicados y series temporales.  

**Modelo de datos (ERD):**
- Relación 1:N entre `noc_regions` y `athlete_events` a través de la clave NOC.  
- Permite vincular cada atleta con su región/país y analizar resultados agregados.

### Hito 2 – Estadísticas descriptivas

**Descripción:**  
En este hito se realizaron análisis descriptivos sobre la base de datos olímpica, utilizando consultas SQL para explorar edad, sexo, características físicas y distribución de medallas y participación por región.

**Principales análisis y hallazgos:**

1. **Edad promedio de atletas por Juegos Olímpicos**  
   - En 1896 la edad promedio fue apenas 13,4 años, reflejando participación adolescente.  
   - Desde 1912 se estabilizó entre 23–26 años, mostrando un perfil más maduro y profesional.  
   - En 2016 la edad promedio alcanzó 26,2 años.  
   *Interpretación:* Existe un rango óptimo de edad para el rendimiento deportivo de élite.

2. **Distribución de atletas por sexo y región**  
   - Países pequeños como Sudán, Brunei o Nauru apenas registran entre 1 y 5 atletas.  
   - Potencias como USA (18.000+ atletas), Alemania y Francia concentran miles de participantes.  
   - La participación femenina es mínima en países con restricciones culturales, pero significativa en potencias deportivas.  
   *Interpretación:* Se confirma el crecimiento de la participación femenina en países con tradición deportiva, aunque persisten brechas en regiones con limitaciones sociales.

3. **Altura y peso promedio por deporte**  
   - Deportes de fuerza: Volleyball (180 cm / 76 kg), Rugby Sevens (174 cm / 79 kg).  
   - Deportes de agilidad: Gimnasia (113 cm / 39 kg), Patinaje artístico (122 cm / 39 kg).  
   - Deportes intermedios: Natación (147 cm / 57 kg), Atletismo (150 cm / 58 kg).  
   *Interpretación:* Las características físicas se ajustan a las demandas de cada disciplina.

4. **Conteo de medallas por región**  
   - USA lidera con 5.637 medallas, seguido por Rusia (3.947) y Alemania (3.756).  
   - Jamaica (157 medallas) destaca en atletismo, confirmando que la especialización puede compensar la falta de volumen general.  
   *Interpretación:* El éxito olímpico está concentrado en potencias con infraestructura, aunque países pequeños logran momentos históricos.

5. **Variabilidad de edad por deporte**  
   - Gimnasia y natación: atletas jóvenes y homogéneos (18–21 años).  
   - Tiro y equitación: atletas mayores (31–33 años) con alta dispersión.  
   - Competencias artísticas: edades extremas (39–40 años).  
   *Interpretación:* La edad depende de las exigencias físicas y técnicas de cada disciplina.

6. **Participación de atletas por año y región**  
   - USA, Alemania y Francia concentran la mayor participación histórica.  
   - Países emergentes como China y Brasil muestran crecimiento sostenido en las últimas décadas.  
   - Regiones pequeñas apenas logran representación simbólica (1–5 atletas).  
   *Interpretación:* La participación refleja infraestructura y contexto socioeconómico, con tendencia hacia mayor diversidad global.

**Conexión con hipótesis del Hito 1:**  
- Confirmada: los países con mayor inversión concentran más medallas y participación.  
- Confirmada: los deportes de fuerza presentan mayor altura/peso promedio.  
- Confirmada: los deportes técnicos permiten mayor longevidad deportiva.  
- Confirmada: países emergentes incrementan su presencia olímpica, aunque las potencias siguen dominando en volumen.

### Hito 3 – Más allá de las estadísticas descriptivas

**Correlaciones encontradas:**
- **Edad promedio vs. tipo de deporte:**  
  Los deportes de agilidad (gimnasia, clavados, patinaje) concentran atletas jóvenes, mientras que los deportes técnicos (tiro, equitación, polo) muestran edades mayores.  
  *Aprendizaje:* La edad está fuertemente correlacionada con las exigencias físicas y técnicas de cada disciplina.

- **Altura vs. peso promedio por deporte:**  
  Los deportes de fuerza (rugby, volleyball, weightlifting) muestran una relación lineal clara entre mayor altura y mayor peso.  
  *Aprendizaje:* La masa corporal es un factor determinante en disciplinas de potencia.

**Conexiones nuevas:**
- **Participación femenina vs. medallas obtenidas:**  
  Países con baja participación femenina (ej. Arabia Saudita, Afganistán) también tienen un medallero reducido. Esto sugiere que la inclusión de mujeres podría estar correlacionada con el éxito competitivo global.
- **Evolución temporal de participación vs. éxito en medallas:**  
  China y Brasil muestran un crecimiento sostenido en participación en las últimas décadas, acompañado de un aumento en medallas. Esto indica que la inversión en volumen de atletas se traduce en resultados competitivos.

**Nuevas métricas propuestas:**
- **Índice de Inclusión Olímpica (IIO):**  
  Mide el grado de participación femenina por país o región, comparado con el éxito en medallas.  
  Fórmula:  
  
[
  IIO = \frac{\text{Atletas femeninas}}{\text{Atletas totales}} \times 100
  \]



- **Ratio de Eficiencia Competitiva (REC):**  
  Evalúa cuántas medallas obtiene un país en relación con el número de atletas enviados, mostrando eficiencia competitiva más allá del volumen.  
  Fórmula:  
  

\[
  REC = \frac{\text{Medallas totales}}{\text{Atletas totales}}
  \]


  ### Hito 4 – Presentación de hallazgos (Narración de historias)

**Resumen del proyecto:**
- Cliente / Dataset: Base de datos de atletas olímpicos (`athlete_events` + `noc_regions`).
- Enfoque: análisis exploratorio de participación, características físicas y resultados competitivos.
- Hipótesis iniciales confirmadas:
  1. La participación femenina ha crecido en potencias deportivas, aunque sigue limitada en países con restricciones.
  2. Los deportes de fuerza presentan mayor altura/peso promedio.
  3. Los países con mayor inversión concentran más medallas.

**Resultados clave:**
- Crecimiento sostenido de participación femenina en países desarrollados.  
- Correlación positiva entre altura y peso en disciplinas de fuerza.  
- Países emergentes como China y Brasil muestran que aumentar volumen de atletas se traduce en más medallas.  
- La eficiencia competitiva (medallas/atletas) revela que países pequeños pueden destacar en disciplinas específicas (ej. Jamaica en atletismo).

**Métricas creadas:**
- **Índice de Inclusión Olímpica (IIO):** mide el porcentaje de atletas femeninas por país.  
- **Ratio de Eficiencia Competitiva (REC):** mide medallas por atleta enviado.  

**Visualizaciones sugeridas:**
- Gráfico de líneas: evolución de edad promedio por Juegos Olímpicos.  
- Gráfico de barras: medallas por región.  
- Gráfico comparativo: altura vs peso por deporte.  
- Tabla reducida: top 10 países por participación.  

**Recomendaciones:**
- Usar el IIO para monitorear avances en equidad de género.  
- Aplicar el REC para identificar disciplinas donde un país es más eficiente.  
- Fomentar inversión en deportes estratégicos con alta eficiencia.  
- Promover políticas de inclusión femenina como vía para mejorar resultados competitivos.  

**Próximos pasos:**
- Extender el análisis con regresiones lineales para predecir participación futura.  
- Incorporar visualizaciones dinámicas (Tableau/Jupyter).  
- Comparar métricas entre regiones para identificar oportunidades de crecimiento.





## ⚙️ Tecnologías utilizadas
- **SQLite 3** (motor principal)
- Herramientas de apoyo: DB Browser for SQLite.

---

# Práctica Calificada: Flujo Reproducible y Análisis Estadístico en R con Git y GitHub

**Asignatura:** Sistematización y Métodos Estadísticos  
**Docente:** Mag. Elmer Leonidas Landeo Alfaro  
**Autora:** Solange (`Solange-sketch929`)  
**Repositorio:** https://github.com

---

## 1. Verificación de Git y Flujo de Trabajo Colaborativo

Para garantizar la trazabilidad y reproducibilidad del proyecto, se configuró Git localmente (`git version 2.56.1.windows.2`) integrado con RStudio y conectado a GitHub bajo un flujo basado en ramas (*feature branches*) y *Pull Requests* hacia `main`:

* **Rama `analisis` (PR #1):** Incorporación del conjunto de datos (`datos/practica.csv`), configuración de exclusiones (`.gitignore`) y desarrollo del script reproducible (`analisis.R`).
* **Rama `documentacion` (PR #2):** Redacción del informe técnico, interpretación estadística, documentación de reproducibilidad y respuestas de reflexión metodológica en `README.md`.

---

## 2. Estructura del Proyecto

El repositorio mantiene una estructura limpia separando datos de entrada, código fuente, documentación y salidas generadas localmente:

```text
practica-calificada-r-/
├── .gitignore                  # Excluye archivos temporales de RStudio y la carpeta resultados/
├── practica-calificada-r-.Rproj # Archivo de proyecto de RStudio (define la raíz relativa)
├── README.md                   # Informe técnico, resultados e instrucciones de ejecución
├── analisis.R                  # Script principal de validación, análisis y exportación
├── datos/
│   └── practica.csv            # Conjunto de datos brutos (11 registros)
└── resultados/                 # Generada automáticamente al ejecutar analisis.R (no versionada)
    ├── resumen.csv             # Estadísticos descriptivos y conteo de registros
    ├── dispersion.png          # Gráfico de dispersión con recta de ajuste lineal
    ├── correlacion.txt         # Reporte de validación y prueba de correlación de Pearson
    └── sesion.txt              # Registro del entorno y versiones de paquetes (sessionInfo)
```

---

## 3. Validación de Datos y Manejo de Valores Faltantes

Al importar `datos/practica.csv`, el script `analisis.R` ejecuta controles automáticos de integridad antes de calcular cualquier estadístico:
1. Verifica la existencia de las columnas esperadas (`id`, `horas`, `puntaje`) y la unicidad del identificador (`id`).
2. Filtra registros con valores válidos dentro de rango (`horas >= 0` y `0 <= puntaje <= 20`) y pares completos sin valores faltantes (`NA`).

* **Registros recibidos:** 11 (`E01` a `E11`).
* **Registro excluido:** 1 (`E11`, debido a que presenta `puntaje = NA`).
* **Registros analizados:** 10 pares completos válidos (`E01` a `E10`).

---

## 4. Pasos para Reproducir el Análisis

Para replicar los resultados desde cero en cualquier equipo:

1. Clonar el repositorio desde RStudio (**File > New Project > Version Control > Git**) usando la URL:
   ```text
   https://github.com
   ```
2. Abrir el proyecto `practica-calificada-r-.Rproj` para asegurar que el directorio de trabajo apunte a la raíz del repositorio.
3. Ejecutar en la consola de R:
   ```r
   source("analisis.R")
   ```
4. Verificar la creación automática de la carpeta `resultados/` con los archivos `resumen.csv`, `dispersion.png`, `correlacion.txt` y `sesion.txt`.

---

## 5. Resultados Estadísticos e Interpretación

### 5.1. Estadísticos Descriptivos (n = 10)

| Variable | n analizado | Media | Desviación Estándar (DE) |
| :--- | :---: | :---: | :---: |
| **Horas semanales de práctica (`horas`)** | 10 | 5.50 | 3.03 |
| **Puntaje en evaluación (`puntaje`)** | 10 | 15.30 | 2.75 |

### 5.2. Prueba de Correlación de Pearson (Bilateral, α = 0.05)

* **Tamaño muestral efectivo (n):** 10 pares completos
* **Coeficiente de correlación (r):** 0.9469 (0.95)
* **Estadístico t (gl = 8):** 8.3305
* **Intervalo de confianza al 95 %:** [0.7852, 0.9877]
* **Valor p:** 3.24 × 10⁻⁵ (0.0000324)

### 5.3. Interpretación Sustantiva y Alcance

Se observa una asociación lineal **positiva y muy fuerte** ($r = 0.95$) entre las horas semanales de práctica con R y el puntaje obtenido en la evaluación: a mayor dedicación semanal de práctica, mayores puntajes tienden a registrarse. Dado que el valor $p = 3.24 \times 10^{-5}$ es menor que el nivel de significancia $\alpha = 0.05$ (y el IC 95 % no contiene al cero), se rechaza la hipótesis nula de ausencia de correlación y se concluye que la asociación lineal es estadísticamente significativa.

**Alcance y limitaciones:** Al tratarse de un conjunto de datos simulado de carácter observacional y tamaño muestral reducido ($n = 10$), este resultado demuestra **asociación estadística**, pero **no permite afirmar causalidad directa** ni generalizar los hallazgos fuera del contexto del ejercicio.

---

## 6. Respuestas Individuales de Reflexión Metodológica

* **1. Diferencia entre repositorio local y repositorio remoto:**  
  El repositorio local reside en mi computadora dentro de la carpeta del proyecto (`.git`), donde edito archivos, ejecuto scripts y registro historial mediante *commits* sin necesidad de conexión a internet. El repositorio remoto está alojado en los servidores de GitHub y funciona como respaldo centralizado y punto de sincronización (`push`/`pull`) para revisar cambios mediante *Pull Requests* y compartir el proyecto con el docente.

* **2. Utilidad de trabajar con ramas y Pull Requests antes de modificar `main`:**  
  Trabajar en ramas independientes (`analisis` y `documentacion`) aísla el desarrollo del código y del informe respecto a la rama principal (`main`), evitando romper una versión estable si ocurre algún error. El *Pull Request* actúa como un punto de control previo a la integración (*merge*), permitiendo inspeccionar línea por línea los cambios propuestos, documentar observaciones técnicas y mantener un historial ordenado y auditable.

* **3. Por qué es importante verificar datos faltantes y registrar `sessionInfo()`:**  
  Verificar datos faltantes o fuera de rango (como el caso `E11` con `NA`) evita errores silenciosos, sesgos en los cálculos o fallos en las pruebas estadísticas, dejando trazabilidad explícita de qué observaciones se excluyeron y por qué. Por su parte, `sessionInfo()` documenta la versión exacta de R, el sistema operativo y las librerías cargadas al momento de ejecutar el análisis, garantizando que cualquier investigador pueda reproducir los mismos resultados en el futuro.

---

## 7. Control de Versiones y Trazabilidad de Entrega

* **Pull Request #1 (Rama `analisis` → `main`):** https://github.com
* **Pull Request #2 (Rama `documentacion` → `main`):** https://github.com
* **Commit base verificado (`analisis` fusionado en `main`):** `54091d4`

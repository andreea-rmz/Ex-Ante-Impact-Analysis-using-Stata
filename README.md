# Ex-Ante-Impact-Analysis-using-Stata
Simulation of poverty-reduction interventions using CONEVAL’s 2020 poverty microdata. The project modifies selected social deprivation indicators, recalculates the Multidimensional Poverty Index, and compares pre- and post-intervention outcomes at the state level using MCS-ENIGH–based data.

*****************************************************************************************************************************************************++++*********************************************************************
Project Summary and Database Description
*****************************************************************************************************************************************************++++*********************************************************************

This project performs three intervention simulations on the social deprivation indicators used in Mexico’s multidimensional poverty measurement, following the official CONEVAL methodology. Each intervention modifies specific deprivation indicators (ic_sbv, ic_cv, etc.) and recalculates the Social Deprivation Index, as well as the classifications of poverty, extreme poverty, moderate poverty, vulnerability, and social deprivations.

The simulations were executed using Stata do-files, each corresponding to a different intervention scenario. The do-files:

1. Load the CONEVAL poverty microdata
2. Modify specific deprivation indicators according to the intervention
3. Recalculate the Social Deprivation Index (i_privacion2)
4. Recompute multidimensional poverty outcomes
5. Generate weighted summary statistics comparing pre-intervention vs. post-intervention results

All analyses rely on CONEVAL’s 2020 poverty microdata, derived from the MCS-ENIGH 2020 (Socioeconomic Conditions Module of the ENIGH) produced by INEGI. This dataset includes official variables for social deprivations (ic_*), income-based poverty (plp, plp_e), expansion factors (factor), and multidimensional poverty classifications.

*Level of Representativeness

The MCS-ENIGH is representative only at the national and state level.
Therefore, all estimates and intervention results are valid exclusively at the state level, not the municipal level.

*Use of the Expansion Factor

All analyses use the official expansion factor (factor) to ensure that each observation accurately represents the real population. This weighting produces statistically valid totals and percentages aligned with CONEVAL’s official poverty estimates.
However, using the expansion factor does not increase the level of representativeness: results remain valid only at the state level.

*Purpose of the Interventions

Intervention 1: Improvement of the deprivation related to basic services in housing (ic_sbv).
Intervention 2: Improvement of the deprivation related to housing quality and space (ic_cv).
Intervention 3: A targeted intervention applying both improvements exclusively to state 15.

Each intervention updates the relevant deprivation variables, recalculates the Social Deprivation Index, and reconstructs poverty and vulnerability classifications to compare the situation before and after the intervention.

*****************************************************************************************************************************************************++++*********************************************************************
Resumen del Proyecto y Base de Datos Utilizada
*****************************************************************************************************************************************************++++*********************************************************************

Este proyecto realiza tres simulaciones de intervención sobre los indicadores de carencia social utilizados en la medición de la pobreza multidimensional en México, siguiendo la metodología oficial del CONEVAL. Cada intervención modifica carencias específicas (ic_sbv, ic_cv, etc.) y recalcula el Índice de Privación Social, así como las clasificaciones de pobreza, pobreza extrema, pobreza moderada, vulnerabilidad y carencias sociales.

Las simulaciones se ejecutaron mediante do-files de Stata, donde cada archivo corresponde a un escenario de intervención diferente. Los do-files:

1. Cargan la base de microdatos de pobreza del CONEVAL
2. Modifican los indicadores de carencia según la intervención
3. Calculan nuevamente el Índice de Privación Social (i_privacion2)
4. Recalculan los indicadores de pobreza multidimensional
5. Generan estadísticas ponderadas comparando los resultados antes vs. después de la intervención

Todos los análisis utilizan la base de microdatos de pobreza 2020 del CONEVAL, derivada del MCS-ENIGH 2020 (Módulo de Condiciones Socioeconómicas de la ENIGH) elaborado por el INEGI. Esta base contiene las variables oficiales de carencias (ic_*), pobreza por ingresos (plp, plp_e), factores de expansión (factor) y clasificaciones de pobreza multidimensional.

* Nivel de representatividad

La MCS-ENIGH es representativa únicamente a nivel nacional y estatal.
Por ello, todas las estimaciones y resultados de las intervenciones son válidos únicamente a nivel estatal, no municipal.

* Uso del factor de expansión

Todos los análisis utilizan el factor de expansión oficial (factor), el cual asegura que cada observación represente correctamente a la población real. Esto permite obtener totales y porcentajes válidos y consistentes con las estimaciones oficiales del CONEVAL.
Sin embargo, el uso del factor no modifica el nivel de representatividad: los resultados siguen siendo estatales.

* Objetivo de las intervenciones

Intervención 1: Mejora de la carencia relacionada con los servicios básicos en la vivienda (ic_sbv).
Intervención 2: Mejora de la calidad y espacios de la vivienda (ic_cv).
Intervención 3: Intervención focalizada que aplica ambas mejoras exclusivamente en la entidad 15.

En cada intervención se actualizan las carencias modificadas, se recalcula el Índice de Privación Social y se reconstruyen las clasificaciones de pobreza y vulnerabilidad para comparar la situación antes y después de la intervención.

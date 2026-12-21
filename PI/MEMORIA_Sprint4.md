# Memoria del Proyecto Intermodular: PayClear

- Asignatura: Proyecto Intermodular
- Curso: 2º Desarrollo de Aplicaciones Multiplataforma (DAM)

## Coevaluación Sprint 4

| Integrante | Nota (%) |
| ----- | ----- |
| Guillermo Eugui | 90% |
| Jesús Cabeza | 80% |
| JoseLuís Segura | 70% |

---

# Índice

- [Coevaluación Sprint 4](#coevaluación-sprint-4)
- [4.1. Setup del repositorio, carpetas (`/docs/`, `/database/`), `.env.example` y plantilla base del SOW](#41-setup-del-repositorio-carpetas-docs-database-envexample-y-plantilla-base-del-sow)
  - [Matriz RACI](#matriz-raci)
  - [Adaptación a 3 integrantes](#adaptación-a-3-integrantes)
- [4.2. Perfiles de usuario, requisitos (RF/RNF para Flutter) y reglas de negocio](#42-perfiles-de-usuario-requisitos-rfrnf-para-flutter-y-reglas-de-negocio)
  - [1. Análisis de requisitos](#1-análisis-de-requisitos)
    - [4.2.1. Identificación de usuarios y perfiles](#421-identificación-de-usuarios-y-perfiles)
    - [4.2.2. Requisitos funcionales](#422-requisitos-funcionales)
    - [4.2.3. Requisitos no funcionales](#423-requisitos-no-funcionales)
    - [4.2.4. Reglas de negocio](#424-reglas-de-negocio)
- [4.3. Priorización MoSCoW y Diagrama de Casos de Uso UML](#43-priorización-moscow-y-diagrama-de-casos-de-uso-uml)
  - [4.3.1. Tabla MoSCoW (Alcance del MVP)](#431-tabla-moscow-alcance-del-mvp)
  - [4.3.2. Diagrama de Casos de Uso UML](#432-diagrama-de-casos-de-uso-uml)
- [4.4. Historias de usuario (INVEST + Gherkin)](#44-historias-de-usuario-invest--gherkin)
  - [4.4.1. HU-01: Bloqueo de acceso con PIN o contraseña](#441-hu-01-bloqueo-de-acceso-con-pin-o-contraseña)
  - [4.4.2. HU-02: Crear y cerrar grupos independientes](#442-hu-02-crear-y-cerrar-grupos-independientes)
  - [4.4.3. HU-03: Gestionar participantes por alias](#443-hu-03-gestionar-participantes-por-alias)
  - [4.4.4. HU-04: Registrar gastos a partes iguales](#444-hu-04-registrar-gastos-a-partes-iguales)
  - [4.4.5. HU-05: Repartir un gasto con importes personalizados](#445-hu-05-repartir-un-gasto-con-importes-personalizados)
  - [4.4.6. HU-06: Consultar balances y filtrar el historial](#446-hu-06-consultar-balances-y-filtrar-el-historial)
  - [4.4.7. HU-07: Editar y eliminar gastos existentes](#447-hu-07-editar-y-eliminar-gastos-existentes)
  - [4.4.8. HU-08: Consultar el plan simplificado de pagos](#448-hu-08-consultar-el-plan-simplificado-de-pagos)
  - [4.4.9. HU-09: Marcar deudas como saldadas o deshacer el pago](#449-hu-09-marcar-deudas-como-saldadas-o-deshacer-el-pago)
  - [4.4.10. HU-10: Exportar e importar copias de seguridad (JSON)](#4410-hu-10-exportar-e-importar-copias-de-seguridad-json)
- [4.5. Visión general de la arquitectura (C4), patrón y módulos en Flutter](#45-visión-general-de-la-arquitectura-c4-patrón-y-módulos-en-flutter)
  - [2. Diseño de la solución](#2-diseño-de-la-solución)
    - [4.5.1. Visión general de la arquitectura](#451-visión-general-de-la-arquitectura)
      - [Diagramas C4](#diagramas-c4)
    - [4.5.2. Arquitectura software](#452-arquitectura-software)
      - [Patrón arquitectónico utilizado](#patrón-arquitectónico-utilizado)
      - [Componentes y módulos](#componentes-y-módulos)
- [4.6. Comunicación entre componentes y diagramas de secuencia UML](#46-comunicación-entre-componentes-y-diagramas-de-secuencia-uml)
- [4.7. Diseño de Base de Datos: Modelo Conceptual (E/R) y Modelo Relacional (MR)](#47-diseño-de-base-de-datos-modelo-conceptual-er-y-modelo-relacional-mr)
  - [4.7.1. Decisiones Técnicas y Arquitectura](#471-decisiones-técnicas-y-arquitectura)
  - [4.7.2. Modelo Conceptual (E/R), Lógico (3FN) y Normalización](#472-modelo-conceptual-er-lógico-3fn-y-normalización)
  - [4.7.3. Entregables Subidos](#473-entregables-subidos)
- [4.8. Modelo Físico de Base de Datos: script ejecutable `/database/schema.sql`](#48-modelo-físico-de-base-de-datos-script-ejecutable-databaseschemasql)
  - [4.8.1. SGBD Seleccionado y Versión](#481-sgbd-seleccionado-y-versión)
  - [4.8.2. Codificación de Caracteres](#482-codificación-de-caracteres)
  - [4.8.3. Justificación Técnica de las Decisiones de Diseño](#483-justificación-técnica-de-las-decisiones-de-diseño)
- [4.9. Diccionario de Datos SQL alineado al 100% con `schema.sql`](#49-diccionario-de-datos-sql-alineado-al-100-con-schemasql)
  - [4.9.1. Tabla `participantes`](#491-tabla-participantes)
  - [4.9.2. Tabla `grupos`](#492-tabla-grupos)
  - [4.9.3. Tabla `grupo_miembros`](#493-tabla-grupo_miembros)
  - [4.9.4. Tabla `gastos`](#494-tabla-gastos)
  - [4.9.5. Tabla `cuotas_gasto`](#495-tabla-cuotas_gasto)
  - [4.9.6. Tabla `liquidaciones`](#496-tabla-liquidaciones)
  - [4.9.7. Índices](#497-índices)
  - [4.9.8. Comprobación contra `schema.sql`](#498-comprobación-contra-schemasql)
  - [4.9.9. Glosario](#499-glosario)
- [4.10. Diseño de seguridad técnica: Autenticación, RBAC y gestión de errores](#410-diseño-de-seguridad-técnica-autenticación-rbac-y-gestión-de-errores)
- [4.11. Protección de datos (RGPD/Backups) e Integraciones externas](#411-protección-de-datos-rgpdbackups-e-integraciones-externas)
  - [4.11.1. Protección de datos](#4111-protección-de-datos)
    - [Minimización de datos (RGPD / LOPDGDD)](#minimización-de-datos-rgpd--lopdgdd)
    - [Retención y borrado](#retención-y-borrado)
    - [Gestión de secretos del proyecto](#gestión-de-secretos-del-proyecto)
    - [Copias de seguridad y recuperación](#copias-de-seguridad-y-recuperación)
  - [4.11.2. Diseño de integraciones y APIs externas](#4112-diseño-de-integraciones-y-apis-externas)
- [4.12. Matriz de Trazabilidad de Requisitos](#412-matriz-de-trazabilidad-de-requisitos)
  - [4.12.1. Requisitos funcionales](#4121-requisitos-funcionales)
  - [4.12.2. Requisitos no funcionales](#4122-requisitos-no-funcionales)
  - [4.12.3. Casos de prueba previstos](#4123-casos-de-prueba-previstos)
  - [4.12.4. Comprobación de huérfanos](#4124-comprobación-de-huérfanos)
- [Fuentes utilizadas](#fuentes-utilizadas)
  
---

# 4.1. Setup del repositorio, carpetas (`/docs/`, `/database/`), `.env.example` y plantilla base del SOW

## Matriz RACI

| Tarea | Guillermo (PO) | Guillermo (SM) | Jesús (Backend) | José Luis (QA) |
| ----- | ----- | ----- | ----- | ----- |
| Requisitos, reglas y prioridades | A | C | C | I |
| Historias de usuario y casos de uso | R | C | I | C |
| Arquitectura | C | R | R | C |
| Base de datos | I | C | R | C |
| Seguridad e integraciones | I | C | R | A |
| Trazabilidad, revisión y cierre | C | R | I | R |

R: lo hace · A: da el visto bueno · C: se le pregunta · I: se le informa.

## Adaptación a 3 integrantes

El SOW tiene cuatro roles y somos tres, así que Guillermo hace de Product Owner y de Scrum Master. Hemos dejado las cuatro columnas para que se vea qué le toca a cada rol.

# 4.2. Perfiles de usuario, requisitos (RF/RNF para Flutter) y reglas de negocio

# 1. ANÁLISIS DE REQUISITOS

En esta fase pasamos PayClear a una app multiplataforma en **Flutter (Android y Windows)** con base de datos local **SQLite 3**. Mantenemos la idea base de los sprints anteriores: que funcione 100 % sin internet, sin registro ni correo electrónico obligatorio y sin límites diarios de gastos.

## 4.2.1. Identificación de usuarios y perfiles

Como PayClear trabaja en modo local y no conecta con servidores ni APIs externas, no incluimos actores de sistema (`SYS-01`). Los tres perfiles humanos siguientes representan **niveles funcionales de uso en local** sobre el mismo dispositivo (no cuentas remotas ni un sistema RBAC con inicio de sesión independiente, ya que el acceso se protege con un único PIN local):

| ID Perfil | Nombre del Perfil / Actor | Tipo | Descripción y Objetivos Principales | Nivel de Privilegios / Alcance |
| ----- | ----- | ----- | ----- | ----- |
| **USR-01** | Invitado / Usuario local | Humano | Desbloquea la bóveda local para consultar saldos, filtrar el historial de gastos y ver qué pagos toca hacer. | Solo lectura de grupos, historial y plan de liquidación; acceso y bloqueo de bóveda. |
| **USR-02** | Miembro de grupo (Tesorero) | Humano | Crea grupos de piso o viaje, añade gente por alias, apunta gastos en segundos, reparte tickets y marca deudas como pagadas. | Lectura y escritura sobre grupos, participantes, gastos y liquidaciones. |
| **USR-03** | Administrador / Gestor marca blanca | Humano | Lleva varios grupos a la vez, archiva los que ya están a cero, revisa históricos y mueve copias de seguridad entre equipos. | Control total en local: CRUD completo, cierre de grupos, backups JSON y ajuste de clave. |

## 4.2.2. Requisitos funcionales

| ID | Módulo / Área | Descripción del Requisito Funcional | Perfil(es) | Criterio de Verificación |
| ----- | ----- | ----- | ----- | ----- |
| **RF-01** | Acceso | Configurar, cambiar y comprobar un PIN o contraseña local para abrir o bloquear la bóveda sin exigir email. | USR-01, USR-02, USR-03 | La clave se guarda hasheada en local (`flutter_secure_storage`) y al bloquear no quedan datos accesibles. |
| **RF-02** | Grupos | Crear, listar, abrir, renombrar y cerrar grupos de gastos sin tope de cantidad. | USR-02, USR-03 | El grupo se guarda en SQLite 3 y aparece en el listado en menos de 1 segundo. |
| **RF-03** | Participantes | Añadir, editar y dar de baja lógica a personas dentro de un grupo usando solo un alias. | USR-02, USR-03 | El participante arranca en 0,00 € y se bloquean alias repetidos en el mismo grupo. |
| **RF-04** | Gastos | Registrar gastos sin límite diario indicando concepto, importe en euros, pagador, fecha, categoría y reparto a partes iguales. | USR-02, USR-03 | Se guardan el gasto y sus cuotas en SQLite 3 y se actualizan los saldos al momento. |
| **RF-05** | Reparto | Dividir un gasto con importes manuales por persona usando una calculadora rápida dentro del formulario. | USR-02, USR-03 | El botón de guardar sigue bloqueado hasta que la suma de cuotas cuadra con el ticket. |
| **RF-06** | Balances | Mostrar cada saldo con color, signo y texto (*Acreedor*, *Deudor* o *Saldado*) y filtrar el historial por persona, categoría o estado. | USR-01, USR-02, USR-03 | El listado filtra al instante y enseña un aviso con botón de reinicio si no hay resultados. |
| **RF-07** | Gastos | Editar cualquier campo de un gasto o borrarlo tras una ventana de confirmación. | USR-02, USR-03 | Los cambios recalculan los saldos y al cancelar el borrado no se toca nada en BD. |
| **RF-08** | Liquidación | Calcular el plan mínimo de pagos entre compañeros mediante un algoritmo voraz. | USR-01, USR-02, USR-03 | Muestra transferencias claras ("X paga Y € a Z") sin superar `n - 1` movimientos. |
| **RF-09** | Liquidación | Marcar una deuda o gasto como *Saldado* y permitir volver a *Pendiente* si hubo un error. | USR-02, USR-03 | El pago queda guardado en BD y el saldo neto de los implicados se actualiza al instante. |
| **RF-10** | Backups | Exportar grupos completos a un archivo `.json` UTF-8 e importarlos en el mismo u otro dispositivo. | USR-02, USR-03 | Al importar un JSON válido se restauran exactamente los mismos saldos; si viene corrupto, se rechaza. |

## 4.2.3. Requisitos no funcionales

| ID | Categoría | Descripción del Requisito No Funcional | Métrica / Umbral Objetivo | Método de Comprobación |
| ----- | ----- | ----- | ----- | ----- |
| **RNF-01** | Rendimiento | La app en Flutter debe arrancar rápido, moverse fluida al hacer scroll y calcular saldos sin trabar la pantalla. | Arranque <= 2 s; 60 fps constantes (<= 16,6 ms/frame); consultas SQLite < 200 ms. | Flutter DevTools (modo Profile) y tiempos de consulta con 1.000 gastos. |
| **RNF-02** | Seguridad | Funcionamiento 100 % offline, claves hasheadas con salt en almacén seguro y consultas SQL parametrizadas. | Hash Argon2id o PBKDF2 con salt; 0 secretos en el `.db` ni en backups JSON. | Revisión de código, inspección del fichero SQLite y del JSON exportado. |
| **RNF-03** | Usabilidad y Accesibilidad | Interfaz clara y usable para todo el mundo, sin depender solo del color y compatible con lectores de pantalla. | WCAG 2.1 AA; contraste >= 4.5:1; botones >= 48x48 dp; texto escalable al 200 %. | Pruebas con TalkBack (Android), NVDA y teclado (Windows) y medidor de contraste. |
| **RNF-04** | Compatibilidad | Una sola base de código Flutter adaptada a pantalla de móvil y de ordenador, sin rutas locales fijas. | Android 10 (API 29) o superior y Windows 10/11 (64 bits). | Compilación y prueba manual en móvil/emulador Android y dos PCs Windows. |
| **RNF-05** | Mantenibilidad | Código ordenado en capas, modelo de gasto unificado (sin duplicados del Sprint 3) y cambios siempre revisados. | 100 % de cambios por Pull Request a `develop`; 0 errores en `flutter analyze`. | Historial de PRs en GitHub, `flutter analyze` y tests unitarios (`flutter test`). |

## 4.2.4. Reglas de negocio

| ID | Nombre de la Regla | Descripción Exacta de la Restricción / Política | Requisitos Asociados |
| ----- | ----- | ----- | ----- |
| **RN-01** | Clave de bóveda local | El PIN o contraseña debe tener al menos 4 caracteres y nunca se guarda ni exporta en texto plano. | RF-01 |
| **RN-02** | Grupos únicos y cierre bloqueado | No puede haber dos grupos activos con el mismo nombre y no se puede cerrar un grupo (`activo = 0`) si alguien sigue debiendo o cobrando al menos 0,01 €. | RF-02 |
| **RN-03** | Alias únicos y borrado lógico | No se repiten alias activos dentro de un grupo. Si una persona ya tiene gastos o pagos, no se borra de la tabla: se desactiva (`activo = 0`) para conservar el historial. | RF-03 |
| **RN-04** | Cálculo exacto en céntimos | Todo va en euros y se guarda en céntimos enteros (`INTEGER`) para evitar fallos de decimales. El importe debe ser > 0, el concepto no puede ir vacío y la categoría sale de una lista cerrada (`ALIMENTACION`, `TRANSPORTE`, `ALOJAMIENTO`, `OCIO`, `SUMINISTROS`, `GENERAL`). | RF-04, RF-05, RF-06 |
| **RN-05** | Cuadre del ticket y céntimo sobrante | La suma de las cuotas siempre tiene que ser igual al total del gasto. Si un reparto igual no da exacto (ej. 10 € entre 3), los céntimos sobrantes se reparten de uno en uno siguiendo un orden fijo (empezando por el pagador si entra en el reparto). | RF-04, RF-05, RF-07, RF-10 |
| **RN-06** | Cambios en bloque y confirmación | Crear, editar o borrar un gasto con sus cuotas, así como registrar o deshacer una liquidación, va en una misma transacción SQLite: si algo falla, se deshace todo. Antes de borrar siempre sale un aviso con *Cancelar* marcado por defecto. | RF-04, RF-07, RF-09 |
| **RN-07** | Balance a cero y límite de pagos | La suma de todos los saldos del grupo siempre da 0,00 €. El algoritmo voraz nunca devuelve más de `n - 1` transferencias ni pagos de 0 €. | RF-08, RF-09 |
| **RN-08** | Validación previa del JSON | Los backups nunca llevan la clave de la bóveda. Antes de importar un `.json`, se comprueba que tenga el formato correcto y que los gastos cuadren; si hay un error, se cancela sin tocar la BD. | RF-10 |

# 4.3. Priorización MoSCoW y Diagrama de Casos de Uso UML

Con los requisitos ya cerrados, se concreta qué entra en el MVP de PayClear, qué queda fuera para evitar el *scope creep* y cómo interactúa cada actor en el diagrama de casos de uso UML.

## 4.3.1. Tabla MoSCoW (Alcance del MVP)

Siguiendo la matriz de priorización MoSCoW (Thiga) [16], los requisitos se reparten en cuatro categorías:

- **Must Have (Obligatorio):** imprescindibles para el MVP; sin ellos la aplicación no cumple su función básica.
- **Should Have (Debería tener):** importantes y muy útiles, aunque el sistema puede funcionar sin ellas.
- **Could Have (Podría tener):** mejoras secundarias que solo se abordan si sobran tiempo y recursos.
- **Won't Have (No tendrá):** requisitos que se dejan fuera a propósito para acotar el alcance.

| ID | Requisito / Historia de Usuario | Categoría MoSCoW | Valor (1–5) | Esfuerzo (1–5) | Sprint objetivo | Justificación realista |
| :--- | :--- | :--- | :---: | :---: | :---: | :--- |
| **RF-01** | Acceso local con PIN/contraseña en bóveda segura (`flutter_secure_storage`) | **Must Have** | 5 | 2 | Sprint 4 | Protege las cuentas del dispositivo sin exigir correo ni cuentas remotas. |
| **RF-02** | Creación, edición, listado y cierre de grupos en SQLite 3 | **Must Have** | 5 | 2 | Sprint 1–4 | Sin grupos no se pueden organizar ni separar los gastos de cada viaje o piso. |
| **RF-03** | Gestión de participantes por alias único con borrado lógico (`activo = 0`) | **Must Have** | 5 | 2 | Sprint 1–4 | Imprescindible para repartir gastos conservando el histórico si alguien se da de baja. |
| **RF-04** | Registro de gastos a partes iguales en céntimos enteros (`INTEGER`) | **Must Have** | 5 | 3 | Sprint 1–4 | Es el núcleo de la app; evita errores de redondeo de coma flotante. |
| **RF-05** | Reparto manual de gastos con importes personalizados por persona | **Should Have** | 4 | 2 | Sprint 4 | Alto valor para tickets desiguales, aunque el reparto igual ya cubre el uso básico. |
| **RF-06** | Consulta de balances con color/etiqueta y filtros por persona, categoría o estado | **Must Have** | 5 | 2 | Sprint 2–4 | Permite saber al instante quién es acreedor o deudor y revisar el historial. |
| **RF-07** | Edición y borrado de gastos con confirmación y recálculo transaccional | **Must Have** | 5 | 2 | Sprint 2–4 | Necesario para corregir errores sin descuadrar los saldos en SQLite. |
| **RF-08** | Plan simplificado de pagos mediante algoritmo voraz (máx. `n - 1` transferencias) | **Should Have** | 4 | 3 | Sprint 3–4 | Ahorra pagos cruzados innecesarios y aporta el valor diferencial de PayClear. |
| **RF-09** | Marcar deudas o gastos como *Saldado* y poder revertir a *Pendiente* | **Must Have** | 4 | 2 | Sprint 2–4 | Fundamental para llevar el control real de qué deudas ya se han pagado. |
| **RF-10** | Exportación e importación de backups `.json` UTF-8 validados (sin PIN) | **Should Have** | 4 | 2 | Sprint 4 | Permite mover datos entre Android y Windows y recuperar información en local. |
| **RF-11** | Pasarelas de pago bancarias / integración con Bizum | **Won't Have** | 1 | 5 | Fuera de alcance | Se descarta por coste, plazo y complejidad legal y bancaria, para acotar el MVP. |
| **RF-12** | Soporte multimoneda con APIs externas de cambio en tiempo real | **Won't Have** | 1 | 4 | Fuera de alcance | PayClear es 100 % offline; depender de APIs externas va contra ese enfoque. |

### Resumen de distribución

- **Must Have:** 7 RF (`RF-01`, `RF-02`, `RF-03`, `RF-04`, `RF-06`, `RF-07`, `RF-09`) — 58 %
- **Should Have:** 3 RF (`RF-05`, `RF-08`, `RF-10`) — 25 %
- **Could Have:** 0 RF — 0 %
- **Won't Have:** 2 RF (`RF-11`, `RF-12`) — 17 %

## 4.3.2. Diagrama de Casos de Uso UML

A partir de las directrices de Microsoft Support para diagramas UML [17], el siguiente diagrama recoge el comportamiento esperado de PayClear y separa lo que pertenece al sistema de lo que queda fuera.

![Diagrama casos_uso_payclear](img/casos_uso_payclear.png)

- **Límite del sistema (Subsistema):** `PayClear (Sistema de Gestión de Gastos)`.
- **Actores:**
  - `USR-01` (Usuario / Miembro): gestiona grupos y participantes, registra gastos, consulta balances, genera informes filtrados y exporta a PDF.
  - `USR-02` (QA / Admin Local): carga respaldos JSON externos (`JsonDataSource`) y valida la exportación a PDF.
- **Relaciones `<<include>>` (comportamiento obligatorio):**
  - `Generar informe filtrado` `<<include>>` `Normalizar parámetros ($P{...})`
  - `Generar informe filtrado` `<<include>>` `Agrupar categorías (ResumenCategoriaDTO)`
- **Relaciones `<<extend>>` (comportamiento opcional o condicional):**
  - `Mostrar banda No Data (0 resultados)` `<<extend>>` `Generar informe filtrado`
  - `Cargar respaldo JSON (JsonDataSource)` `<<extend>>` `Generar informe filtrado`

# 4.4. Historias de usuario (INVEST + Gherkin)

Las siguientes diez historias traducen los Requisitos Funcionales (`RF-01` a `RF-10`) desde el punto de vista de quien usa **PayClear**, sin detalles internos de implementación. Los perfiles indicados (`USR-01` a `USR-03`) corresponden a los niveles funcionales de uso en local definidos en el apartado `4.2.1`, sin cuentas remotas ni inicio de sesión independiente. Todas las historias cumplen los criterios **INVEST** (independientes, negociables, valiosas, estimables, pequeñas y comprobables) e incluyen criterios de aceptación en formato Gherkin.

## 4.4.1. HU-01: Bloqueo de acceso con PIN o contraseña

Como usuario local (`USR-01` a `USR-03`), quiero proteger la aplicación con un PIN o clave en mi dispositivo para que nadie consulte las cuentas de mis grupos sin permiso.

- **Escenario 1 (Camino feliz):** Dado que tengo una clave configurada y la aplicación pide acceso, cuando escribo mi PIN correcto y pulso entrar, entonces se desbloquea y muestra mis grupos.
- **Escenario 2 (Error / Borde):** Dado que estoy en la pantalla de acceso, cuando introduzco una contraseña incorrecta o intento crear una de menos de 4 caracteres, entonces la aplicación mantiene el bloqueo y me avisa del fallo.
- **Requisitos:** `RF-01`, `RN-01`, `RNF-02`.

## 4.4.2. HU-02: Crear y cerrar grupos independientes

Como miembro (`USR-02`) o administrador (`USR-03`), quiero crear un grupo separado para cada piso, cena o viaje para no mezclar gastos ni saldos.

- **Escenario 1 (Camino feliz):** Dado que estoy en la pantalla principal, cuando creo el grupo "Piso Nervión", entonces aparece en mi listado como activo.
- **Escenario 2 (Error / Borde):** Dado que dejo el nombre vacío al crear un grupo, o intento cerrar uno donde todavía quedan deudas sin saldar, cuando confirmo, entonces la aplicación frena la acción y me explica el motivo.
- **Requisitos:** `RF-02`, `RN-02`, `RNF-01`.

## 4.4.3. HU-03: Gestionar participantes por alias

Como miembro (`USR-02`), quiero apuntar a mis compañeros solo con un apodo para empezar a dividir gastos rápido y sin registros previos.

- **Escenario 1 (Camino feliz):** Dado que estoy dentro de un grupo activo, cuando añado el alias "Luis", entonces aparece en la lista de miembros con saldo inicial de 0,00 €.
- **Escenario 2 (Error / Borde):** Dado que intento guardar un alias vacío o repetido en el mismo grupo, o quiero dar de baja a alguien que ya tiene gastos anteriores, cuando confirmo, entonces la aplicación rechaza vacíos o duplicados y, en caso de baja, oculta al miembro para nuevos gastos sin borrar su historial.
- **Requisitos:** `RF-03`, `RN-03`, `RNF-01`.

## 4.4.4. HU-04: Registrar gastos a partes iguales

Como miembro (`USR-02`), quiero apuntar un gasto dividido a partes iguales para repartir compras cotidianas sin sacar la calculadora.

- **Escenario 1 (Camino feliz):** Dado que el grupo tiene 3 miembros activos, cuando registro "Compra súper" de 10,00 € en categoría *Alimentación* a partes iguales, entonces el total se reparte al céntimo (3,34 €, 3,33 € y 3,33 €) y los balances se actualizan al momento.
- **Escenario 2 (Error / Borde):** Dado que estoy rellenando un gasto, cuando pongo un importe de 0,00 € o negativo, o dejo el concepto vacío, entonces la aplicación señala el error y no guarda el movimiento.
- **Requisitos:** `RF-04`, `RN-04`, `RN-05`, `RN-06`, `RNF-01`.

## 4.4.5. HU-05: Repartir un gasto con importes personalizados

Como miembro (`USR-02`), quiero escribir cuánto corresponde a cada persona dentro de un mismo gasto para cuadrar cenas o tickets desiguales.

- **Escenario 1 (Camino feliz):** Dado que apunto una cena de 30,00 € en reparto manual, cuando asigno 18,50 € a una persona y 11,50 € a otra, entonces el importe restante marca 0,00 € y puedo guardar el gasto.
- **Escenario 2 (Error / Borde):** Dado que el ticket suma 30,00 € y las cantidades asignadas suman 29,99 €, cuando intento guardar, entonces el botón sigue bloqueado y un aviso indica que falta 0,01 € por cuadrar.
- **Requisitos:** `RF-05`, `RN-04`, `RN-05`, `RNF-03`.

## 4.4.6. HU-06: Consultar balances y filtrar el historial

Como usuario local (`USR-01`), quiero ver el saldo de cada miembro y filtrar los gastos para revisar rápido quién debe o recibe dinero.

- **Escenario 1 (Camino feliz):** Dado que el grupo tiene gastos en varias categorías y estados, cuando filtro por *Alimentación* y *Pendiente*, entonces solo aparecen esos movimientos y cada saldo muestra signo, color y etiqueta (*Acreedor*, *Deudor* o *Saldado*).
- **Escenario 2 (Error / Borde):** Dado que elijo una combinación de filtros sin coincidencias, cuando se actualiza el listado, entonces se muestra un aviso claro de que no hay resultados junto a un botón para limpiar filtros.
- **Requisitos:** `RF-06`, `RN-04`, `RNF-01`, `RNF-03`.

## 4.4.7. HU-07: Editar y eliminar gastos existentes

Como miembro (`USR-02`), quiero modificar un gasto apuntado con error o eliminarlo tras confirmar para corregir despistes sin descuadrar las cuentas.

- **Escenario 1 (Camino feliz):** Dado que abro un gasto de 20,00 € y cambio su importe a 24,00 €, cuando guardo los cambios, entonces las cuotas y los saldos del grupo se recalculan automáticamente.
- **Escenario 2 (Error / Borde):** Dado que pulso eliminar en un gasto y aparece el aviso con "Cancelar" por defecto, cuando pulso "Cancelar", entonces el diálogo se cierra y tanto el gasto como los balances quedan intactos.
- **Requisitos:** `RF-07`, `RN-05`, `RN-06`, `RNF-03`.

## 4.4.8. HU-08: Consultar el plan simplificado de pagos

Como usuario local (`USR-01`), quiero ver el menor número posible de transferencias para saldar el grupo sin hacer pagos cruzados innecesarios.

- **Escenario 1 (Camino feliz):** Dado que varios miembros tienen deudas cruzadas entre sí, cuando abro el plan de liquidación, entonces la aplicación muestra una lista directa de pagos (como máximo `n - 1` transferencias) que deja todas las cuentas a cero.
- **Escenario 2 (Error / Borde):** Dado que todos los miembros del grupo ya tienen saldo 0,00 €, cuando entro en el plan de liquidación, entonces no aparece ninguna transferencia de 0 € y un mensaje confirma que las cuentas están al día.
- **Requisitos:** `RF-08`, `RN-07`, `RNF-01`.

## 4.4.9. HU-09: Marcar deudas como saldadas o deshacer el pago

Como miembro (`USR-02`), quiero marcar una transferencia como pagada cuando se liquida por Bizum o en mano, y revertirla si me equivoco, para saber qué queda pendiente.

- **Escenario 1 (Camino feliz):** Dado que el plan indica que Luis debe 15,00 € a Ana, cuando marco ese pago como saldado, entonces desaparece de pendientes y los balances de ambos se actualizan en 15,00 €.
- **Escenario 2 (Error / Borde):** Dado que marqué por error ese pago como saldado en un grupo activo, cuando pulso deshacer, entonces el pago vuelve a pendiente y los saldos regresan a su estado anterior.
- **Requisitos:** `RF-09`, `RN-06`, `RN-07`, `RNF-01`.

## 4.4.10. HU-10: Exportar e importar copias de seguridad (JSON)

Como administrador (`USR-03`) o miembro (`USR-02`), quiero guardar una copia de mis grupos en un archivo externo y restaurarla en otro dispositivo para no perder mi historial si cambio de móvil o PC.

- **Escenario 1 (Camino feliz):** Dado que tengo grupos con gastos y liquidaciones, cuando exporto la copia de seguridad en JSON y la importo en otro dispositivo, entonces se restauran todos los datos con los mismos saldos al céntimo y sin incluir mi PIN ni clave de acceso.
- **Escenario 2 (Error / Borde):** Dado que selecciono un archivo dañado o con importes que no cuadran, cuando intento importarlo, entonces la aplicación rechaza el archivo con un mensaje claro y mantiene mis datos actuales sin cambios.
- **Requisitos:** `RF-10`, `RN-05`, `RN-08`, `RNF-02`, `RNF-04`.

# 4.5. Visión general de la arquitectura (C4), patrón y módulos en Flutter

# 2. DISEÑO DE LA SOLUCIÓN

## 4.5.1. Visión general de la arquitectura

La nueva versión de **PayClear** se construye como una aplicación de escritorio y móvil con una sola base de código en **Flutter (Dart)** orientada a **Android y Windows** [9]. Todo el funcionamiento es local (*offline-first*), sin servidores remotos ni cuentas en la nube, lo que mantiene los datos financieros únicamente en el dispositivo del usuario.

La aplicación se divide en cuatro planos principales:

- **Presentación (Flutter Android y Windows):** pantallas adaptativas construidas con widgets reutilizables. En móvil prioriza navegación vertical y entrada táctil rápida; en Windows aprovecha el mayor ancho para mostrar listados y balances en paralelo.
- **Aplicación y lógica de negocio (Dart puro):** agrupa las validaciones de formularios, los cálculos monetarios exactos en céntimos enteros, la exportación/importación en JSON y el algoritmo voraz que minimiza las transferencias de liquidación.
- **Persistencia relacional (SQLite):** almacena grupos, participantes, gastos, cuotas y liquidaciones en una base de datos local mediante `sqflite` en Android y `sqflite_common_ffi` en Windows. El hash del PIN de acceso se guarda aparte en la bóveda segura del sistema operativo (`flutter_secure_storage`).
- **Entorno de despliegue:** empaquetado nativo independiente por plataforma (`.apk` en Android y ejecutable `.exe` en Windows) sin requerir instalación de gestores de base de datos externos.

Con este diseño cerramos dos deudas técnicas arrastradas del Sprint 3:

1. **Unificación del modelo de gasto:** desaparece la duplicidad entre `Gasto` y `Expense` en favor de una única entidad de dominio `Gasto` (con importes en céntimos enteros) y su relación con `CuotaGasto`.
2. **Sustitución de `datos.dat` por SQLite:** se abandona el archivo binario monolítico y se pasa a un esquema relacional con claves foráneas, borrado lógico de participantes con historial y transacciones atómicas para no dejar saldos a medias si ocurre un fallo.

### Diagramas C4

Los diagramas siguen los niveles de Contexto y Contenedores del modelo C4 [10], [11].

- **Nivel 1 (Contexto):**

![Diagrama C4 Nivel 1: Contexto](img/c4-nivel1-contexto.png)

- **Nivel 2 (Contenedores):**

![Diagrama C4 Nivel 2: Contenedores](img/c4-nivel2-contenedores.png)

## 4.5.2. Arquitectura software

### Patrón arquitectónico utilizado

Se adopta una **arquitectura por capas desacoplada** con flujo unidireccional de dependencias:

`UI (Widgets) -> Gestión de estado / Controladores -> Servicios de dominio (Algoritmo Voraz) -> Repositorios -> Base de datos relacional (SQLite)`

Las capas superiores solo conocen la capa inmediatamente inferior y el núcleo de negocio (`models` y `services`) no depende ni de widgets de Flutter ni del motor SQLite.

Elegimos este patrón frente a alternativas más pesadas (como una *Clean Architecture* completa con decenas de *use cases* y *mappers* intermedios) por tres motivos prácticos ligados a nuestro equipo de 3 personas y la entrega antes de febrero:

- **Trabajo en paralelo sin conflictos:** cada miembro puede avanzar en una capa distinta (interfaz en `ui/`, lógica y tests en `services/`, consultas en `repositories/` y `data/`) sin pisarse los mismos archivos.
- **Pruebas unitarias rápidas:** al aislar el cálculo en céntimos y el algoritmo voraz en Dart puro, se prueban con `flutter test` en segundos sin levantar emuladores ni base de datos.
- **Portabilidad entre Android y Windows:** las diferencias de arranque de SQLite o selección de archivos quedan encapsuladas en las capas de infraestructura sin afectar a las pantallas ni a las reglas de negocio.

### Componentes y módulos

| Módulo lógico | Responsabilidad única | Dependencias internas | Carpeta en el proyecto |
| ----- | ----- | ----- | ----- |
| **Presentación (UI)** | Pintar pantallas adaptativas, formularios, tarjetas y diálogos accesibles sin lógica de cálculo. | Controladores, Modelos | `lib/ui/` (`screens/`, `widgets/`) |
| **Controladores / Estado** | Recibir acciones del usuario, gestionar estados de carga/error y notificar cambios a la interfaz. | Servicios, Modelos | `lib/controllers/` |
| **Servicios de dominio** | Aplicar reglas de negocio, reparto exacto en céntimos, algoritmo voraz de liquidación y validación/exportación JSON. | Repositorios, Modelos, Seguridad | `lib/services/` |
| **Modelos de dominio** | Definir las entidades inmutables unificadas (`Grupo`, `Participante`, `Gasto`, `CuotaGasto`, `Liquidacion`). | Ninguna | `lib/models/` |
| **Repositorios** | Traducir operaciones de negocio a consultas SQL parametrizadas y transacciones atómicas. | Base de datos, Modelos | `lib/repositories/` |
| **Persistencia (SQLite)** | Inicializar el motor (`sqflite` / `sqflite_common_ffi`), crear tablas, índices y migraciones de esquema. | Ninguna | `lib/data/` |
| **Seguridad local** | Hashear y verificar el PIN de la bóveda contra el almacenamiento seguro del sistema operativo. | Ninguna | `lib/security/` |

# 4.6. Comunicación entre componentes y diagramas de secuencia UML

**Responsable:** Jesús Cabeza

Se ha añadido la documentación de comunicación entre componentes y los diagramas de secuencia UML en `docs/architecture/`:

- **`comunicacion-componentes.md`**: contrato de intercambio en **JSON UTF-8**, DTOs inmutables, importes en enteros en céntimos (`INTEGER`, mitigación R-02), convención de repositorios/servicios (`Future<Result<T>>`) y códigos de estado estándar (`OK_200`, `CREATED_201`, `ERR_VALIDATION_400`, `ERR_AUTH_401`, `ERR_NOT_FOUND_404`, `ERR_CONFLICT_409`, `ERR_DB_500`).
- **`secuencia-autenticacion.svg`**: diagrama UML del flujo de acceso y autenticación local.
- **`secuencia-alta-gasto.svg`**: diagrama UML del alta de gasto compartido y recálculo mediante el algoritmo voraz.

**Rama:** `feature/4.6-comunicacion-diagramas-uml` (commit `697d816`)

# 4.7. Diseño de Base de Datos: Modelo Conceptual (E/R) y Modelo Relacional (MR)

**Responsable:** Jesús Cabeza

Se ha completado el diseño conceptual, lógico y físico de la base de datos de **PayClear** alineado con la arquitectura *offline-first* definida en #72:

### 4.7.1. Decisiones Técnicas y Arquitectura

- **Motor SGBD:** SQLite 3 (`sqflite` / `sqflite_common_ffi`), operando 100 % en local con integridad referencial activada mediante `PRAGMA foreign_keys = ON;`.
- **Precisión Financiera:** Todos los importes monetarios se almacenan como enteros en céntimos (`INTEGER`), evitando errores de redondeo en coma flotante.
- **Autenticación Local:** Se modela la entidad `participantes` sin cuentas remotas ni RBAC; el PIN de acceso se gestiona fuera de la BD mediante `flutter_secure_storage`.

### 4.7.2. Modelo Conceptual (E/R), Lógico (3FN) y Normalización

- **Entidades y Tablas:** `participantes`, `grupos`, `grupo_miembros` (N:M), `gastos`, `cuotas_gasto` (N:M) y `liquidaciones`.
- **Normalización (1FN – 3FN):** Eliminación de atributos multivaluados mediante tablas asociativas (`grupo_miembros` y `cuotas_gasto`), claves primarias completas y ausencia de dependencias transitivas (en `cuotas_gasto` se almacena `importe_asignado_centimos` ya redondeado y `porcentaje` opcional).
- **Integridad Referencial:**
  - `ON DELETE RESTRICT` en relaciones hacia `gastos` y `liquidaciones` (y referencias a `participantes` y `grupos` con actividad) para proteger el histórico financiero, aplicando borrado lógico (`activo = 0`) en participantes.
  - `ON DELETE CASCADE` en `grupo_miembros.id_grupo` y `cuotas_gasto.id_gasto`.

### 4.7.3. Entregables Subidos

- **Modelo Físico:** `database/schema.sql` con restricciones `NOT NULL`, `UNIQUE`, `CHECK`, valores `DEFAULT` e índices de rendimiento.
- **Diagramas Vectoriales (.png):** Modelo Conceptual (E/R) y Modelo Relacional Lógico (MR):

![Modelo Conceptual (E/R)](img/modelo_er_payclear.png)

![Modelo Relacional Lógico (MR)](img/modelo_logico_payclear.png)

- **Pull Request:** Abierta desde la rama `feature/4.7-diseno-base-datos` hacia `develop` para su revisión por `@geuguieusa`.

# 4.8. Modelo Físico de Base de Datos: script ejecutable `/database/schema.sql`

**Responsable:** Jesús Cabeza

### 4.8.1. SGBD Seleccionado y Versión

- **Sistema Gestor de Base de Datos:** SQLite 3 (versión **3.45.x** o superior embebida en el runtime).
- **Integración en Flutter:**
  - **Android / iOS:** Mediante el paquete `sqflite`, utilizando el motor SQLite nativo del sistema operativo.
  - **Escritorio (Windows / Linux / macOS):** Mediante `sqflite_common_ffi`, enlazando las librerías estándar de SQLite 3 para mantener paridad total en todos los entornos.
- **Modo de Ejecución:** Base de datos relacional embebida, transaccional (ACID) y almacenada en un único fichero local (`payclear.db`).

### 4.8.2. Codificación de Caracteres

- **Codificación:** UTF-8 (configuración nativa por defecto de SQLite 3, verificable mediante `PRAGMA encoding;`).
- **Justificación:** Garantiza el almacenamiento íntegro sin pérdida de tildes, `ñ`, diéresis ni símbolos monetarios (`€`, `$`, `£`), manteniendo compatibilidad directa con Dart/Flutter.

### 4.8.3. Justificación Técnica de las Decisiones de Diseño

1. **Arquitectura *Offline-First*:** SQLite 3 permite operar al 100 % sin conexión a Internet ni servidores externos, eliminando latencia de red y asegurando disponibilidad total en viajes o zonas sin cobertura.
2. **Precisión Monetaria en Céntimos (Mitigación Riesgo R-02):** SQLite no dispone de tipo `DECIMAL(10,2)` estricto de coma fija y almacena decimales en coma flotante (`REAL` IEEE-754), lo que genera errores de redondeo acumulativos. Todos los importes (`importe_centimos`, `importe_asignado_centimos`) se definen como `INTEGER` en céntimos (`1250` = `12,50 €`), protegidos con restricciones `CHECK`.
3. **Integridad Referencial Activa (`PRAGMA foreign_keys = ON;`):** Se fuerza la validación de claves foráneas en cada conexión, aplicando `ON DELETE RESTRICT` para proteger el histórico financiero (`gastos`, `liquidaciones`) junto con borrado lógico (`activo = 0` en `participantes`, y en `grupos`), y `ON DELETE CASCADE` en las tablas asociativas dependientes (`grupo_miembros`, `cuotas_gasto`).
4. **Optimización de Consultas:** Creación de índices sobre claves foráneas y fechas (`idx_gastos_grupo_fecha`, `idx_gastos_pagador`, `idx_cuotas_participante`, `idx_liquidaciones_grupo`) para acelerar el cálculo de balances y el algoritmo voraz de liquidación.
5. **Seguridad de Credenciales:** El PIN local no se guarda en SQLite, sino cifrado en la bóveda segura del dispositivo (`flutter_secure_storage`).

# 4.9. Diccionario de Datos SQL alineado al 100% con `schema.sql`

Este diccionario explica, tabla por tabla y columna por columna, qué guarda la base de datos de PayClear. Los nombres, tipos y restricciones son los mismos que en `/database/schema.sql` (apartado `4.8`). La base de datos es SQLite 3 y vive en un único fichero local, `payclear.db`.

En todas las tablas se siguen las mismas convenciones:

- Los importes van en céntimos y en `INTEGER` (1250 son 12,50 €), para evitar errores de redondeo (riesgo R-02).
- SQLite no tiene tipo booleano, así que los campos de sí o no son `INTEGER` con `CHECK (... IN (0, 1))`, donde 1 es sí y 0 es no.
- Las fechas se guardan como `TEXT` con el formato `AAAA-MM-DD HH:MM:SS`. El valor por defecto `datetime('now')` guarda la hora UTC, así que la app tiene que pasarla a hora de España antes de enseñarla.

## 4.9.1. Tabla `participantes`

Personas que aparecen en algún grupo. No son cuentas de usuario: no tienen contraseña ni inician sesión.

| Columna | Tipo | Nulo | Por defecto | Restricciones | ON DELETE | Definición de negocio |
| ----- | ----- | ----- | ----- | ----- | ----- | ----- |
| `id_participante` | INTEGER | NOT NULL | Autoincremental | PK, AUTOINCREMENT | — | Número que identifica a cada persona. Lo pone SQLite. |
| `nombre` | TEXT | NOT NULL | — | CHECK (`length(trim(nombre)) > 0`) | — | Nombre o apodo de la persona. No puede estar vacío ni ser solo espacios. |
| `email` | TEXT | NULL | — | UNIQUE, CHECK (`email IS NULL OR length(trim(email)) > 0`) | — | Correo opcional. La app no lo pide; si se rellena, no se puede repetir. |
| `activo` | INTEGER | NOT NULL | `1` | CHECK (`activo IN (0, 1)`) | — | 1 si la persona está activa y 0 si se ha dado de baja (borrado lógico, RN-03). Con 0 deja de salir para gastos nuevos, pero se mantiene su historial. |
| `fecha_creacion` | TEXT | NOT NULL | `datetime('now')` | — | — | Cuándo se añadió la persona. |

## 4.9.2. Tabla `grupos`

Cada piso, viaje o actividad con sus propias cuentas.

| Columna | Tipo | Nulo | Por defecto | Restricciones | ON DELETE | Definición de negocio |
| ----- | ----- | ----- | ----- | ----- | ----- | ----- |
| `id_grupo` | INTEGER | NOT NULL | Autoincremental | PK, AUTOINCREMENT | — | Número que identifica al grupo. |
| `nombre` | TEXT | NOT NULL | — | CHECK (`length(trim(nombre)) > 0`) | — | Nombre del grupo, por ejemplo "Piso Nervión". No puede estar vacío. |
| `descripcion` | TEXT | NULL | — | — | — | Texto libre opcional sobre el grupo. |
| `divisa` | TEXT | NOT NULL | `'EUR'` | — | — | Moneda del grupo. En el MVP siempre es euro. |
| `activo` | INTEGER | NOT NULL | `1` | CHECK (`activo IN (0, 1)`) | — | 1 si el grupo está abierto y 0 si está cerrado. Solo se puede cerrar con todos los saldos a 0,00 € (RN-02). |
| `fecha_creacion` | TEXT | NOT NULL | `datetime('now')` | — | — | Cuándo se creó el grupo. |

## 4.9.3. Tabla `grupo_miembros`

Une personas y grupos (relación N:M): una persona puede estar en varios grupos y un grupo tiene varias personas.

| Columna | Tipo | Nulo | Por defecto | Restricciones | ON DELETE | Definición de negocio |
| ----- | ----- | ----- | ----- | ----- | ----- | ----- |
| `id_grupo` | INTEGER | NOT NULL | — | PK (`id_grupo`, `id_participante`), FK a `grupos(id_grupo)`, UNIQUE (`id_grupo`, `alias`) | CASCADE | Grupo al que pertenece la persona. |
| `id_participante` | INTEGER | NOT NULL | — | PK (`id_grupo`, `id_participante`), FK a `participantes(id_participante)` | RESTRICT | Persona que forma parte del grupo. |
| `rol_grupo` | TEXT | NOT NULL | `'MIEMBRO'` | CHECK (`rol_grupo IN ('ADMIN', 'MIEMBRO')`) | — | Papel de la persona dentro del grupo. |
| `alias` | TEXT | NULL | — | CHECK (`alias IS NULL OR length(trim(alias)) > 0`), UNIQUE (`id_grupo`, `alias`) | — | Apodo de la persona en ese grupo. No se puede repetir dentro del mismo grupo (RN-03). |
| `fecha_union` | TEXT | NOT NULL | `datetime('now')` | — | — | Cuándo entró la persona en el grupo. |

## 4.9.4. Tabla `gastos`

Cada gasto que alguien paga para el grupo.

| Columna | Tipo | Nulo | Por defecto | Restricciones | ON DELETE | Definición de negocio |
| ----- | ----- | ----- | ----- | ----- | ----- | ----- |
| `id_gasto` | INTEGER | NOT NULL | Autoincremental | PK, AUTOINCREMENT | — | Número que identifica al gasto. |
| `id_grupo` | INTEGER | NOT NULL | — | FK a `grupos(id_grupo)` | RESTRICT | Grupo en el que se apunta el gasto. Por el RESTRICT no se puede borrar un grupo que tenga gastos. |
| `id_pagador` | INTEGER | NOT NULL | — | FK a `participantes(id_participante)` | RESTRICT | Persona que adelantó el dinero. |
| `concepto` | TEXT | NOT NULL | — | CHECK (`length(trim(concepto)) > 0`) | — | Qué se ha pagado, por ejemplo "Compra súper". No puede estar vacío (RN-04). |
| `importe_centimos` | INTEGER | NOT NULL | — | CHECK (`importe_centimos > 0`) | — | Total del gasto en céntimos. Tiene que ser mayor que 0 (RN-04). |
| `categoria` | TEXT | NOT NULL | `'GENERAL'` | CHECK (`categoria IN ('ALIMENTACION', 'TRANSPORTE', 'ALOJAMIENTO', 'OCIO', 'SUMINISTROS', 'GENERAL')`) | — | Tipo de gasto, para poder filtrar el historial (RF-06). |
| `tipo_reparto` | TEXT | NOT NULL | `'IGUAL'` | CHECK (`tipo_reparto IN ('IGUAL', 'PORCENTAJE', 'IMPORTE_FIJO')`) | — | Cómo se divide: a partes iguales, por porcentaje o con un importe para cada persona. |
| `fecha_gasto` | TEXT | NOT NULL | `datetime('now')` | — | — | Cuándo se hizo el gasto. |
| `saldado` | INTEGER | NOT NULL | `0` | CHECK (`saldado IN (0, 1)`) | — | 0 si el gasto está pendiente y 1 si ya se ha saldado (RF-09). |

## 4.9.5. Tabla `cuotas_gasto`

Lo que le toca pagar a cada persona de un gasto. Hay una fila por persona y gasto.

| Columna | Tipo | Nulo | Por defecto | Restricciones | ON DELETE | Definición de negocio |
| ----- | ----- | ----- | ----- | ----- | ----- | ----- |
| `id_gasto` | INTEGER | NOT NULL | — | PK (`id_gasto`, `id_participante`), FK a `gastos(id_gasto)` | CASCADE | Gasto al que pertenece la cuota. Si se borra el gasto, se borran también sus cuotas. |
| `id_participante` | INTEGER | NOT NULL | — | PK (`id_gasto`, `id_participante`), FK a `participantes(id_participante)` | RESTRICT | Persona a la que se le asigna la cuota. |
| `importe_asignado_centimos` | INTEGER | NOT NULL | — | CHECK (`importe_asignado_centimos >= 0`) | — | Lo que le toca pagar a esa persona, en céntimos. La suma de las cuotas de un gasto tiene que dar su `importe_centimos` (RN-05); esto lo comprueba la app, no SQLite. |
| `porcentaje` | REAL | NULL | — | CHECK (`porcentaje IS NULL OR (porcentaje >= 0 AND porcentaje <= 100)`) | — | Solo se usa si `tipo_reparto` es `'PORCENTAJE'`. Es informativo: lo que cuenta para las cuentas es `importe_asignado_centimos`. |

## 4.9.6. Tabla `liquidaciones`

Pagos entre dos personas del grupo para saldar deudas, por ejemplo "Luis paga 15,00 € a Ana".

| Columna | Tipo | Nulo | Por defecto | Restricciones | ON DELETE | Definición de negocio |
| ----- | ----- | ----- | ----- | ----- | ----- | ----- |
| `id_liquidacion` | INTEGER | NOT NULL | Autoincremental | PK, AUTOINCREMENT | — | Número que identifica el pago. |
| `id_grupo` | INTEGER | NOT NULL | — | FK a `grupos(id_grupo)` | RESTRICT | Grupo en el que se hace el pago. |
| `id_pagador` | INTEGER | NOT NULL | — | FK a `participantes(id_participante)`, CHECK (`id_pagador <> id_receptor`) | RESTRICT | Persona que paga para saldar su deuda. |
| `id_receptor` | INTEGER | NOT NULL | — | FK a `participantes(id_participante)`, CHECK (`id_pagador <> id_receptor`) | RESTRICT | Persona que recibe el dinero. No puede ser la misma que paga. |
| `importe_centimos` | INTEGER | NOT NULL | — | CHECK (`importe_centimos > 0`) | — | Cantidad pagada, en céntimos. No hay pagos de 0 € (RN-07). |
| `fecha_liquidacion` | TEXT | NOT NULL | `datetime('now')` | — | — | Cuándo se apuntó el pago. |
| `notas` | TEXT | NULL | — | — | — | Comentario opcional, por ejemplo "por Bizum". |

## 4.9.7. Índices

| Índice | Tabla | Columnas | Para qué sirve |
| ----- | ----- | ----- | ----- |
| `idx_gastos_grupo_fecha` | `gastos` | `id_grupo`, `fecha_gasto` | Sacar rápido el historial de un grupo ordenado por fecha. |
| `idx_gastos_pagador` | `gastos` | `id_pagador` | Sumar lo que ha pagado cada persona al calcular saldos. |
| `idx_cuotas_participante` | `cuotas_gasto` | `id_participante` | Sumar lo que le toca pagar a cada persona. |
| `idx_liquidaciones_grupo` | `liquidaciones` | `id_grupo`, `fecha_liquidacion` | Sacar los pagos de un grupo ordenados por fecha. |

## 4.9.8. Comprobación contra `schema.sql`

He comparado el diccionario línea a línea con `/database/schema.sql`: salen las 6 tablas, las 36 columnas y los 4 índices con los mismos nombres, tipos y restricciones. También he ejecutado el script en una base de datos SQLite 3.45.3 vacía y termina sin errores. Además, SQLite rechaza un gasto de 0 céntimos, una categoría que no está en la lista, un pagador que no existe y borrar un grupo que tiene gastos.

Hay una cosa del esquema que no sale en el resto de la memoria: `tipo_reparto` admite `'PORCENTAJE'`, pero ningún RF ni HU habla de repartir por porcentaje. No rompe nada, porque el valor por defecto es `'IGUAL'`, pero conviene decidir si se queda para más adelante o se quita del CHECK.

## 4.9.9. Glosario

- **Saldo neto.** Lo que una persona ha pagado menos lo que le tocaba pagar, sumando también las liquidaciones: lo que ha pagado en gastos (`gastos.importe_centimos`) menos sus cuotas (`cuotas_gasto.importe_asignado_centimos`), más las liquidaciones que ha pagado y menos las que ha recibido. En todo el grupo, la suma de saldos siempre da 0 (RN-07).
- **Acreedor.** Persona con saldo neto positivo: los demás le deben dinero.
- **Deudor.** Persona con saldo neto negativo: debe dinero al grupo.
- **Saldado.** Persona con saldo neto 0, o gasto marcado con `saldado = 1`.
- **Liquidación.** Pago entre dos personas del grupo para reducir o cerrar una deuda. Se guarda en `liquidaciones`.
- **Cuota.** Parte de un gasto que le toca a una persona. Se guarda en `cuotas_gasto`.
- **Reparto equitativo.** El gasto se divide a partes iguales (`tipo_reparto = 'IGUAL'`). Si no da exacto, los céntimos que sobran se reparten de uno en uno (RN-05).
- **Reparto personalizado.** Cada persona tiene su propio importe (`tipo_reparto = 'IMPORTE_FIJO'`) y la suma tiene que dar el total del gasto.
- **Borrado lógico.** En lugar de borrar la fila, se pone `activo = 0`. Así se mantiene el historial.

# 4.10. Diseño de seguridad técnica: Autenticación, RBAC y gestión de errores

**Responsable:** Jesús Cabeza

Se ha añadido el diseño de seguridad técnica en `docs/architecture/seguridad-tecnica.md`:

- **Autenticación y autorización (`4.10`):** acceso local mediante PIN con sesión efímera en memoria, almacenamiento de secretos en `flutter_secure_storage`, hashing adaptativo con *salt* (`Argon2id`/`bcrypt`) y matriz **RBAC** (`USR-01`, `USR-02`, `USR-03`) sobre las operaciones CRUD de cada recurso.
- **Validaciones y prevención OWASP (`4.10`):** validación en doble capa (UI Flutter + lógica/repositorio + restricciones `CHECK` en SQLite), consultas parametrizadas obligatorias (`?` / `whereArgs`) contra inyección SQL y transacciones ACID con `ROLLBACK`.
- **Gestión de errores y logging:** formato homogéneo de errores en JSON (`codigo`, `mensaje_usuario`, `timestamp`) alineado con la tarea `4.6`, sin exponer *stack traces* al usuario y con política de logs estructurados.

**Rama:** `feature/4.10-seguridad-rbac-errores`

# 4.11. Protección de datos (RGPD/Backups) e Integraciones externas

## 4.11.1. Protección de datos

### Minimización de datos (RGPD / LOPDGDD)

Para repartir un gasto solo hace falta saber quién ha pagado, cuánto y entre quiénes se divide, así que PayClear no pide nada más. La AEPD indica que una aplicación debe tratar solo los datos necesarios y que esto tiene que venir configurado por defecto, sin que el usuario tenga que cambiar nada [1].

Todos los datos se guardan en una base de datos SQLite 3 dentro del propio dispositivo, con el esquema de `/database/schema.sql`. No hay cuentas de usuario ni servidor: nada sale del móvil o del ordenador.

| Dato | ¿Se guarda? | Dónde y por qué |
| ----- | ----- | ----- |
| Nombre o apodo de cada persona | Sí | `participantes.nombre` y `grupo_miembros.alias`. Sirve para saber quién paga y quién debe. Basta con un apodo. |
| Correo electrónico | Opcional | `participantes.email` admite valores nulos. La app no lo pide en ningún momento y ningún requisito lo usa. |
| Concepto, importe, fecha y categoría del gasto | Sí | `gastos` y `cuotas_gasto`. Con esto se calculan los saldos. |
| Grupo al que pertenece cada persona | Sí | `grupo_miembros`. Evita que se mezclen las cuentas de grupos distintos. |
| PIN de acceso | Solo su hash | No va en SQLite. Se guarda el hash en `flutter_secure_storage`, el almacén seguro del sistema operativo (apartado `4.10`). |
| DNI, teléfono, dirección, cuenta bancaria o ubicación | No | No hacen falta para repartir gastos, así que no se piden. |

### Retención y borrado

Los datos de un grupo se conservan mientras el grupo se siga usando, porque sin ellos no se pueden calcular los saldos. Cada tipo de dato se borra de una forma distinta, según lo que permite `schema.sql`:

- **Gastos.** Al borrar un gasto se elimina de verdad de la tabla `gastos`, y sus cuotas se borran solas por el `ON DELETE CASCADE` de `cuotas_gasto`. Los saldos se recalculan sin ese gasto, así que siguen cuadrando. Antes de borrar siempre sale un aviso de confirmación (RN-06).
- **Participantes con historial.** No se borran de la tabla: se marcan con `activo = 0` (borrado lógico, RN-03). Dejan de aparecer para gastos nuevos, pero sus gastos y pagos anteriores se mantienen para que las cuentas de los demás cuadren.
- **Grupos.** En `schema.sql`, `gastos.id_grupo` y `liquidaciones.id_grupo` llevan `ON DELETE RESTRICT`, así que SQLite no deja borrar un grupo que ya tenga gastos o liquidaciones. Un grupo con movimientos se cierra cuando todos los saldos están a 0,00 € (RN-02), y se conserva su historial. Solo se puede borrar entero un grupo vacío, sin gastos ni liquidaciones.

Si una persona pide que se borren sus datos, tiene derecho a ello cuando ya no son necesarios para el fin con el que se recogieron [12]. En ese caso se cambia su nombre por "Participante eliminado", se vacía su email si lo tenía y se marca con `activo = 0`. Lo que pagó o debía se queda en el historial, pero sin nada que la identifique.

### Gestión de secretos del proyecto

Las claves que pueda necesitar el proyecto van en un fichero `.env` que está en el `.gitignore`, de modo que nunca se sube a GitHub. En el repositorio solo está `.env.example`, que tiene los nombres de las variables pero ningún valor real. OWASP señala que muchas organizaciones tienen secretos escritos directamente en el código y recomienda detectarlos antes de hacer commit, porque una vez entran en el historial de Git es difícil quitarlos [13].

En el dispositivo, el único dato sensible es el hash del PIN, y no se guarda en la base de datos sino en `flutter_secure_storage` (apartado `4.10`). Así, aunque alguien copie el fichero SQLite, no tiene la clave de acceso.

### Copias de seguridad y recuperación

Como los datos están solo en el dispositivo, si este se rompe o se pierde se pierden también las cuentas. INCIBE recuerda que la información de un dispositivo se puede perder por una avería, un robo o un malware [14]. Por eso PayClear tiene dos tipos de copia:

| Copia | Cuándo se hace | Cómo se recupera |
| ----- | ----- | ----- |
| Exportación a JSON | Cuando el usuario quiere, desde la app. | Se importa el fichero desde la app. Antes se comprueba que tiene el formato correcto y que los importes cuadran (RN-08). Si falla, sale un aviso y la base de datos no se toca. |
| Copia automática `.bak` | Antes de importar un JSON y antes de cualquier cambio grande. Se guardan las 3 últimas. | Si algo sale mal, la app vuelve a la última copia. |

El JSON exportado nunca incluye el PIN ni su hash, tal y como pide HU-10. Sí lleva los nombres y los gastos del grupo, así que al exportarlo la app avisa de que conviene guardarlo en un sitio seguro y no compartirlo.

## 4.11.2. Diseño de integraciones y APIs externas

La plantilla del SOW [15] está pensada para aplicaciones que se conectan a servicios externos. El MVP de PayClear no se conecta a ninguno, y es una decisión de diseño por tres motivos:

1. **Gratuidad.** Las pasarelas de pago y las APIs de cambio de divisas suelen tener coste o límites de uso.
2. **Privacidad.** Sin conexiones externas, los datos del grupo no salen del dispositivo.
3. **Alcance.** Los pagos con Bizum o banco y el uso de varias divisas quedaron fuera en la priorización del apartado `4.3`. PayClear calcula quién debe a quién, y cada persona hace la transferencia por su cuenta.

| Servicio externo | Uso | Protocolo | Límites | Comportamiento si falla |
| ----- | ----- | ----- | ----- | ----- |
| Ninguno en el MVP | No aplica | No aplica | No aplica | No aplica |

Si en el futuro se añadiera alguna integración opcional, por ejemplo una API de cambio de divisas para viajes, se seguirían estas normas:

- La conexión iría siempre por HTTPS.
- La clave del servicio estaría en el `.env`, nunca escrita en el código.
- Si el servicio tarda más de 5 segundos en responder, se cancela la petición.
- Si falla, la app sigue funcionando sin conexión: usa el último tipo de cambio guardado o trabaja solo en euros, y avisa al usuario.

Aunque algún día se añadiera algo relacionado con pagos, PayClear seguiría sin mover dinero. Como mucho, registraría que un pago ya se ha hecho.

# 4.12. Matriz de Trazabilidad de Requisitos

Esta matriz cruza cada requisito con su historia de usuario, sus reglas de negocio, el módulo de la app que lo resuelve, la tabla de `schema.sql` que toca y la prueba con la que lo comprobaremos. Así se ve de un vistazo que ningún requisito se ha quedado sin cubrir.

Los códigos salen de la propia memoria: perfiles y requisitos del apartado `4.2` (`4.2.1` a `4.2.4`), historias del `4.4`, módulos del `4.5.2`, códigos de respuesta del `4.6` y tablas de `/database/schema.sql` (`4.8`). Los casos de prueba (CP) son los que tenemos previstos para cuando haya código en Flutter.

## 4.12.1. Requisitos funcionales

| ID Req. | Tipo | ID HU / CU | Regla de negocio | Componente / Módulo | Entidad BD / Operación | Caso de prueba previsto |
| ----- | ----- | ----- | ----- | ----- | ----- | ----- |
| **RF-01** | Funcional | HU-01 | RN-01 | `lib/security/`, `lib/ui/` | Ninguna tabla: el hash del PIN va en `flutter_secure_storage` | CP-01, CP-02 |
| **RF-02** | Funcional | HU-02 | RN-02 | `lib/ui/`, `lib/controllers/`, `lib/repositories/` | `grupos`: INSERT, SELECT, UPDATE (`activo = 0` al cerrar) | CP-03, CP-04 |
| **RF-03** | Funcional | HU-03 | RN-03 | `lib/ui/`, `lib/controllers/`, `lib/repositories/` | `participantes`: INSERT, UPDATE (`activo = 0`). `grupo_miembros`: INSERT (`alias`) | CP-05, CP-06 |
| **RF-04** | Funcional | HU-04 | RN-04, RN-05, RN-06 | `lib/services/`, `lib/repositories/` | `gastos` y `cuotas_gasto`: INSERT en una misma transacción | CP-07, CP-08 |
| **RF-05** | Funcional | HU-05 | RN-04, RN-05 | `lib/ui/`, `lib/services/`, `lib/repositories/` | `gastos` (`tipo_reparto = 'IMPORTE_FIJO'`) y `cuotas_gasto`: INSERT | CP-09, CP-10 |
| **RF-06** | Funcional | HU-06 | RN-04 | `lib/ui/`, `lib/controllers/`, `lib/services/` | `grupo_miembros`, `gastos`, `cuotas_gasto`, `liquidaciones`: SELECT (el saldo se calcula, no se guarda) | CP-11, CP-12 |
| **RF-07** | Funcional | HU-07 | RN-05, RN-06 | `lib/ui/`, `lib/controllers/`, `lib/repositories/` | `gastos`: UPDATE, DELETE. `cuotas_gasto`: se rehacen o se borran en cascada | CP-13, CP-14 |
| **RF-08** | Funcional | HU-08 | RN-07 | `lib/services/` (algoritmo voraz) | `gastos`, `cuotas_gasto`, `liquidaciones`: solo SELECT (el plan se calcula al abrirlo) | CP-15, CP-16 |
| **RF-09** | Funcional | HU-09 | RN-06, RN-07 | `lib/services/`, `lib/repositories/` | `liquidaciones`: INSERT al saldar y DELETE al deshacer. `gastos`: UPDATE (`saldado`) | CP-17, CP-18 |
| **RF-10** | Funcional | HU-10 | RN-05, RN-08 | `lib/services/`, `lib/repositories/` | Todas las tablas, incluida `grupo_miembros`: SELECT al exportar e INSERT en una transacción al importar | CP-19, CP-20 |

## 4.12.2. Requisitos no funcionales

| ID Req. | Tipo | ID HU / CU | Regla de negocio | Componente / Módulo | Entidad BD / Operación | Caso de prueba previsto |
| ----- | ----- | ----- | ----- | ----- | ----- | ----- |
| **RNF-01** | Rendimiento | HU-02, HU-03, HU-04, HU-06, HU-08, HU-09 | RN-07 | `lib/data/`, `lib/services/` | Índices `idx_gastos_grupo_fecha`, `idx_gastos_pagador`, `idx_cuotas_participante`, `idx_liquidaciones_grupo` | CP-21 |
| **RNF-02** | Seguridad | HU-01, HU-10 | RN-01, RN-08 | `lib/security/`, `lib/services/`, `lib/repositories/` | Ninguna tabla guarda claves. `grupo_miembros.rol_grupo` para los permisos de la matriz RBAC (`4.10`). Consultas con `?` y `whereArgs` (`4.10`) | CP-22 |
| **RNF-03** | Usabilidad y accesibilidad | HU-05, HU-06, HU-07 | — | `lib/ui/` | No aplica | CP-23 |
| **RNF-04** | Compatibilidad | HU-10 | — | `lib/data/` (`sqflite` y `sqflite_common_ffi`) | Todas las tablas | CP-24 |
| **RNF-05** | Mantenibilidad | Todas | — | Todos los módulos | No aplica | CP-25 |

## 4.12.3. Casos de prueba previstos

La columna de respuesta usa los códigos del apartado `4.6`, que es lo que devuelve cada servicio con `Result<T>`.

| ID | Requisito | Qué comprobamos | Respuesta esperada |
| ----- | ----- | ----- | ----- |
| CP-01 | RF-01 | Con el PIN correcto la app se desbloquea y enseña los grupos. | `OK_200` |
| CP-02 | RF-01 | Con un PIN incorrecto, o uno nuevo de menos de 4 caracteres, la app sigue bloqueada y avisa. | `ERR_AUTH_401` / `ERR_VALIDATION_400` |
| CP-03 | RF-02 | Crear el grupo "Piso Nervión" y que salga en el listado en menos de 1 segundo. | `CREATED_201` |
| CP-04 | RF-02 | No deja crear un grupo sin nombre ni cerrar uno con deudas pendientes. | `ERR_VALIDATION_400` |
| CP-05 | RF-03 | Añadir el alias "Luis" y que empiece con saldo 0,00 €. | `CREATED_201` |
| CP-06 | RF-03 | Rechaza alias vacíos o repetidos; al dar de baja a alguien con gastos, desaparece de los gastos nuevos pero se mantiene su historial. | `ERR_VALIDATION_400` / `ERR_CONFLICT_409` |
| CP-07 | RF-04 | 10,00 € entre 3 personas se guarda como 334, 333 y 333 céntimos y los saldos se actualizan. | `CREATED_201` |
| CP-08 | RF-04 | No guarda un gasto de 0,00 €, negativo o sin concepto. | `ERR_VALIDATION_400` |
| CP-09 | RF-05 | Cena de 30,00 € repartida en 18,50 € y 11,50 €: el restante marca 0,00 € y deja guardar. | `CREATED_201` |
| CP-10 | RF-05 | Si las cuotas suman 29,99 € el botón de guardar sigue bloqueado y avisa del céntimo que falta. | `ERR_VALIDATION_400` |
| CP-11 | RF-06 | Filtrar por categoría y estado y que solo salgan esos gastos, con signo, color y etiqueta en cada saldo. | `OK_200` |
| CP-12 | RF-06 | Un filtro sin resultados enseña el aviso y el botón para limpiar filtros. | `OK_200` (lista vacía) |
| CP-13 | RF-07 | Cambiar un gasto de 20,00 € a 24,00 € recalcula cuotas y saldos. | `OK_200` |
| CP-14 | RF-07 | Al pulsar "Cancelar" en el aviso de borrado, el gasto y los saldos no cambian. | Ninguna: no se llama al servicio |
| CP-15 | RF-08 | Con deudas cruzadas, el plan tiene como mucho n - 1 pagos y deja todo a cero. | `OK_200` |
| CP-16 | RF-08 | Con todo a 0,00 € no sale ningún pago de 0 € y aparece el mensaje de cuentas al día. | `OK_200` (lista vacía) |
| CP-17 | RF-09 | Marcar como saldado "Luis paga 15,00 € a Ana" lo quita de pendientes y mueve los dos saldos. | `CREATED_201` |
| CP-18 | RF-09 | Deshacer ese pago lo devuelve a pendiente y los saldos vuelven a como estaban. | `OK_200` |
| CP-19 | RF-10 | Exportar a JSON e importar en otro equipo deja los mismos saldos al céntimo y el JSON no lleva el PIN. | `OK_200` |
| CP-20 | RF-10 | Un JSON dañado o descuadrado se rechaza y la base de datos no cambia. | `ERR_VALIDATION_400` |
| CP-21 | RNF-01 | Arranque en 2 s o menos, 60 fps al hacer scroll y consultas de menos de 200 ms con 1.000 gastos (Flutter DevTools). | Medición |
| CP-22 | RNF-02 | Abrir el `.db` y un JSON exportado y comprobar que no hay ninguna clave; revisar que no hay SQL montado con texto; un perfil de solo lectura no puede crear gastos. | Revisión / `ERR_AUTH_401` |
| CP-23 | RNF-03 | Probar con TalkBack, NVDA y solo teclado; contraste de 4.5:1 y botones de 48x48 dp. | Revisión manual |
| CP-24 | RNF-04 | Compilar y probar en Android 10 o superior y en dos PCs con Windows 10/11. | Revisión manual |
| CP-25 | RNF-05 | `flutter analyze` sin errores y todos los cambios entrando por PR a `develop`. | Revisión del historial |

## 4.12.4. Comprobación de huérfanos

- Los 10 RF tienen al menos una historia, un módulo, una operación en base de datos y dos casos de prueba.
- El único requisito sin tabla es RF-01, y es a propósito: la clave no se guarda en SQLite sino en `flutter_secure_storage`, como dicen los apartados `4.5.1` y `4.10`.
- Las 10 historias (HU-01 a HU-10) y las 8 reglas (RN-01 a RN-08) aparecen al menos una vez en la matriz.
- Las 6 tablas de `schema.sql` se usan en algún requisito. `grupo_miembros` aparece en RF-03 (alta de miembros), RF-06 (listado de miembros y saldos), RF-10 (copia completa) y RNF-02 (rol dentro del grupo).
- Los 25 casos de prueba tienen un requisito detrás, y los que prueban errores esperan uno de los códigos del apartado `4.6`.

## FUENTES UTILIZADAS

[1] Agencia Española de Protección de Datos, "Protección de datos por defecto," aepd.es, últ. mod. 5 ene. 2026. [En línea]. Disponible: https://www.aepd.es/derechos-y-deberes/cumple-tus-deberes/medidas-de-cumplimiento/proteccion-de-datos-por-defecto

[2] OWASP Foundation, "Desarrollo seguro," en *OWASP Developer Guide*. [En línea]. Disponible: https://devguide.owasp.org/es/02-foundations/02-secure-development/

[3] World Wide Web Consortium (W3C), "WCAG 2 de un vistazo," Web Accessibility Initiative (WAI). [En línea]. Disponible: https://www.w3.org/WAI/standards-guidelines/wcag/glance/es

[4] Dribba, "Accesibilidad en Flutter: guía técnica sobre Semantics, lectores de pantalla y cumplimiento WCAG (2026)," *Blog de Dribba*, 2026. [En línea]. Disponible: https://dribba.com/blog/accesibilidad-flutter-guia-tecnica-semantics-lectores-pantalla-wcag-2026

[5] Instituto Nacional de Ciberseguridad (INCIBE), "Contraseñas seguras," incibe.es. [En línea]. Disponible: https://www.incibe.es/ciudadania/tematicas/contrasenas-seguras

[6] Atlassian, "User stories with examples and a template," Atlassian. [En línea]. Disponible: https://www.atlassian.com/es/agile/project-management/user-stories

[7] Scrum Manager, "Criterios de aceptación," *Scrum Manager BoK*. [En línea]. Disponible: https://www.scrummanager.com/bok/index.php?title=Criterios_de_aceptaci%C3%B3n

[8] F. Rhaiel, "Historias de usuario y criterios de aceptación: guía," *Coderhouse*. [En línea]. Disponible: https://www.coderhouse.com/es/coderlibrary/como-escribir-historias-de-usuario-criterios-de-aceptacion

[9] Paradigma Digital, "Diseño de soluciones de arquitectura: anatomía del modelo de solución," *Paradigma Digital*. [En línea]. Disponible: https://www.paradigmadigital.com/dev/diseno-soluciones-arquitectura-anatomia-modelo-solucion/

[10] Miro, "¿Qué es el modelo C4?," *Miro*. [En línea]. Disponible: https://miro.com/es/diagrama/que-es-modelo-c4/

[11] Archyl, "Guía completa del Diagrama de Contenedores C4," *Archyl*. [En línea]. Disponible: https://www.archyl.com/es/blog/c4-container-diagram-guide

[12] Agencia Española de Protección de Datos, "¿Qué es el derecho de supresión («derecho al olvido»)?," aepd.es. [En línea]. Disponible: https://www.aepd.es/es/preguntas-frecuentes/1-tus-derechos/FAQ-0111-que-es-el-derecho-de-supresion-derecho-al-olvido

[13] OWASP Foundation, "Secrets Management Cheat Sheet," *OWASP Cheat Sheet Series*. [En línea]. Disponible: https://cheatsheetseries.owasp.org/cheatsheets/Secrets_Management_Cheat_Sheet.html

[14] Instituto Nacional de Ciberseguridad (INCIBE), Oficina de Seguridad del Internauta, "Una copia de seguridad a tiempo puede evitar un desastre," incibe.es, 5 jun. 2023. [En línea]. Disponible: https://www.incibe.es/ciudadania/blog/una-copia-de-seguridad-tiempo-puede-evitar-un-desastre

[15] Campus Cámara Comercio Sevilla, *Statement of Work (SOW) Sprint 4: Análisis de requisitos y diseño de la solución*, 2.º DAM, 2026.

[16] José Rodríguez Masa, "Matriz MOSCOW: Prioriza funcionalidades de Producto," Thiga Media. [En línea]. Disponible: https://www.media.thiga.co/es/glosario/matriz-moscow-descarga

[17] officedocspr5, "Crear un diagrama de casos de uso UML | Microsoft Support," Microsoft. [En línea]. Disponible: https://support.microsoft.com/es-es/visio/create-a-uml-use-case-diagram

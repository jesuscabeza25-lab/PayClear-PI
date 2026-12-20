# Memoria del Proyecto Intermodular: PayClear
 
* Asignatura: Proyecto Intermodular
* Curso: 2º Desarrollo de Aplicaciones Multiplataforma (DAM)
 
## Coevaluación Sprint 4
 
| Integrante | Nota (%) |
| :--- | :--- |
| Guillermo Eugui | % |
| Jesús Cabeza | % |
| JoseLuís Segura | % |
 
---
 
# 1. ANÁLISIS DE REQUISITOS

En esta fase pasamos PayClear a una app multiplataforma en **Flutter (Android y Windows)** con base de datos local **SQLite 3**. Mantenemos la idea base de los sprints anteriores: que funcione 100 % sin internet, sin registro ni correo electrónico obligatorio y sin límites diarios de gastos.

## 1.1. Identificación de usuarios y perfiles

Como PayClear trabaja en modo local y no conecta con servidores ni APIs externas, no incluimos actores de sistema (`SYS-01`). Los tres perfiles humanos siguientes representan **niveles funcionales de uso en local** sobre el mismo dispositivo (no cuentas remotas ni un sistema RBAC con inicio de sesión independiente, ya que el acceso se protege con un único PIN local):

| ID Perfil | Nombre del Perfil / Actor | Tipo | Descripción y Objetivos Principales | Nivel de Privilegios / Alcance |
| :--- | :--- | :--- | :--- | :--- |
| **USR-01** | Invitado / Usuario local | Humano | Desbloquea la bóveda local para consultar saldos, filtrar el historial de gastos y ver qué pagos toca hacer. | Solo lectura de grupos, historial y plan de liquidación; acceso y bloqueo de bóveda. |
| **USR-02** | Miembro de grupo (Tesorero) | Humano | Crea grupos de piso o viaje, añade gente por alias, apunta gastos en segundos, reparte tickets y marca deudas como pagadas. | Lectura y escritura sobre grupos, participantes, gastos y liquidaciones. |
| **USR-03** | Administrador / Gestor marca blanca | Humano | Lleva varios grupos a la vez, archiva los que ya están a cero, revisa históricos y mueve copias de seguridad entre equipos. | Control total en local: CRUD completo, cierre de grupos, backups JSON y ajuste de clave. |

---

## 1.2. Requisitos funcionales

| ID | Módulo / Área | Descripción del Requisito Funcional | Perfil(es) | Criterio de Verificación |
| :--- | :--- | :--- | :--- | :--- |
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

---

## 1.3. Requisitos no funcionales

| ID | Categoría | Descripción del Requisito No Funcional | Métrica / Umbral Objetivo | Método de Comprobación |
| :--- | :--- | :--- | :--- | :--- |
| **RNF-01** | Rendimiento | La app en Flutter debe arrancar rápido, moverse fluida al hacer scroll y calcular saldos sin trabar la pantalla. | Arranque <= 2 s; 60 fps constantes (<= 16,6 ms/frame); consultas SQLite < 200 ms. | Flutter DevTools (modo Profile) y tiempos de consulta con 1.000 gastos. |
| **RNF-02** | Seguridad | Funcionamiento 100 % offline, claves hasheadas con salt en almacén seguro y consultas SQL parametrizadas. | Hash Argon2id o PBKDF2 con salt; 0 secretos en el `.db` ni en backups JSON. | Revisión de código, inspección del fichero SQLite y del JSON exportado. |
| **RNF-03** | Usabilidad y Accesibilidad | Interfaz clara y usable para todo el mundo, sin depender solo del color y compatible con lectores de pantalla. | WCAG 2.1 AA; contraste >= 4.5:1; botones >= 48x48 dp; texto escalable al 200 %. | Pruebas con TalkBack (Android), NVDA y teclado (Windows) y medidor de contraste. |
| **RNF-04** | Compatibilidad | Una sola base de código Flutter adaptada a pantalla de móvil y de ordenador, sin rutas locales fijas. | Android 10 (API 29) o superior y Windows 10/11 (64 bits). | Compilación y prueba manual en móvil/emulador Android y dos PCs Windows. |
| **RNF-05** | Mantenibilidad | Código ordenado en capas, modelo de gasto unificado (sin duplicados del Sprint 3) y cambios siempre revisados. | 100 % de cambios por Pull Request a `develop`; 0 errores en `flutter analyze`. | Historial de PRs en GitHub, `flutter analyze` y tests unitarios (`flutter test`). |

---

## 1.4. Reglas de negocio

| ID | Nombre de la Regla | Descripción Exacta de la Restricción / Política | Requisitos Asociados |
| :--- | :--- | :--- | :--- |
| **RN-01** | Clave de bóveda local | El PIN o contraseña debe tener al menos 4 caracteres y nunca se guarda ni exporta en texto plano. | RF-01 |
| **RN-02** | Grupos únicos y cierre bloqueado | No puede haber dos grupos activos con el mismo nombre y no se puede cerrar un grupo (`activo = 0`) si alguien sigue debiendo o cobrando al menos 0,01 €. | RF-02 |
| **RN-03** | Alias únicos y borrado lógico | No se repiten alias activos dentro de un grupo. Si una persona ya tiene gastos o pagos, no se borra de la tabla: se desactiva (`activo = 0`) para conservar el historial. | RF-03 |
| **RN-04** | Cálculo exacto en céntimos | Todo va en euros y se guarda en céntimos enteros (`INTEGER`) para evitar fallos de decimales. El importe debe ser > 0, el concepto no puede ir vacío y la categoría sale de una lista cerrada (`ALIMENTACION`, `TRANSPORTE`, `ALOJAMIENTO`, `OCIO`, `SUMINISTROS`, `GENERAL`). | RF-04, RF-05, RF-06 |
| **RN-05** | Cuadre del ticket y céntimo sobrante | La suma de las cuotas siempre tiene que ser igual al total del gasto. Si un reparto igual no da exacto (ej. 10 € entre 3), los céntimos sobrantes se reparten de uno en uno siguiendo un orden fijo (empezando por el pagador si entra en el reparto). | RF-04, RF-05, RF-07, RF-10 |
| **RN-06** | Cambios en bloque y confirmación | Crear, editar o borrar un gasto con sus cuotas, así como registrar o deshacer una liquidación, va en una misma transacción SQLite: si algo falla, se deshace todo. Antes de borrar siempre sale un aviso con *Cancelar* marcado por defecto. | RF-04, RF-07, RF-09 |
| **RN-07** | Balance a cero y límite de pagos | La suma de todos los saldos del grupo siempre da 0,00 €. El algoritmo voraz nunca devuelve más de `n - 1` transferencias ni pagos de 0 €. | RF-08, RF-09 |
| **RN-08** | Validación previa del JSON | Los backups nunca llevan la clave de la bóveda. Antes de importar un `.json`, se comprueba que tenga el formato correcto y que los gastos cuadren; si hay un error, se cancela sin tocar la BD. | RF-10 |

---


## 4.4. Historias de usuario (INVEST + Gherkin)

Las siguientes diez historias traducen los Requisitos Funcionales (`RF-01` a `RF-10`) desde el punto de vista de quien usa **PayClear**, sin detalles internos de implementación. Los perfiles indicados (`USR-01` a `USR-03`) corresponden a los niveles funcionales de uso en local definidos en el apartado `1.1`, sin cuentas remotas ni inicio de sesión independiente. Todas las historias cumplen los criterios **INVEST** (independientes, negociables, valiosas, estimables, pequeñas y comprobables) e incluyen criterios de aceptación en formato Gherkin.

### HU-01: Bloqueo de acceso con PIN o contraseña
Como usuario local (`USR-01` a `USR-03`), quiero proteger la aplicación con un PIN o clave en mi dispositivo para que nadie consulte las cuentas de mis grupos sin permiso.

- **Escenario 1 (Camino feliz):** Dado que tengo una clave configurada y la aplicación pide acceso, cuando escribo mi PIN correcto y pulso entrar, entonces se desbloquea y muestra mis grupos.
- **Escenario 2 (Error / Borde):** Dado que estoy en la pantalla de acceso, cuando introduzco una contraseña incorrecta o intento crear una de menos de 4 caracteres, entonces la aplicación mantiene el bloqueo y me avisa del fallo.
- **Requisitos:** `RF-01`, `RN-01`, `RNF-02`.

### HU-02: Crear y cerrar grupos independientes
Como miembro (`USR-02`) o administrador (`USR-03`), quiero crear un grupo separado para cada piso, cena o viaje para no mezclar gastos ni saldos.

- **Escenario 1 (Camino feliz):** Dado que estoy en la pantalla principal, cuando creo el grupo "Piso Nervión", entonces aparece en mi listado como activo.
- **Escenario 2 (Error / Borde):** Dado que dejo el nombre vacío al crear un grupo, o intento cerrar uno donde todavía quedan deudas sin saldar, cuando confirmo, entonces la aplicación frena la acción y me explica el motivo.
- **Requisitos:** `RF-02`, `RN-02`, `RNF-01`.

### HU-03: Gestionar participantes por alias
Como miembro (`USR-02`), quiero apuntar a mis compañeros solo con un apodo para empezar a dividir gastos rápido y sin registros previos.

- **Escenario 1 (Camino feliz):** Dado que estoy dentro de un grupo activo, cuando añado el alias "Luis", entonces aparece en la lista de miembros con saldo inicial de 0,00 €.
- **Escenario 2 (Error / Borde):** Dado que intento guardar un alias vacío o repetido en el mismo grupo, o quiero dar de baja a alguien que ya tiene gastos anteriores, cuando confirmo, entonces la aplicación rechaza vacíos o duplicados y, en caso de baja, oculta al miembro para nuevos gastos sin borrar su historial.
- **Requisitos:** `RF-03`, `RN-03`, `RNF-01`.

### HU-04: Registrar gastos a partes iguales
Como miembro (`USR-02`), quiero apuntar un gasto dividido a partes iguales para repartir compras cotidianas sin sacar la calculadora.

- **Escenario 1 (Camino feliz):** Dado que el grupo tiene 3 miembros activos, cuando registro "Compra súper" de 10,00 € en categoría *Alimentación* a partes iguales, entonces el total se reparte al céntimo (3,34 €, 3,33 € y 3,33 €) y los balances se actualizan al momento.
- **Escenario 2 (Error / Borde):** Dado que estoy rellenando un gasto, cuando pongo un importe de 0,00 € o negativo, o dejo el concepto vacío, entonces la aplicación señala el error y no guarda el movimiento.
- **Requisitos:** `RF-04`, `RN-04`, `RN-05`, `RN-06`, `RNF-01`.

### HU-05: Repartir un gasto con importes personalizados
Como miembro (`USR-02`), quiero escribir cuánto corresponde a cada persona dentro de un mismo gasto para cuadrar cenas o tickets desiguales.

- **Escenario 1 (Camino feliz):** Dado que apunto una cena de 30,00 € en reparto manual, cuando asigno 18,50 € a una persona y 11,50 € a otra, entonces el importe restante marca 0,00 € y puedo guardar el gasto.
- **Escenario 2 (Error / Borde):** Dado que el ticket suma 30,00 € y las cantidades asignadas suman 29,99 €, cuando intento guardar, entonces el botón sigue bloqueado y un aviso indica que falta 0,01 € por cuadrar.
- **Requisitos:** `RF-05`, `RN-04`, `RN-05`, `RNF-03`.

### HU-06: Consultar balances y filtrar el historial
Como usuario local (`USR-01`), quiero ver el saldo de cada miembro y filtrar los gastos para revisar rápido quién debe o recibe dinero.

- **Escenario 1 (Camino feliz):** Dado que el grupo tiene gastos en varias categorías y estados, cuando filtro por *Alimentación* y *Pendiente*, entonces solo aparecen esos movimientos y cada saldo muestra signo, color y etiqueta (*Acreedor*, *Deudor* o *Saldado*).
- **Escenario 2 (Error / Borde):** Dado que elijo una combinación de filtros sin coincidencias, cuando se actualiza el listado, entonces se muestra un aviso claro de que no hay resultados junto a un botón para limpiar filtros.
- **Requisitos:** `RF-06`, `RN-04`, `RNF-01`, `RNF-03`.

### HU-07: Editar y eliminar gastos existentes
Como miembro (`USR-02`), quiero modificar un gasto apuntado con error o eliminarlo tras confirmar para corregir despistes sin descuadrar las cuentas.

- **Escenario 1 (Camino feliz):** Dado que abro un gasto de 20,00 € y cambio su importe a 24,00 €, cuando guardo los cambios, entonces las cuotas y los saldos del grupo se recalculan automáticamente.
- **Escenario 2 (Error / Borde):** Dado que pulso eliminar en un gasto y aparece el aviso con "Cancelar" por defecto, cuando pulso "Cancelar", entonces el diálogo se cierra y tanto el gasto como los balances quedan intactos.
- **Requisitos:** `RF-07`, `RN-05`, `RN-06`, `RNF-03`.

### HU-08: Consultar el plan simplificado de pagos
Como usuario local (`USR-01`), quiero ver el menor número posible de transferencias para saldar el grupo sin hacer pagos cruzados innecesarios.

- **Escenario 1 (Camino feliz):** Dado que varios miembros tienen deudas cruzadas entre sí, cuando abro el plan de liquidación, entonces la aplicación muestra una lista directa de pagos (como máximo `n - 1` transferencias) que deja todas las cuentas a cero.
- **Escenario 2 (Error / Borde):** Dado que todos los miembros del grupo ya tienen saldo 0,00 €, cuando entro en el plan de liquidación, entonces no aparece ninguna transferencia de 0 € y un mensaje confirma que las cuentas están al día.
- **Requisitos:** `RF-08`, `RN-07`, `RNF-01`.

### HU-09: Marcar deudas como saldadas o deshacer el pago
Como miembro (`USR-02`), quiero marcar una transferencia como pagada cuando se liquida por Bizum o en mano, y revertirla si me equivoco, para saber qué queda pendiente.

- **Escenario 1 (Camino feliz):** Dado que el plan indica que Luis debe 15,00 € a Ana, cuando marco ese pago como saldado, entonces desaparece de pendientes y los balances de ambos se actualizan en 15,00 €.
- **Escenario 2 (Error / Borde):** Dado que marqué por error ese pago como saldado en un grupo activo, cuando pulso deshacer, entonces el pago vuelve a pendiente y los saldos regresan a su estado anterior.
- **Requisitos:** `RF-09`, `RN-06`, `RN-07`, `RNF-01`.

### HU-10: Exportar e importar copias de seguridad (JSON)
Como administrador (`USR-03`) o miembro (`USR-02`), quiero guardar una copia de mis grupos en un archivo externo y restaurarla en otro dispositivo para no perder mi historial si cambio de móvil o PC.

- **Escenario 1 (Camino feliz):** Dado que tengo grupos con gastos y liquidaciones, cuando exporto la copia de seguridad en JSON y la importo en otro dispositivo, entonces se restauran todos los datos con los mismos saldos al céntimo y sin incluir mi PIN ni clave de acceso.
- **Escenario 2 (Error / Borde):** Dado que selecciono un archivo dañado o con importes que no cuadran, cuando intento importarlo, entonces la aplicación rechaza el archivo con un mensaje claro y mantiene mis datos actuales sin cambios.
- **Requisitos:** `RF-10`, `RN-05`, `RN-08`, `RNF-02`, `RNF-04`.

---

## 1.6. Priorización de requisitos
 
*Pendiente (T-4.3).*
 
## 1.7. Matriz de trazabilidad de requisitos
 
*Pendiente (T-4.12).*
 
---
 
# 2. DISEÑO DE LA SOLUCIÓN
 
## 2.1. Visión general de la arquitectura
 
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
 
* **Nivel 1 (Contexto):**
 
![Diagrama C4 Nivel 1: Contexto](img/c4-nivel1-contexto.png)
 
* **Nivel 2 (Contenedores):**
 
![Diagrama C4 Nivel 2: Contenedores](img/c4-nivel2-contenedores.png)
 
## 2.2. Arquitectura software
 
### 2.2.1. Patrón arquitectónico utilizado
 
Se adopta una **arquitectura por capas desacoplada** con flujo unidireccional de dependencias:
 
`UI (Widgets) -> Gestión de estado / Controladores -> Servicios de dominio (Algoritmo Voraz) -> Repositorios -> Base de datos relacional (SQLite)`
 
Las capas superiores solo conocen la capa inmediatamente inferior y el núcleo de negocio (`models` y `services`) no depende ni de widgets de Flutter ni del motor SQLite.
 
Elegimos este patrón frente a alternativas más pesadas (como una *Clean Architecture* completa con decenas de *use cases* y *mappers* intermedios) por tres motivos prácticos ligados a nuestro equipo de 3 personas y la entrega antes de febrero:
 
- **Trabajo en paralelo sin conflictos:** cada miembro puede avanzar en una capa distinta (interfaz en `ui/`, lógica y tests en `services/`, consultas en `repositories/` y `data/`) sin pisarse los mismos archivos.
- **Pruebas unitarias rápidas:** al aislar el cálculo en céntimos y el algoritmo voraz en Dart puro, se prueban con `flutter test` en segundos sin levantar emuladores ni base de datos.
- **Portabilidad entre Android y Windows:** las diferencias de arranque de SQLite o selección de archivos quedan encapsuladas en las capas de infraestructura sin afectar a las pantallas ni a las reglas de negocio.
 
### 2.2.2. Componentes y módulos
 
| Módulo lógico | Responsabilidad única | Dependencias internas | Carpeta en el proyecto |
| :--- | :--- | :--- | :--- |
| **Presentación (UI)** | Pintar pantallas adaptativas, formularios, tarjetas y diálogos accesibles sin lógica de cálculo. | Controladores, Modelos | `lib/ui/` (`screens/`, `widgets/`) |
| **Controladores / Estado** | Recibir acciones del usuario, gestionar estados de carga/error y notificar cambios a la interfaz. | Servicios, Modelos | `lib/controllers/` |
| **Servicios de dominio** | Aplicar reglas de negocio, reparto exacto en céntimos, algoritmo voraz de liquidación y validación/exportación JSON. | Repositorios, Modelos, Seguridad | `lib/services/` |
| **Modelos de dominio** | Definir las entidades inmutables unificadas (`Grupo`, `Participante`, `Gasto`, `CuotaGasto`, `Liquidacion`). | Ninguna | `lib/models/` |
| **Repositorios** | Traducir operaciones de negocio a consultas SQL parametrizadas y transacciones atómicas. | Base de datos, Modelos | `lib/repositories/` |
| **Persistencia (SQLite)** | Inicializar el motor (`sqflite` / `sqflite_common_ffi`), crear tablas, índices y migraciones de esquema. | Ninguna | `lib/data/` |
| **Seguridad local** | Hashear y verificar el PIN de la bóveda contra el almacenamiento seguro del sistema operativo. | Ninguna | `lib/security/` |
 
### 2.2.3. Comunicación entre componentes
 
*Pendiente (T-4.6).*
 
## 2.3. Diseño de la base de datos
 
*Pendiente (T-4.7, T-4.8 y T-4.9).*
 
## 2.4. Diseño de seguridad
 
### 2.4.1. Autenticación y autorización
 
*Pendiente (T-4.10).*

 ---
 
### 2.4.2. Protección de datos
 
#### Minimización de datos (RGPD / LOPDGDD)
 
Para repartir un gasto solo hace falta saber quién ha pagado, cuánto y entre quiénes se divide, así que PayClear no pide nada más. La AEPD indica que una aplicación debe tratar solo los datos necesarios y que esto tiene que venir configurado por defecto, sin que el usuario tenga que cambiar nada [1].
 
Todos los datos se guardan en una base de datos SQLite 3 dentro del propio dispositivo, con el esquema de `/database/schema.sql`. No hay cuentas de usuario ni servidor: nada sale del móvil o del ordenador.
 
| Dato | ¿Se guarda? | Dónde y por qué |
| :--- | :--- | :--- |
| Nombre o apodo de cada persona | Sí | `participantes.nombre` y `grupo_miembros.alias`. Sirve para saber quién paga y quién debe. Basta con un apodo. |
| Correo electrónico | Opcional | `participantes.email` admite valores nulos. La app no lo pide en ningún momento y ningún requisito lo usa. |
| Concepto, importe, fecha y categoría del gasto | Sí | `gastos` y `cuotas_gasto`. Con esto se calculan los saldos. |
| Grupo al que pertenece cada persona | Sí | `grupo_miembros`. Evita que se mezclen las cuentas de grupos distintos. |
| PIN de acceso | Solo su hash | No va en SQLite. Se guarda el hash en `flutter_secure_storage`, el almacén seguro del sistema operativo (apartado 2.4.1). |
| DNI, teléfono, dirección, cuenta bancaria o ubicación | No | No hacen falta para repartir gastos, así que no se piden. |
 
#### Retención y borrado
 
Los datos de un grupo se conservan mientras el grupo se siga usando, porque sin ellos no se pueden calcular los saldos. Cada tipo de dato se borra de una forma distinta, según lo que permite `schema.sql`:
 
- **Gastos.** Al borrar un gasto se elimina de verdad de la tabla `gastos`, y sus cuotas se borran solas por el `ON DELETE CASCADE` de `cuotas_gasto`. Los saldos se recalculan sin ese gasto, así que siguen cuadrando. Antes de borrar siempre sale un aviso de confirmación (RN-06).
- **Participantes con historial.** No se borran de la tabla: se marcan con `activo = 0` (borrado lógico, RN-03). Dejan de aparecer para gastos nuevos, pero sus gastos y pagos anteriores se mantienen para que las cuentas de los demás cuadren.
- **Grupos.** En `schema.sql`, `gastos.id_grupo` y `liquidaciones.id_grupo` llevan `ON DELETE RESTRICT`, así que SQLite no deja borrar un grupo que ya tenga gastos o liquidaciones. Un grupo con movimientos se cierra cuando todos los saldos están a 0,00 € (RN-02), y se conserva su historial. Solo se puede borrar entero un grupo vacío, sin gastos ni liquidaciones.
 
Si una persona pide que se borren sus datos, tiene derecho a ello cuando ya no son necesarios para el fin con el que se recogieron [12]. En ese caso se cambia su nombre por "Participante eliminado", se vacía su email si lo tenía y se marca con `activo = 0`. Lo que pagó o debía se queda en el historial, pero sin nada que la identifique.
 
#### Gestión de secretos del proyecto
 
Las claves que pueda necesitar el proyecto van en un fichero `.env` que está en el `.gitignore`, de modo que nunca se sube a GitHub. En el repositorio solo está `.env.example`, que tiene los nombres de las variables pero ningún valor real. OWASP señala que muchas organizaciones tienen secretos escritos directamente en el código y recomienda detectarlos antes de hacer commit, porque una vez entran en el historial de Git es difícil quitarlos [13].
 
En el dispositivo, el único dato sensible es el hash del PIN, y no se guarda en la base de datos sino en `flutter_secure_storage` (apartado 2.4.1). Así, aunque alguien copie el fichero SQLite, no tiene la clave de acceso.
 
#### Copias de seguridad y recuperación
 
Como los datos están solo en el dispositivo, si este se rompe o se pierde se pierden también las cuentas. INCIBE recuerda que la información de un dispositivo se puede perder por una avería, un robo o un malware [14]. Por eso PayClear tiene dos tipos de copia:
 
| Copia | Cuándo se hace | Cómo se recupera |
| :--- | :--- | :--- |
| Exportación a JSON | Cuando el usuario quiere, desde la app. | Se importa el fichero desde la app. Antes se comprueba que tiene el formato correcto y que los importes cuadran (RN-08). Si falla, sale un aviso y la base de datos no se toca. |
| Copia automática `.bak` | Antes de importar un JSON y antes de cualquier cambio grande. Se guardan las 3 últimas. | Si algo sale mal, la app vuelve a la última copia. |
 
El JSON exportado nunca incluye el PIN ni su hash, tal y como pide HU-10. Sí lleva los nombres y los gastos del grupo, así que al exportarlo la app avisa de que conviene guardarlo en un sitio seguro y no compartirlo.
 
### 2.4.3. Gestión de errores y validaciones
 
*Pendiente (T-4.10).*
 
## 2.5. Diseño de integraciones y APIs externas
 
La plantilla del SOW [15] está pensada para aplicaciones que se conectan a servicios externos. El MVP de PayClear no se conecta a ninguno, y es una decisión de diseño por tres motivos:
 
1. **Gratuidad.** Las pasarelas de pago y las APIs de cambio de divisas suelen tener coste o límites de uso.
2. **Privacidad.** Sin conexiones externas, los datos del grupo no salen del dispositivo.
3. **Alcance.** Los pagos con Bizum o banco y el uso de varias divisas quedaron fuera en la priorización del apartado 1.6. PayClear calcula quién debe a quién, y cada persona hace la transferencia por su cuenta.
 
| Servicio externo | Uso | Protocolo | Límites | Comportamiento si falla |
| :--- | :--- | :--- | :--- | :--- |
| Ninguno en el MVP | No aplica | No aplica | No aplica | No aplica |
 
Si en el futuro se añadiera alguna integración opcional, por ejemplo una API de cambio de divisas para viajes, se seguirían estas normas:
 
- La conexión iría siempre por HTTPS.
- La clave del servicio estaría en el `.env`, nunca escrita en el código.
- Si el servicio tarda más de 5 segundos en responder, se cancela la petición.
- Si falla, la app sigue funcionando sin conexión: usa el último tipo de cambio guardado o trabaja solo en euros, y avisa al usuario.
 
Aunque algún día se añadiera algo relacionado con pagos, PayClear seguiría sin mover dinero. Como mucho, registraría que un pago ya se ha hecho.
 
---
 
# 3. GESTIÓN OPERATIVA Y CRITERIOS DE ACEPTACIÓN DEL SPRINT 4
 
## Matriz RACI
 
| Tarea | Guillermo (PO) | Guillermo (SM) | Jesús (Backend) | José Luis (QA) |
|---|---|---|---|---|
| Requisitos, reglas y prioridades | A | C | C | I |
| Historias de usuario y casos de uso | R | C | I | C |
| Arquitectura | C | R | R | C |
| Base de datos | I | C | R | C |
| Seguridad e integraciones | I | C | R | A |
| Trazabilidad, revisión y cierre | C | R | I | R |
 
R: lo hace · A: da el visto bueno · C: se le pregunta · I: se le informa.
 
## Adaptación a 3 integrantes
 
El SOW tiene cuatro roles y somos tres, así que Guillermo hace de Product Owner y de Scrum Master. Hemos dejado las cuatro columnas para que se vea qué le toca a cada rol.
 
---

## 4.3 Priorización MoSCoW y Diagrama de Casos de Uso UML

Con los requisitos ya cerrados, se concreta qué entra en el MVP de PayClear, qué queda fuera para evitar el *scope creep* y cómo interactúa cada actor en el diagrama de casos de uso UML.

### 4.3.1 Tabla MoSCoW (Alcance del MVP)

Siguiendo la matriz de priorización MoSCoW (Thiga), los requisitos se reparten en cuatro categorías:
* **Must Have (Obligatorio):** imprescindibles para el MVP; sin ellos la aplicación no cumple su función básica.
* **Should Have (Debería tener):** importantes y muy útiles, aunque el sistema puede funcionar sin ellas.
* **Could Have (Podría tener):** mejoras secundarias que solo se abordan si sobran tiempo y recursos.
* **Won't Have (No tendrá):** requisitos que se dejan fuera a propósito para acotar el alcance.

| ID | Requisito / Historia de Usuario | Categoría MoSCoW | Valor (1–5) | Esfuerzo (1–5) | Sprint objetivo | Justificación realista |
| :--- | :--- | :--- | :---: | :---: | :---: | :--- |
| **RF-01** | Gestión de grupos y participantes (`Piso compartido`, etc.) | **Must Have** | 5 | 2 | Sprint 1 | Sin grupos ni participantes no se pueden registrar ni repartir gastos. |
| **RF-02** | Registro, edición y borrado de gastos con categoría y estado (`Pendiente` / `Saldado`) | **Must Have** | 5 | 3 | Sprint 1–2 | Es el núcleo de la aplicación; sin gestión de gastos el MVP no tiene sentido. |
| **RF-03** | Cálculo de balances y deudas exactas con `BigDecimal` | **Must Have** | 5 | 3 | Sprint 2 | Evita errores de redondeo en los importes y asegura repartos exactos. |
| **RF-04** | Persistencia local y respaldo JSON (`backup_gastos_ejemplo.json`) | **Must Have** | 4 | 2 | Sprint 2 | Permite conservar los datos sin depender de servidores externos. |
| **RF-05** | Módulo de informes PDF con JasperReports, filtros dinámicos (`$P{...}`) y doble fuente (`JRBeanCollectionDataSource` / `JsonDataSource`) | **Must Have** | 5 | 4 | Sprint 3–4 | Entregable central de la arquitectura multimódulo. |
| **RF-06** | Gráfico estadístico agregado por categorías (`ResumenCategoriaDTO` + JFreeChart) | **Should Have** | 4 | 3 | Sprint 4 | Mejora la lectura de los resultados en la banda `Summary` y aprovecha dependencias que ya trae JasperReports. |
| **RF-07** | Ejecución asíncrona con `SwingWorker` (`EjecutorAsincrono`) | **Should Have** | 4 | 2 | Sprint 3 | Evita bloquear el hilo EDT de Swing mientras se generan o exportan los PDF. |
| **RF-08** | Control visual de errores y banda `No Data` | **Should Have** | 3 | 1 | Sprint 4 | Evita hojas en blanco o excepciones visibles cuando un filtro devuelve 0 resultados. |
| **RF-09** | Autocompletado / sugerencia difusa (Levenshtein) en categorías | **Could Have** | 2 | 2 | Backlog | Útil para evitar erratas como `"Comid"`, aunque en el MVP ya se controla con selectores cerrados (`JComboBox`). |
| **RF-10** | Personalización avanzada de etiquetas en JFreeChart (redondeo compensado y ceros finales en leyenda) | **Could Have** | 2 | 1 | Backlog | Mejora estética detectada en QA (`4.3.3`); no afecta al cálculo real en `BigDecimal`. |
| **RF-11** | Pasarelas de pago bancarias / integración con Bizum | **Won't Have** | 1 | 5 | Fuera de alcance | Se descarta por coste, plazo y complejidad legal y bancaria, para no desbordar el alcance del MVP. |
| **RF-12** | Soporte multimoneda con APIs externas de cambio en tiempo real | **Won't Have** | 1 | 4 | Fuera de alcance | PayClear está pensado para funcionar 100 % en local y sin conexión; añadir APIs externas va contra ese enfoque. |

### 4.3.2 Diagrama de Casos de Uso UML

A partir de las directrices de Microsoft Support para diagramas UML, el siguiente diagrama recoge el comportamiento esperado de PayClear y separa lo que pertenece al sistema de lo que queda fuera.

![Diagrama casos_uso_payclear](img/casos_uso_payclear.png)


* **Límite del sistema (Subsistema):** `PayClear (Sistema de Gestión de Gastos)`.
* **Actores:**
  * `USR-01` (Usuario / Miembro): gestiona grupos y participantes, registra gastos, consulta balances, genera informes filtrados y exporta a PDF.
  * `USR-02` (QA / Admin Local): carga respaldos JSON externos (`JsonDataSource`) y valida la exportación a PDF.
* **Relaciones `<<include>>` (comportamiento obligatorio):**
  * `Generar informe filtrado` `<<include>>` `Normalizar parámetros ($P{...})`
  * `Generar informe filtrado` `<<include>>` `Agrupar categorías (ResumenCategoriaDTO)`
* **Relaciones `<<extend>>` (comportamiento opcional o condicional):**
  * `Mostrar banda No Data (0 resultados)` `<<extend>>` `Generar informe filtrado`
  * `Cargar respaldo JSON (JsonDataSource)` `<<extend>>` `Generar informe filtrado`

## Fuentes utilizadas

José Rodríguez Masa, “Matriz MOSCOW: Prioriza funcionalidades de Producto.”
[https://www.media.thiga.co/es/glosario/matriz-moscow-descarga](https://www.media.thiga.co/es/glosario/matriz-moscow-descarga)

officedocspr5, “Crear un diagrama de casos de uso UML | Microsoft Support.”
[https://support.microsoft.com/es-es/visio/create-a-uml-use-case-diagram](https://support.microsoft.com/es-es/visio/create-a-uml-use-case-diagram)

---
 
# REFERENCIAS
 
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
 

# Memoria del Proyecto Intermodular: PayClear

* Asignatura: Proyecto Intermodular
* Curso: 2º Desarrollo de Aplicaciones Multiplataforma (DAM)
COEVALUACIÓN SPRINT 4:



| Integrante | Nota (%) |
| :--- | :--- |
| Guillermo Eugui | % |
| Jesús Cabeza | % | 
| JoseLuís Segura | % |

## Gestión operativa y criterios de aceptación del Sprint 4

### Matriz RACI

| Tarea | Guillermo (PO) | Guillermo (SM) | Jesús (Backend) | José Luis (QA) |
|---|---|---|---|---|
| Requisitos, reglas y prioridades | A | C | C | I |
| Historias de usuario y casos de uso | R | C | I | C |
| Arquitectura | C | R | R | C |
| Base de datos | I | C | R | C |
| Seguridad e integraciones | I | C | R | A |
| Trazabilidad, revisión y cierre | C | R | I | R |

R: lo hace · A: da el visto bueno · C: se le pregunta · I: se le informa.

### Adaptación a 3 integrantes

El SOW tiene cuatro roles y somos tres, así que Guillermo hace de Product Owner y de Scrum Master. Hemos dejado las cuatro columnas para que se vea qué le toca a cada rol.

# 2. ANÁLISIS DE REQUISITOS

En esta fase pasamos PayClear a una app multiplataforma en **Flutter (Android y Windows)** con base de datos local **SQLite**. Mantenemos la idea base de los sprints anteriores: que funcione 100 % sin internet, sin pedir correo electrónico y sin límites diarios de gastos.

## 2.1. Identificación de usuarios y perfiles

Como PayClear trabaja en modo local y no conecta con servidores ni APIs externas, no incluimos actores de sistema (`SYS-01`). Todo gira en torno a tres perfiles humanos que cubren desde quien solo entra a mirar cuentas hasta quien administra varios grupos:

| ID Perfil | Nombre del Perfil / Actor | Tipo | Descripción y Objetivos Principales | Nivel de Privilegios / Alcance |
| :--- | :--- | :--- | :--- | :--- |
| **USR-01** | Invitado / Usuario local | Humano | Desbloquea la bóveda local para consultar saldos, filtrar el historial de gastos y ver qué pagos toca hacer. | Solo lectura de grupos, historial y plan de liquidación; acceso y bloqueo de bóveda. |
| **USR-02** | Miembro de grupo (Tesorero) | Humano | Crea grupos de piso o viaje, añade gente por alias, apunta gastos en segundos, reparte tickets y marca deudas como pagadas. | Lectura y escritura sobre grupos, participantes, gastos y liquidaciones. |
| **USR-03** | Administrador / Gestor marca blanca | Humano | Lleva varios grupos a la vez, archiva los que ya están a cero, revisa históricos y mueve copias de seguridad entre equipos. | Control total en local: CRUD completo, cierre de grupos, backups JSON y ajuste de clave. |

---

## 2.2. Requisitos funcionales

| ID | Módulo / Área | Descripción del Requisito Funcional | Perfil(es) | Criterio de Verificación |
| :--- | :--- | :--- | :--- | :--- |
| **RF-01** | Acceso | Configurar, cambiar y comprobar un PIN o contraseña local para abrir o bloquear la bóveda sin pedir email. | USR-01, USR-02, USR-03 | La clave se guarda hasheada en local y al bloquear no quedan datos accesibles. |
| **RF-02** | Grupos | Crear, listar, abrir, renombrar y cerrar grupos de gastos sin tope de cantidad. | USR-02, USR-03 | El grupo se guarda en SQLite y aparece en el listado en menos de 1 segundo. |
| **RF-03** | Participantes | Añadir, editar y dar de baja lógica a personas dentro de un grupo usando solo un alias. | USR-02, USR-03 | El participante arranca en 0,00 € y se bloquean alias repetidos en el mismo grupo. |
| **RF-04** | Gastos | Registrar gastos sin límite diario indicando concepto, importe en euros, pagador, fecha, categoría y reparto a partes iguales. | USR-02, USR-03 | Se guardan el gasto y sus cuotas en SQLite y se actualizan los saldos al momento. |
| **RF-05** | Reparto | Dividir un gasto con importes manuales por persona usando una calculadora rápida dentro del formulario. | USR-02, USR-03 | El botón de guardar sigue bloqueado hasta que la suma de cuotas cuadra con el ticket. |
| **RF-06** | Balances | Mostrar cada saldo con color, signo y texto (*Acreedor*, *Deudor* o *Saldado*) y filtrar el historial por persona, categoría o estado. | USR-01, USR-02, USR-03 | El listado filtra al instante y enseña un aviso con botón de reinicio si no hay resultados. |
| **RF-07** | Gastos | Editar cualquier campo de un gasto o borrarlo tras una ventana de confirmación. | USR-02, USR-03 | Los cambios recalculan los saldos y al cancelar el borrado no se toca nada en BD. |
| **RF-08** | Liquidación | Calcular el plan mínimo de pagos entre compañeros mediante un algoritmo voraz. | USR-01, USR-02, USR-03 | Muestra transferencias claras ("X paga Y € a Z") sin superar n - 1 movimientos. |
| **RF-09** | Liquidación | Marcar una deuda o gasto como *Saldado* y permitir volver a *Pendiente* si hubo un error. | USR-02, USR-03 | El pago queda guardado en BD y el saldo neto de los implicados se actualiza al instante. |
| **RF-10** | Backups | Exportar grupos completos a un archivo `.json` UTF-8 e importarlos en el mismo u otro dispositivo. | USR-02, USR-03 | Al importar un JSON válido se restauran exactamente los mismos saldos; si viene corrupto, se rechaza. |

---

## 2.3. Requisitos no funcionales

| ID | Categoría | Descripción del Requisito No Funcional | Métrica / Umbral Objetivo | Método de Comprobación |
| :--- | :--- | :--- | :--- | :--- |
| **RNF-01** | Rendimiento | La app en Flutter debe arrancar rápido, moverse fluida al hacer scroll y calcular saldos sin trabar la pantalla. | Arranque <= 2 s; 60 fps constantes (<= 16,6 ms/frame); consultas SQLite < 200 ms. | Flutter DevTools (modo Profile) y tiempos de consulta con 1.000 gastos. |
| **RNF-02** | Seguridad | Funcionamiento 100 % offline, claves hasheadas con salt en almacén seguro y consultas SQL parametrizadas. | Hash Argon2id o PBKDF2 con salt; 0 secretos en el `.db` ni en backups JSON. | Revisión de código, inspección del fichero SQLite y del JSON exportado. |
| **RNF-03** | Usabilidad y Accesibilidad | Interfaz clara y usable para todo el mundo, sin depender solo del color y compatible con lectores de pantalla. | WCAG 2.1 AA; contraste >= 4.5:1; botones >= 48x48 dp; texto escalable al 200 %. | Pruebas con TalkBack (Android), NVDA y teclado (Windows) y medidor de contraste. |
| **RNF-04** | Compatibilidad | Una sola base de código Flutter adaptada a pantalla de móvil y de ordenador, sin rutas locales fijas. | Android 10 (API 29) o superior y Windows 10/11 (64 bits). | Compilación y prueba manual en móvil/emulador Android y dos PCs Windows. |
| **RNF-05** | Mantenibilidad | Código ordenado en capas, modelo de gasto unificado (sin duplicados del Sprint 3) y cambios siempre revisados. | 100 % de cambios por Pull Request a `develop`; 0 errores en `flutter analyze`. | Historial de PRs en GitHub, `flutter analyze` y tests unitarios (`flutter test`). |

---

## 2.4. Reglas de negocio

| ID | Nombre de la Regla | Descripción Exacta de la Restricción / Política | Requisitos Asociados |
| :--- | :--- | :--- | :--- |
| **RN-01** | Clave de bóveda local | El PIN o contraseña debe tener al menos 4 caracteres y nunca se guarda ni exporta en texto plano. | RF-01 |
| **RN-02** | Grupos únicos y cierre bloqueado | No puede haber dos grupos activos con el mismo nombre y no se puede cerrar un grupo si alguien sigue debiendo o cobrando al menos 0,01 €. | RF-02 |
| **RN-03** | Alias únicos y borrado lógico | No se repiten alias activos dentro de un grupo. Si una persona ya tiene gastos o pagos, no se borra de la tabla: se desactiva (`activo = false`) para conservar el historial. | RF-03 |
| **RN-04** | Cálculo exacto en céntimos | Todo va en euros y se guarda en céntimos enteros (`INTEGER`) para evitar fallos de decimales. El importe debe ser > 0, el concepto no puede ir vacío y la categoría sale de una lista cerrada (`GENERAL`, `COMIDA`, `TRANSPORTE`, `CASA`, `OCIO`). | RF-04, RF-06 |
| **RN-05** | Cuadre del ticket y céntimo sobrante | La suma de las cuotas siempre tiene que ser igual al total del gasto. Si un reparto igual no da exacto (ej. 10 € entre 3), los céntimos sobrantes se reparten de uno en uno siguiendo un orden fijo (empezando por el pagador si entra en el reparto). | RF-04, RF-05 |
| **RN-06** | Cambios en bloque y confirmación | Crear, editar o borrar un gasto y sus cuotas va en una misma transacción SQLite: si algo falla, se deshace todo. Antes de borrar siempre sale un aviso con *Cancelar* marcado por defecto. | RF-04, RF-07 |
| **RN-07** | Balance a cero y límite de pagos | La suma de todos los saldos del grupo siempre da 0,00 €. El algoritmo voraz nunca devuelve más de `n - 1` transferencias ni pagos de 0 €. | RF-08, RF-09 |
| **RN-08** | Validación previa del JSON | Los backups nunca llevan la clave de la bóveda. Antes de importar un `.json`, se comprueba que tenga el formato correcto y que los gastos cuadren; si hay un error, se cancela sin tocar la BD. | RF-10 |

---

## Referencias

- **Real Decreto 405/2023 (BOE):** Enseñanzas mínimas y marco curricular oficial del ciclo DAM (módulo 0492). https://www.boe.es/diario_boe/txt.php?id=BOE-A-2023-13221
- **Documentación de Flutter en español:** Desarrollo multiplataforma, widgets adaptativos y herramientas de rendimiento. https://esflutter.dev/development/
- **W3C WAI — WCAG 2 en español:** Resumen oficial de las pautas de accesibilidad (perceptible, operable, comprensible y robusto). https://www.w3.org/WAI/standards-guidelines/wcag/glance/es
- **Dribba (2026) — Accesibilidad en Flutter:** Guía técnica actualizada sobre el árbol `Semantics`, lectores de pantalla y cumplimiento WCAG 2.1 AA / EN 301 549. https://dribba.com/blog/accesibilidad-flutter-guia-tecnica-semantics-lectores-pantalla-wcag-2026
- **AEPD (2026) — Protección de datos por defecto:** Guía oficial de la Agencia Española de Protección de Datos sobre minimización de datos desde el diseño (RGPD). https://www.aepd.es/derechos-y-deberes/cumple-tus-deberes/medidas-de-cumplimiento/proteccion-de-datos-por-defecto
- **OWASP Developer Guide (español):** Buenas prácticas de desarrollo seguro desde la fase de requisitos y diseño en aplicaciones. https://devguide.owasp.org/es/02-foundations/02-secure-development/
- **INCIBE — Contraseñas seguras:** Recomendaciones oficiales de gestión y almacenamiento protegido de credenciales. https://www.incibe.es/ciudadania/tematicas/contrasenas-seguras

# Memoria del Proyecto Intermodular: PayClear
 
* Asignatura: Proyecto Intermodular
* Curso: 2º Desarrollo de Aplicaciones Multiplataforma (DAM)
COEVALUACIÓN SPRINT 3:
 
| Integrante | Nota (%) |
| :--- | :--- |
| Guillermo Eugui | % |
| Jesús Cabeza | % | 
| JoseLuís Segura | % |
 
---
# Especificación del componente `ExpenseCardPanel` (Tarea T-3.1)
 
Este documento recoge el diseño visual, las propiedades y el contrato de eventos de `ExpenseCardPanel` para que tanto Frontend (`T-3.2` y `T-3.3`) como Backend (`T-3.4`) puedan trabajar sobre una misma base sin pisarse código.
 
---
 
## 1. Qué hace el componente y de qué clase hereda
 
- **Clase y paquete:** `com.payclear.ui.components.ExpenseCardPanel`
- **Herencia:** Extiende directamente de `javax.swing.JPanel` e implementa `java.io.Serializable` (jerarquía estándar de Java Swing: `Object -> Component -> Container -> JComponent -> JPanel -> ExpenseCardPanel`).
- **Objetivo en PayClear:** Es la tarjeta visual reutilizable donde se muestra cada gasto compartido dentro de un grupo (concepto, importe, quién pagó, fecha, categoría y si está saldado o pendiente). Solo se encarga de pintar los datos y avisar cuando el usuario pulsa algún botón; **nunca lee ni escribe archivos de persistencia local (`datos.dat`) directamente**.
---
 
## 2. Diseño visual, estados y guía de estilos
 
La estructura de la tarjeta sigue este esquema:
 
```text
+---------------------------------------------------------------------------+
| [Badge Cat.]  Cena Supermercado Mercadona               [ 48,50 € ]       |
|               Pagado por: Jesús · 22/11/2026            [ PENDIENTE ]     |
|                                              [Saldar] [Editar] [Eliminar] |
+---------------------------------------------------------------------------+
```
 
Para mantener la misma línea gráfica que ya usamos en los sprints anteriores de **PayClear** sin depender de recursos gráficos externos:
- **Tipografías:** `Manrope` en negrita (`15pt` / `16pt`) para el título del gasto y el importe, y `DM Sans` (`12pt`) para el pagador, la fecha y la etiqueta de estado.
- **Indicador de categoría y botones:** La categoría se representa mediante un distintivo circular dibujado de forma nativa en Swing con sus iniciales (ej. `GE`, `CO`), y las acciones utilizan botones estándar con texto (`Saldar` / `Deshacer`, `Editar`, `Eliminar`).
### Estados visuales de la tarjeta
 
| Estado | Aspecto visual (FlatLaf) | Cuándo se activa |
| :--- | :--- | :--- |
| **Normal (Pendiente)** | Borde gris claro (`1px solid #D0D7DE`, esquinas redondeadas `arc: 12`), fondo blanco `#FFFFFF` y etiqueta ámbar `#FFF8C5`. | Estado por defecto cuando el gasto aún no se ha liquidado. |
| **Hover** | Borde verde `#38B28B`, fondo `#F6FFFA` y cursor en forma de mano (`HAND_CURSOR`). | Al pasar el ratón por encima de la tarjeta. |
| **Seleccionado** | Borde morado más marcado (`2px solid #3C2A96`) y fondo `#EEEDFF`. | Cuando el usuario hace clic sobre la tarjeta para ver su detalle (`selected = true`). |
| **Saldado** | Borde verde `#38B28B`, fondo verde suave `#E6F7EE` y etiqueta verde `#1A7F37`. | Cuando el gasto ya está pagado/liquidado (`settled = true`). |
| **Deshabilitado** | Fondo gris `#F3F4F6` y botones internos bloqueados. | Mientras se está guardando o sincronizando en segundo plano (`enabled = false`). |
 
---
 
## 3. API pública y requisitos JavaBean
 
Para que el componente se pueda arrastrar e integrar sin errores en editores visuales de Swing/Matisse, cumple las reglas del patrón **JavaBean**: clase pública, serializable, **constructor público sin parámetros**, propiedades privadas con valores por defecto y métodos `getters` y `setters` públicos.
 
### Constructores
- `public ExpenseCardPanel()` — **Constructor vacío obligatorio** (inicializa la tarjeta con los valores por defecto).
- `public ExpenseCardPanel(String expenseId, String title, double amount, String payerName, String dateText, boolean settled)` — Constructor completo para instanciarla rápido desde código.
### Propiedades, valores por defecto y métodos accesores
 
| Propiedad | Tipo | Valor por defecto | Métodos públicos | Qué actualiza en pantalla |
| :--- | :--- | :--- | :--- | :--- |
| `expenseId` | `String` | `""` | `getExpenseId()` / `setExpenseId(String)` | ID interno del gasto (no se muestra al usuario). |
| `title` | `String` | `"Nuevo gasto"` | `getTitle()` / `setTitle(String)` | Texto principal con el concepto del gasto. |
| `amount` | `double` | `0.00` | `getAmount()` / `setAmount(double)` | Importe formateado en euros (`0,00 €`). |
| `payerName` | `String` | `"Sin asignar"` | `getPayerName()` / `setPayerName(String)` | Texto `Pagado por: <nombre>`. |
| `dateText` | `String` | `"--/--/----"` | `getDateText()` / `setDateText(String)` | Fecha del gasto junto al pagador. |
| `category` | `String` | `"GENERAL"` | `getCategory()` / `setCategory(String)` | Actualiza el distintivo visual de categoría a la izquierda. |
| `settled` | `boolean` | `false` | `isSettled()` / `setSettled(boolean)` | Cambia la tarjeta entre *Pendiente* y *Saldado*. |
| `selected` | `boolean` | `false` | `isSelected()` / `setSelected(boolean)` | Activa o quita el borde morado de selección. |
| `accentColor` | `Color` | `new Color(56, 178, 139)` | `getAccentColor()` / `setAccentColor(Color)` | Color de acento del componente. |
 
---
 
## 4. Cómo se comunica con el resto de la app (Eventos)
 
Para no mezclar la interfaz gráfica con la lógica de datos, la tarjeta avisa de lo que hace el usuario mediante la interfaz `com.payclear.ui.events.ExpenseCardListener`:
 
```java
package com.payclear.ui.events;
 
import java.util.EventListener;
 
public interface ExpenseCardListener extends EventListener {
    void onCardSelected(String expenseId);
    void onSettleToggled(String expenseId, boolean newSettledState);
    void onEditRequested(String expenseId);
    void onDeleteRequested(String expenseId);
}
```
 
La clase `ExpenseCardPanel` incluirá estos dos métodos para registrar o quitar escuchadores:
- `public void addExpenseCardListener(ExpenseCardListener listener)`
- `public void removeExpenseCardListener(ExpenseCardListener listener)`
---
 
## 5. Criterios de aceptación (para las pruebas de `T-3.5`)
 
El componente se dará por válido cuando pase estas comprobaciones (que servirán de base para los tests de JUnit 5):
 
1. **CA-01 (Constructor vacío):** Al hacer `new ExpenseCardPanel()`, la tarjeta se crea sin lanzar excepciones y muestra sus valores por defecto (`"Nuevo gasto"`, `0,00 €`, pendiente).
2. **CA-02 (Actualización de propiedades):** Al llamar a cualquier `setter` (por ejemplo, `setTitle` o `setAmount`), el texto o estilo de la tarjeta cambia al instante y lanza el `PropertyChangeEvent` correspondiente.
3. **CA-03 (Control de importes negativos):** Si se intenta pasar un importe menor que `0` en `setAmount`, se deja en `0.00` o se lanza una `IllegalArgumentException` controlada sin romper la vista.
4. **CA-04 (Botón Saldar):** Al pulsar el botón de saldar, cambia el valor de `isSettled()` y se ejecuta `onSettleToggled` en todos los *listeners* conectados.
5. **CA-05 (Botones Editar y Eliminar):** Al pulsar editar o eliminar, se dispara una sola vez `onEditRequested` u `onDeleteRequested` pasando el `expenseId` correcto.
6. **CA-06 (Estado deshabilitado):** Si `setEnabled(false)` está activo, los botones dejan de responder y no se lanza ningún evento al hacer clic.
---
 
## 6. Validación del Hito
 
- **Aprobado por:** Jesús Cabeza (Product Owner & Diseñador UI/UX).
## T-3.2 Clase base y propiedades del componente
 
En esta tarea he programado la ExpenseCardPanel, la tarjeta que sale por cada gasto del grupo, a partir de lo que dejó Jesús en la T-3.1. Está en un proyecto aparte, PayClearUI (Java Class Library, Java 17), para poder sacarla luego en su propio .jar.
 
### Clase base que hereda de los controles de Swing
 
La clase está en com.payclear.ui.components y hereda de JPanel, así que la cadena queda Object > Component > Container > JComponent > JPanel > ExpenseCardPanel. Implementa Serializable y tiene un constructor vacío, que es lo que necesita un JavaBean para poder usarse en Matisse [2], [3]. También tiene el constructor completo que pedía la especificación, con el id, el título, el importe, el pagador, la fecha y si está saldado.
 
La tarjeta se limita a pintar y a avisar. No conoce la clase Expense ni toca los JSON: los datos le llegan por los setters, y de eso se encargará el controlador cuando la metamos en la app.
 
### Propiedades privadas con valores por defecto
 
Tiene 9 propiedades privadas, y cada una empieza con un valor que no rompe nada:
 
- expenseId: ""
- title: "Nuevo gasto"
- amount: 0.0
- payerName: "Sin asignar"
- dateText: "--/--/----"
- category: "GENERAL"
- settled: false
- selected: false
- accentColor: verde (56, 178, 139)
Si a un setter le llega un dato que no vale, la tarjeta no falla. Un importe negativo se queda en 0,00 € (CA-03), un título vacío pasa a "Nuevo gasto", una categoría que no sea GENERAL, COMIDA, TRANSPORTE, CASA u OCIO pasa a GENERAL, y si el color de acento llega nulo se mantiene el que tenía.
 
### Getters y setters que repintan
 
Cada propiedad tiene su get (o su is, si es boolean) y su set. Todos los set siguen los mismos pasos: comprueban el dato, guardan el valor de antes, ponen el nuevo, avisan del cambio con un PropertyChangeSupport (CA-02) y llaman a actualizarVista(), que cambia los textos y los colores y hace repaint() [3], [4]. El único que no repinta es setExpenseId, porque el id no se ve en la tarjeta.
 
Así salen los estados de la especificación: pendiente, saldado, seleccionado y deshabilitado. El hover ya está preparado en la clase, aunque no se activa con el ratón hasta la T-3.3. También he sobrescrito setEnabled, porque al deshabilitar un JPanel los botones de dentro seguían funcionando. Ahora se ponen grises y no hacen nada (CA-06).
 
### Cosas que he decidido yo
 
Estos puntos no estaban claros en la especificación y no quería quedarme parado, así que los he decidido yo. Jesús los puede cambiar cuando revise el Pull Request:
 
- Un importe negativo, que no sea un número o que sea infinito se guarda como 0,00, sin lanzar ningún error.
- No hay iconos SVG. El icono de la categoría lo dibuja la propia tarjeta (un círculo con las dos primeras letras) y los botones llevan texto, para no depender de archivos ni de librerías.
- Si coinciden varios estados, el orden es deshabilitado, seleccionado, hover, saldado y normal. La etiqueta de PENDIENTE o SALDADO sale siempre.
- El botón pone Saldar o Deshacer según cómo esté el gasto.
### Prueba
 
He hecho una ventana de prueba, ExpenseCardTestHarness, que está en Test Packages y no va en el .jar. Tiene cinco tarjetas: una con los valores por defecto, una pendiente, una saldada, una seleccionada y una deshabilitada con importe negativo, que sale como 0,00 €.
 
### Lo que falta
 
- Crear la rama feature/T3.2-custom-button desde develop, subir ahí el código y abrir el Pull Request para que lo revise un compañero.
- addExpenseCardListener y removeExpenseCardListener se quedan vacíos en esta tarea, porque los eventos van en la T-3.3.
## T-3.3 Sistema de eventos y listeners
 
En esta tarea he hecho que la ExpenseCardPanel responda al ratón, al teclado y a sus botones, y que avise hacia fuera con su propio listener. Así lo pide el SOW [1]: la tarjeta solo recoge lo que hace el usuario y avisa, y lo de guardar, borrar o editar lo hace el controlador.
 
### Eventos de ratón, teclado y foco
 
Todo está en el método prepararEventosDelUsuario(), que se llama desde el constructor [5], [6], [7]:
 
- Ratón (MouseAdapter eventosRaton): al entrar se activa el hover y al salir se quita. Mientras mantienes pulsado el botón izquierdo, la tarjeta se oscurece un poco y al soltar vuelve a su color. Un clic izquierdo en la tarjeta avisa de que se ha seleccionado. Los tres botones tienen el mismo MouseAdapter, para que el hover no se quite al pasar de la tarjeta a un botón. Para saber si el ratón ha salido de verdad uso getMousePosition, que devuelve null cuando ya no está encima.
- Teclado (KeyAdapter): la tarjeta es focusable, así que se llega a ella con Tab, y con Intro o Espacio se selecciona.
- Foco (FocusAdapter): cuando la tarjeta tiene el foco, el borde se pinta más grueso y con el color de acento, para que se vea dónde está el teclado.
- Botones: los tres comparten un ActionListener (pulsacionBotones) que mira con un if cuál se ha pulsado y lanza su aviso.
### Listener propio: ExpenseCardListener
 
Es la interfaz de eventos que definió Jesús en la T-3.1 y que creé en la T-3.2, en com.payclear.ui.events. Tiene un método por cada cosa que puede hacer el usuario:
 
- onCardSelected(expenseId): clic en la tarjeta o Intro/Espacio.
- onSettleToggled(expenseId, newSettledState): botón Saldar o Deshacer, con el estado que pide el usuario.
- onEditRequested(expenseId): botón Editar.
- onDeleteRequested(expenseId): botón Eliminar.
Usé una interfaz propia en vez de un ActionListener para que quien escucha sepa directamente qué ha pasado y con qué gasto.
 
En la tarjeta he rellenado los dos métodos que se quedaron vacíos en la T-3.2. addExpenseCardListener añade el escuchador a la lista escuchadoresTarjeta, salvo que llegue null o ya estuviera, y removeExpenseCardListener lo quita. Para avisar hay cuatro métodos (avisarTarjetaSeleccionada, avisarCambioDeSaldado, avisarPeticionEditar y avisarPeticionEliminar) que recorren la lista y llaman al método que toca de cada escuchador.
 
### Desacoplado de la lógica de negocio
 
La tarjeta no cambia sus datos por su cuenta, solo avisa. Al pulsar Saldar no se marca como saldada: manda onSettleToggled con true, el controlador guarda el cambio y luego llama a setSettled(true). Así, si algo falla al guardar, la tarjeta no enseña algo que no es verdad. Con el clic pasa lo mismo: el controlador recibe onCardSelected y decide cuál queda seleccionada. Editar y Eliminar solo avisan, y la tarjeta no sabe nada de JSON ni de formularios.
 
Lo único que cambia la propia tarjeta es lo visual: el hover, el oscurecido al pulsar y el borde del foco.
 
### Deshabilitada no avisa (CA-06)
 
Si la tarjeta está deshabilitada, el hover no se activa y los cuatro métodos de aviso terminan sin avisar a nadie, así que no llega ningún evento.
 
### Prueba
 
He cambiado la ventana de prueba ExpenseCardTestHarness (en Test Packages, fuera del .jar) para que haga de controlador. Escucha las cinco tarjetas, escribe abajo cada evento que le llega y hace lo mismo que haría el controlador de verdad: deja seleccionada solo la tarjeta que pulsas, salda o deshace la que toca y quita la tarjeta al pulsar Eliminar.
 
Lo he probado con el ratón y con el teclado:
 
- Clic en una tarjeta: sale onCardSelected y solo esa queda seleccionada.
- Saldar: sale onSettleToggled(..., true), la tarjeta pasa a SALDADO y el botón cambia a Deshacer, que manda false.
- Editar y Eliminar: salen sus eventos, y con Eliminar la tarjeta desaparece.
- Tab hasta una tarjeta e Intro o Espacio: sale onCardSelected.
- La tarjeta deshabilitada no manda nada.
![ExpenseCardPanel funcionando en la ventana de prueba](img/T-3.3_05_prueba_despacho_ventana.png)
 
### Cosas que he decidido yo
 
- La tarjeta avisa y el controlador decide. Ni Saldar ni el clic cambian los datos de la tarjeta directamente.
- Intro y Espacio seleccionan la tarjeta. No he puesto ninguna tecla para borrar, para que nadie elimine un gasto sin querer.
- He cambiado el Javadoc de onSettleToggled en ExpenseCardListener: newSettledState es el estado que pide el usuario y la tarjeta no cambia hasta que el controlador lo confirma.
### Lo que falta
 
- Crear la rama feature/T3.3-event-listener desde develop, subir el código y abrir el Pull Request para que lo revise un compañero.
- Las pruebas automáticas de los eventos con JUnit van en la T-3.5.
- Meter la tarjeta en la aplicación y conectar el listener con el controlador de verdad es la T-3.6.
## T-3.4. Configuración de adaptadores y enlace con la capa de persistencia
 
- **Responsable:** Guillermo Eugui Sánchez (Backend & Data Integration Lead)
- **Riesgo prevenido:** `R-02` (Bloqueo del hilo de interfaz por operaciones de acceso a datos)
Para que las vistas de PayClear no trabajen con datos fijos ni mezclen la lógica de guardado con el código de Swing, en esta tarea hemos montado las capas de modelo, adaptadores y persistencia local, asegurando que ninguna lectura o escritura en disco se ejecute sobre el hilo gráfico (UI Thread).
 
---
 
### 1. Modelos de dominio (`com.payclear.modelo`)
 
Se han creado las clases base que representan los datos reales de la aplicación, todas implementando `Serializable` para poder guardarlas directamente en local:
 
- **`Participante`:** almacena `id`, `nombre` y `saldo`.
- **`Gasto`:** guarda `concepto`, `pagador`, `importe` y `fecha` (`LocalDate`).
- **`Grupo`:** agrupa el nombre del grupo junto con su lista de `Participante` y su lista de `Gasto`.
De esta forma, tanto las tarjetas como las tablas consumen objetos tipados en lugar de textos sueltos.
 
---
 
### 2. Adaptadores y enlace de datos (`com.payclear.adaptador`)
 
Para conectar nuestros modelos con los componentes visuales sin acoplar la interfaz a la estructura interna de los datos, se han implementado dos adaptadores:
 
- **`TarjetaSaldoAdapter`:** hace de puente entre el modelo `Participante` y el componente propio `TarjetaSaldoParticipante` (importado desde `PayClearComponentes.jar`).
  - `crearTarjeta(participante, alSeleccionar)` instancia la tarjeta, vuelca nombre y saldo, y conecta su `ActionListener` a un `Consumer<Participante>`.
  - `actualizarTarjeta(tarjeta, participante)` refresca el nombre y el saldo actual cuando cambian los datos.
  - `crearListaTarjetas(participantes, alSeleccionar)` genera de golpe todas las tarjetas de un grupo.
- **`GastoTableModel`:** extiende `AbstractTableModel` para enlazar una `List<Gasto>` directamente con cualquier `JTable`. Define las columnas (`Concepto`, `Pagador`, `Importe`, `Fecha`), formatea el importe a dos decimales con `€` y actualiza la tabla mediante `setGastos(...)` llamando a `fireTableDataChanged()`.
---
 
### 3. Persistencia local desacoplada (`com.payclear.persistencia`)
 
Para no atar la aplicación a un único sistema de almacenamiento, se ha separado el contrato de la implementación:
 
- **`RepositorioPayClear`:** interfaz con los métodos `cargarGrupos()` y `guardarGrupos(List<Grupo>)`.
- **`RepositorioLocal`:** implementación que serializa y deserializa la lista de grupos usando `ObjectOutputStream` y `ObjectInputStream` en `~/.payclear/datos.dat` (o en la ruta que se le pase por constructor para pruebas). Ambos métodos están marcados como `synchronized` para evitar lecturas o escrituras simultáneas sobre el mismo archivo.
---
 
### 4. Ejecución asíncrona y mitigación del riesgo R-02 (`com.payclear.servicio`)
 
En el SOW identificamos el riesgo **R-02** porque acceder a disco desde el *Event Dispatch Thread* (EDT) congela la ventana de Swing. Para evitarlo se han creado dos clases:
 
- **`EjecutorAsincrono`:** encapsula un `SwingWorker<T, Void>` genérico. Recibe una tarea (`Callable<T>`) que corre en segundo plano dentro de `doInBackground()`, y dos callbacks (`alCompletarEnUI` y `alFallarEnUI`) que se ejecutan en `done()`, ya de vuelta en el hilo de interfaz.
- **`GestorPersistenciaAsync`:** envuelve cualquier `RepositorioPayClear` y expone `cargarGruposAsync(...)` y `guardarGruposAsync(...)` apoyándose en `EjecutorAsincrono`. Así las vistas nunca llaman directamente al repositorio ni bloquean el renderizado.
---
 
### 5. Verificación (`PruebaT34`)
 
Para comprobar que el flujo completo funciona antes de llevarlo a las pantallas principales, se ha creado la clase `com.payclear.servicio.PruebaT34`. Esta prueba guarda un grupo de ejemplo en un archivo temporal, lo vuelve a cargar de forma asíncrona y pinta tanto las tarjetas (con `TarjetaSaldoAdapter`) como la tabla de gastos (con `GastoTableModel`).
 
En cada paso se comprueba con `SwingUtilities.isEventDispatchThread()` en qué hilo se está ejecutando el código:
 
```text
Guardando en hilo: SwingWorker-pool-1-thread-1 | Es UI Thread (debe ser false): false
Guardado OK en UI Thread (debe ser true): true
Cargando en hilo: SwingWorker-pool-1-thread-2 | Es UI Thread (debe ser false): false
Cargado OK en UI Thread (debe ser true): true
```
 
---
 
## T-3.5. Pruebas unitarias de `ExpenseCardPanel`
 
- **Responsable:** Guillermo Eugui Sánchez 
- **Riesgo prevenido:** `R-03`
Para comprobar que `ExpenseCardPanel` no falla antes de meterlo en las pantallas principales, hemos montado 6 pruebas automáticas con **JUnit 5** en `PayClearUI/test/com/payclear/ui/components/ExpenseCardPanelTest.java`.
 
### Configuración (JUnit 5 + modo *headless*)
 
- **Librería en local:** metimos `junit-platform-console-standalone-1.14.4.jar` en `PayClearUI/lib/` con ruta relativa para que funcione al clonar el repo sin tocar nada.
- **Modo *headless*:** configuramos `PayClearUI/build.xml` para lanzar `ConsoleLauncher` con `-Djava.awt.headless=true`. Así pasan todos los tests sin abrir ventanas y queda listo para CI.
- **Hilo gráfico (EDT):** los clics simulados van dentro de `SwingUtilities.invokeAndWait` porque Swing no es *thread-safe*.
### Qué se ha probado
 
| # | Test | Tipo | Qué comprueba |
| :-: | :--- | :--- | :--- |
| 1 | `testValoresPorDefecto` | Unitaria | El constructor vacío carga bien los textos, `0.0`, `settled/selected` a `false` y foco activo. |
| 2 | `testValidacionLimitesYValoresNulos` | Robustez | Nulos, textos vacíos, importes negativos, `NaN`, infinito y categorías raras no rompen nada. |
| 3 | `testPropiedadesLigadasDisparanPropertyChange` | Eventos | Cambiar importe o `settled` lanza el `PropertyChangeEvent` con valor antiguo y nuevo. |
| 4 | `testClicTarjetaDisparaOnCardSelectedEnEDT` | UI (Ratón) | Un clic simulado en el EDT avisa a `onCardSelected`. |
| 5 | `testBotonesInternosDisparanEventosEnEDT` | UI (Botones) | Pulsar por código (`doClick`) Saldar, Editar y Eliminar dispara sus 3 callbacks. |
| 6 | `testTarjetaDeshabilitadaBloqueaBotones` | Robustez / UI | Con `setEnabled(false)` los botones se bloquean y no salta ningún evento. 
 
### Resultado
 
Al pulsas **Test** en NetBeans pasan **6 de 6** en `682 ms`, sin abrir interfaz y generando el XML en `build/test/results/TEST-junit-jupiter.xml`:
 
```text
ExpenseCardPanelTest ✔ (6 tests successful, 0 failed - 682 ms)
BUILD SUCCESSFUL
```
 
![Resultados JUnit](img/Test_PayClearUI.png)
 
## T-3.6 Integración del componente en la aplicación principal
 
En esta tarea he metido la ExpenseCardPanel en la vista de historial de PayClear (VistaHistorial). Antes esa vista tenía tres filas de gastos hechas a mano en el diseñador, y ahora cada gasto es una tarjeta ExpenseCardPanel conectada a un controlador.
 
### Librería
 
Generé PayClearUI.jar con Clean and Build en el proyecto PayClearUI y lo copié a PayClear/lib. Luego lo añadí en Properties → Libraries con ruta relativa (lib/PayClearUI.jar), igual que FlatLaf y PayClearComponentes, para que funcione en todos los ordenadores al hacer pull.
 
### Instanciación del control en la vista
 
- En el constructor de VistaHistorial, después de initComponents(), se crea el controlador y se cargan los gastos.
- El método mostrarGastos(List&lt;Expense&gt;) vacía pnlMovimientos y crea una ExpenseCardPanel por cada gasto con sus datos: id, concepto, importe, quién pagó, fecha, categoría y si está saldado.
- Cada tarjeta lleva un ancho máximo para que en el BoxLayout ocupe toda la fila sin crecer de alto [8].
- Los datos de prueba son los mismos de la maqueta del historial (cena en restaurante, compra del piso y taxi), para que la vista siga cuadrando.
### Flujo de datos y eventos
 
He creado la clase ControladorHistorial en el paquete com.payclear.controlador. Guarda la lista de gastos (modelo Expense) e implementa ExpenseCardListener, así que se apunta a todas las tarjetas con addExpenseCardListener.
 
El flujo siempre es el mismo: la tarjeta avisa, el controlador cambia el modelo y luego le dice a la vista qué tiene que enseñar.
 
- onCardSelected: deja seleccionada solo la tarjeta pulsada.
- onSettleToggled: pasa el gasto a saldado o a pendiente, la tarjeta cambia y se actualiza el texto de pagos pendientes de arriba.
- onEditRequested: pide el concepto nuevo con un JOptionPane [9]. Si cancelas o lo dejas vacío, no cambia nada.
- onDeleteRequested: pide confirmación y, si dices que sí, quita el gasto de la lista, vuelve a pintar las tarjetas y actualiza el número de movimientos.
Los diálogos están en la vista (pedirNuevoConcepto y confirmarEliminar), para que el controlador no tenga que crear ventanas.
 
### Conflictos de maquetación y del .form (R-05)
 
El riesgo R-05 del SOW [1] habla de los conflictos en los ficheros de interfaz declarativa.
 
- No he tocado VistaHistorial.form ni el código generado de initComponents(). Las tarjetas se crean por código, fuera de los bloques que regenera NetBeans. Así, si otro compañero cambia la vista en el diseñador, no habrá conflicto en el .form al hacer merge, que es el fichero que más problemas da porque es un XML muy largo.
- Me encontré un problema de maquetación: en el .form, el panel pnlCard tiene un alto fijo pensado para las tres filas de la maqueta, y con las tarjetas la última salía cortada. Lo arreglé quitando ese alto fijo desde el código (pnlCard.setPreferredSize(null)) para que el panel crezca con las tarjetas.
- El main de VistaHistorial usaba Nimbus y lo cambié a FlatLightLaf, que es el tema del resto de la aplicación.
### Prueba
 
Lo he probado abriendo VistaHistorial: salen las tres tarjetas y, al saldar, seleccionar, editar y eliminar, se actualizan la tarjeta y los textos de arriba.
 
![VistaHistorial con las tarjetas ExpenseCardPanel funcionando](img/T-3.6_historial_tarjetas.png)
 
### Lo que falta
 
- Los gastos todavía no se guardan en disco. La persistencia de la T-3.4 trabaja con Grupo y Gasto, así que para guardar las tarjetas habría que meter los Expense en el Grupo o pasar de Expense a Gasto.
- Las filas de la maqueta siguen en el .form aunque no se vean, porque se quitan al arrancar. Se pueden borrar en el diseñador cuando nadie más esté tocando esa vista.
## T-3.7. Empaquetado modular (JAR) y documentación técnica
 
- **Responsable:** Guillermo Eugui Sánchez
Con las pruebas unitarias ya bien ejecutadas y el componente funcionando dentro de `VistaHistorial`, en esta última tarea hemos empaquetado `PayClearUI` como librería independiente y hemos generado su Javadoc.
 
### 1. Documentación de la API pública (Javadoc)
Hemos generado el Javadoc de `PayClearUI` desde NetBeans y compila limpio (`0 errors`, `BUILD SUCCESSFUL`). Como el índice inicial salía vacío, añadimos un `package-info.java` en cada paquete para que quede bien explicado desde la portada:
- `com.payclear.ui.components`: toda la documentación de `ExpenseCardPanel` (constructores, propiedades, estados y métodos públicos).
- `com.payclear.ui.events`: la interfaz `ExpenseCardListener` con los eventos que dispara la tarjeta hacia el controlador.
![Documentación Javadoc de PayClearUI](img/Javadoc_PayClearUI.png)
 
### 2. Compilación y comprobación de `PayClearUI.jar`
El componente se ha compilado en `PayClearUI/dist/PayClearUI.jar` y se ha copiado a `PayClear/lib/PayClearUI.jar` usando ruta relativa para que el proyecto principal no dé problemas al clonarlo en otro equipo.
 
Para asegurarnos de que el `.jar` lleva solo lo que toca y no mete basura de los tests, hemos revisado su contenido con `jar tf dist\PayClearUI.jar`:
- El manifiesto (`META-INF/MANIFEST.MF`).
- Las clases compiladas de la API (`ExpenseCardPanel.class` y `ExpenseCardListener.class`).
- Las clases internas (`ExpenseCardPanel$1.class` a `$4.class` y `ExpenseCardPanel$IconoCategoria.class`), donde van dibujados los iconos por código sin depender de imágenes externas ni arrastrar nada de JUnit.
 
![Verificación del contenido de PayClearUI.jar](img/JAR_PayClearUI.png)
 
### 3. Release v1.0.0
Para no llenar el repositorio de archivos HTML generados, hemos subido tanto el `PayClearUI.jar` como el Javadoc a una release en GitHub:
 
- **GitHub Release (`v1.0.0`):** [https://github.com/jesuscabeza25-lab/PayClear-PI/releases/tag/v1.0.0](https://github.com/jesuscabeza25-lab/PayClear-PI/releases/tag/v1.0.0)
---
 
## Referencias
 
[1] Campus Cámara Comercio Sevilla, "Statement of Work. Sprint 3, Proyecto Intermodular (Anexo II)," 2.º DAM, Sevilla, España, 2026.
 
[2] W. J. Acosta Lugo, "Arquitectura y creación de componentes visuales reutilizables bajo el estándar JavaBeans," artículo de Desarrollo de Interfaces, Campus Cámara Comercio Sevilla, Sevilla, España, 2026.
 
[3] Oracle, "Properties," *The Java Tutorials: JavaBeans*. [En línea]. Disponible en: https://docs.oracle.com/javase/tutorial/javabeans/writing/properties.html (accedido: 29 nov. 2026).
 
[4] Oracle, "Performing Custom Painting," *The Java Tutorials: Creating a GUI With Swing*. [En línea]. Disponible en: https://docs.oracle.com/javase/tutorial/uiswing/painting/ (accedido: 29 nov. 2026).
 
[5] Oracle, "How to Write a Mouse Listener," *The Java Tutorials: Creating a GUI With Swing*. [En línea]. Disponible en: https://docs.oracle.com/javase/tutorial/uiswing/events/mouselistener.html (accedido: 29 nov. 2026).
 
[6] Oracle, "How to Write a Key Listener," *The Java Tutorials: Creating a GUI With Swing*. [En línea]. Disponible en: https://docs.oracle.com/javase/tutorial/uiswing/events/keylistener.html (accedido: 29 nov. 2026).
 
[7] Oracle, "How to Write an Action Listener," *The Java Tutorials: Creating a GUI With Swing*. [En línea]. Disponible en: https://docs.oracle.com/javase/tutorial/uiswing/events/actionlistener.html (accedido: 29 nov. 2026).
 
[8] Oracle, "How to Use BoxLayout," *The Java Tutorials: Creating a GUI With Swing*. [En línea]. Disponible en: https://docs.oracle.com/javase/tutorial/uiswing/layout/box.html (accedido: 29 nov. 2026).
 
[9] Oracle, "How to Make Dialogs," *The Java Tutorials: Creating a GUI With Swing*. [En línea]. Disponible en: https://docs.oracle.com/javase/tutorial/uiswing/components/dialog.html (accedido: 29 nov. 2026).
 

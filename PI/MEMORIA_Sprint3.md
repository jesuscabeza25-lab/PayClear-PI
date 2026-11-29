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

<img width="457" height="310" alt="image" src="https://github.com/user-attachments/assets/3862d379-b59f-40eb-89e6-5eedc3faad46" />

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

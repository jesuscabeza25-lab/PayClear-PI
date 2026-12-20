# 4.6 Comunicación entre componentes y diagramas de secuencia UML

## 1. Formato de intercambio y serialización
- **Entre capas (Flutter/Dart):** modelos de dominio y DTOs inmutables en memoria.
- **Persistencia local (`sqflite`):** mapas clave-valor `Map<String, Object?>` en **SQLite 3** (`payclear.db`) con codificación **UTF-8**.
- **Exportación / intercambio:** **JSON UTF-8**.
- **Regla monetaria (R-02):** todos los importes se transmiten y almacenan como **enteros en céntimos** (`int` / `INTEGER`, p. ej. `1250` = `12,50 €`), nunca `double`/`FLOAT`.

### Ejemplo de DTO (`GastoCreateDto`) en JSON UTF-8
```json
{
  "idGrupo": 1,
  "idPagador": 3,
  "concepto": "Cena grupo",
  "importeCentimos": 4500,
  "fecha": "2026-12-20T21:30:00Z",
  "cuotas": [
    { "idParticipante": 1, "importeAsignadoCentimos": 1500 },
    { "idParticipante": 2, "importeAsignadoCentimos": 1500 },
    { "idParticipante": 3, "importeAsignadoCentimos": 1500 }
  ]
}
```

## 2. Convención de operaciones entre capas (*offline-first*)
Todos los repositorios y servicios exponen métodos asíncronos que devuelven `Future<Result<T>>`:
- **`AuthRepository`:** `hasPin()`, `verifyPin(String pin)`, `savePin(String pin)` (sobre `flutter_secure_storage`).
- **`GastoRepository`:** `crearGastoConCuotas(GastoCreateDto dto)`, `listarGastosPorGrupo(int idGrupo)`.
- **`LiquidacionService`:** `recalcularLiquidaciones(int idGrupo)` (algoritmo voraz).

## 3. Códigos de estado y respuesta estándar (`Result<T>`)
Estructura común: `{ ok: bool, code: String, message: String, data: T? }`.

| Código | Significado |
| --- | --- |
| `OK_200` | Operación completada correctamente (lectura, actualización o recálculo). |
| `CREATED_201` | Registro creado correctamente (alta de gasto, cuotas y liquidaciones). |
| `ERR_VALIDATION_400` | Datos inválidos (`nombre` vacío, `importeCentimos <= 0` o suma de cuotas ≠ total). |
| `ERR_AUTH_401` | PIN incorrecto o sesión bloqueada. |
| `ERR_NOT_FOUND_404` | Grupo o participante inexistente. |
| `ERR_CONFLICT_409` | Violación de restricción `UNIQUE` o `FOREIGN KEY` (`ON DELETE RESTRICT`). |
| `ERR_DB_500` | Error inesperado en SQLite o `flutter_secure_storage` (ejecuta `ROLLBACK`). |

## 4. Diagramas de Secuencia UML

### Diagrama 1: Acceso y autenticación
![Diagrama de secuencia de autenticación](./secuencia-autenticacion.svg)

### Diagrama 2: Alta de gasto compartido y algoritmo voraz
![Diagrama de secuencia de alta de gasto](./secuencia-alta-gasto.svg)
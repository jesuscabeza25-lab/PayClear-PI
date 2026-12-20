# 4.10 Diseño de seguridad técnica: Autenticación, RBAC y gestión de errores

## 2.4.1 Autenticación y autorización

### Mecanismo de sesión y acceso seguro (*offline-first*)
- **Acceso local:** el usuario desbloquea la aplicación mediante un **PIN local** (y opcionalmente biometría del sistema operativo).
- **Gestión de sesión en memoria:** la sesión activa se mantiene únicamente en memoria mediante un estado efímero (`Authenticated` / `Locked`). Al pasar la app a segundo plano durante un tiempo configurable o al cerrar sesión, el estado vuelve a `Locked`.
- **Protección contra fuerza bruta:** límite de intentos consecutivos fallidos con bloqueo temporal progresivo.

### Almacenamiento de secretos y hashing adaptativo
- **Bóveda segura:** el hash del PIN, el *salt* y cualquier secreto local se almacenan exclusivamente en **`flutter_secure_storage`** (Keystore en Android / Keychain en iOS), **nunca** en `SQLite`, `SharedPreferences` ni texto plano.
- **Hashing adaptativo con *salt*:** el PIN no se guarda en claro ni con hashes rápidos (MD5/SHA-1). Se deriva con **`Argon2id`** (o **`bcrypt`** como alternativa) utilizando un *salt* criptográfico aleatorio único por usuario, impidiendo ataques por diccionario o tablas arcoíris.

### Matriz de control de acceso por roles (RBAC)
Aunque *PayClear-PI* opera de forma local (*offline-first*) sin cuentas remotas obligatorias, se define la matriz lógica de permisos para el dominio (**C** = Crear, **R** = Leer, **U** = Actualizar, **D** = Eliminar / borrado lógico `activo = 0`):

| Rol | Descripción | `participantes` | `grupos` | `gastos` | `cuotas_gasto` | `liquidaciones` |
| --- | --- | --- | --- | --- | --- | --- |
| **`USR-01`** | **Administrador / Creador del grupo** (propietario local del dispositivo) | C / R / U / D (lógico) | C / R / U / D (cierre `activo = 0`) | C / R / U / D | C / R / U / D | C / R / U |
| **`USR-02`** | **Miembro participante** | R (solo propio/grupo) | R | C / R / U (propios) | R | R / U (marcar pagada propia) |
| **`USR-03`** | **Invitado / Solo lectura** | R (básico) | R | R | R | R |

> **Nota de integridad:** en los recursos financieros (`gastos`, `liquidaciones`) y en `participantes`/`grupos` se prioriza el borrado lógico (`activo = 0`) junto con `ON DELETE RESTRICT` para preservar el histórico.

---

## 2.4.3 Validaciones y prevención OWASP

### Validación en doble capa
1. **Capa de presentación (UI Flutter):**
   - Validación inmediata en formularios (`Form` / `TextFormField`) para ofrecer *feedback* rápido: campos obligatorios no vacíos, longitud/formato numérico del PIN, importes positivos y suma de cuotas igual al importe total.
2. **Capa de lógica y repositorio (Dart + SQLite):**
   - Revalidación obligatoria antes de abrir transacciones en BD (independiente de la UI), evitando datos malformados por llamadas programáticas o estados inconsistentes.
   - Respaldo a nivel de motor mediante restricciones **`CHECK`** en `database/schema.sql` (p. ej. `length(trim(nombre)) > 0`, `activo IN (0, 1)` e importes en céntimos `INTEGER` para mitigar el riesgo **R-02**).

### Prevención de inyección SQL y otros fallos OWASP
- **Consultas parametrizadas obligatorias:** prohibida la concatenación de cadenas en SQL. Todas las sentencias con `sqflite` / `sqflite_common_ffi` usan marcadores `?` y `whereArgs`:
  ```dart
  await db.query(
    'gastos',
    where: 'id_grupo = ? AND id_pagador = ?',
    whereArgs: [idGrupo, idPagador],
  );
  ```
- **Control de acceso (A01):** verificación de permisos por rol y pertenencia al grupo (`grupo_miembros`) en la capa de servicio antes de ejecutar operaciones CRUD.
- **Fallos criptográficos (A02):** uso de `flutter_secure_storage` y `Argon2id`/`bcrypt` con *salt* único; cero credenciales o claves codificadas en el repositorio.
- **Integridad de datos y transacciones (A04/A08):** operaciones compuestas (alta de gasto + cuotas + recálculo voraz) dentro de transacciones ACID con `ROLLBACK` ante cualquier error.
- **Configuración segura (A05):** `PRAGMA foreign_keys = ON` activo en cada conexión y sin logs sensibles en producción.

---

## 3. Formato homogéneo de errores en JSON y logging estructurado

### Estructura estándar de error (sin exponer *stack traces* al usuario)
Cualquier excepción interna capturada en repositorios o servicios se transforma en una respuesta homogénea alineada con los códigos de la tarea **4.6** (`ERR_VALIDATION_400`, `ERR_AUTH_401`, `ERR_NOT_FOUND_404`, `ERR_CONFLICT_409`, `ERR_DB_500`):

```json
{
  "codigo": "ERR_VALIDATION_400",
  "mensaje_usuario": "La suma de las cuotas debe coincidir con el importe total del gasto.",
  "timestamp": "2026-12-20T14:52:00Z"
}
```

### Política de registro en logs estructurados
- **Qué ve el usuario:** únicamente `mensaje_usuario` (claro, accionable y sin detalles técnicos ni rutas internas).
- **Qué se registra en log interno (JSON estructurado):** `timestamp`, `nivel` (`INFO`, `WARN`, `ERROR`), `codigo`, `modulo` y `detalle_tecnico` (solo en entorno de desarrollo o depuración controlada).
- **Datos prohibidos en logs:** nunca registrar PINs, hashes, *salts*, claves de `flutter_secure_storage` ni datos personales sensibles.
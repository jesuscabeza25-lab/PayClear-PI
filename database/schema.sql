-- ============================================================================
-- PayClear - Modelo Físico de Base de Datos (SQLite 3)
-- Alineado con Arquitectura C4 / Flutter Offline-First (#72) y Diseño (#74)
-- ============================================================================

PRAGMA foreign_keys = ON;

-- 1. Tabla PARTICIPANTES (sin cuentas remotas ni RBAC; PIN gestionado en flutter_secure_storage)
CREATE TABLE IF NOT EXISTS participantes (
    id_participante INTEGER PRIMARY KEY AUTOINCREMENT,
    nombre          TEXT NOT NULL CHECK (length(trim(nombre)) > 0),
    email           TEXT UNIQUE CHECK (email IS NULL OR length(trim(email)) > 0),
    activo          INTEGER NOT NULL DEFAULT 1 CHECK (activo IN (0, 1)),
    fecha_creacion  TEXT NOT NULL DEFAULT (datetime('now'))
);

-- 2. Tabla GRUPOS (sin código de invitación remoto; incluye estado activo para cierre de grupos)
CREATE TABLE IF NOT EXISTS grupos (
    id_grupo        INTEGER PRIMARY KEY AUTOINCREMENT,
    nombre          TEXT NOT NULL CHECK (length(trim(nombre)) > 0),
    descripcion     TEXT,
    divisa          TEXT NOT NULL DEFAULT 'EUR',
    activo          INTEGER NOT NULL DEFAULT 1 CHECK (activo IN (0, 1)),
    fecha_creacion  TEXT NOT NULL DEFAULT (datetime('now'))
);

-- 3. Tabla intermedia GRUPO_MIEMBROS (Relación N:M entre grupos y participantes; alias único por grupo)
CREATE TABLE IF NOT EXISTS grupo_miembros (
    id_grupo        INTEGER NOT NULL,
    id_participante INTEGER NOT NULL,
    rol_grupo       TEXT NOT NULL DEFAULT 'MIEMBRO' CHECK (rol_grupo IN ('ADMIN', 'MIEMBRO')),
    alias           TEXT CHECK (alias IS NULL OR length(trim(alias)) > 0),
    fecha_union     TEXT NOT NULL DEFAULT (datetime('now')),
    PRIMARY KEY (id_grupo, id_participante),
    UNIQUE (id_grupo, alias),
    FOREIGN KEY (id_grupo) REFERENCES grupos(id_grupo) ON DELETE CASCADE,
    FOREIGN KEY (id_participante) REFERENCES participantes(id_participante) ON DELETE RESTRICT
);

-- 4. Tabla GASTOS (importes almacenados en céntimos enteros)
CREATE TABLE IF NOT EXISTS gastos (
    id_gasto         INTEGER PRIMARY KEY AUTOINCREMENT,
    id_grupo         INTEGER NOT NULL,
    id_pagador       INTEGER NOT NULL,
    concepto         TEXT NOT NULL CHECK (length(trim(concepto)) > 0),
    importe_centimos INTEGER NOT NULL CHECK (importe_centimos > 0),
    categoria        TEXT NOT NULL DEFAULT 'GENERAL' CHECK (
        categoria IN ('ALIMENTACION', 'TRANSPORTE', 'ALOJAMIENTO', 'OCIO', 'SUMINISTROS', 'GENERAL')
    ),
    tipo_reparto     TEXT NOT NULL DEFAULT 'IGUAL' CHECK (
        tipo_reparto IN ('IGUAL', 'PORCENTAJE', 'IMPORTE_FIJO')
    ),
    fecha_gasto      TEXT NOT NULL DEFAULT (datetime('now')),
    saldado          INTEGER NOT NULL DEFAULT 0 CHECK (saldado IN (0, 1)),
    FOREIGN KEY (id_grupo) REFERENCES grupos(id_grupo) ON DELETE RESTRICT,
    FOREIGN KEY (id_pagador) REFERENCES participantes(id_participante) ON DELETE RESTRICT
);

-- 5. Tabla intermedia CUOTAS_GASTO (reparto exacto en céntimos; porcentaje opcional)
CREATE TABLE IF NOT EXISTS cuotas_gasto (
    id_gasto                  INTEGER NOT NULL,
    id_participante           INTEGER NOT NULL,
    importe_asignado_centimos INTEGER NOT NULL CHECK (importe_asignado_centimos >= 0),
    porcentaje                REAL CHECK (porcentaje IS NULL OR (porcentaje >= 0 AND porcentaje <= 100)),
    PRIMARY KEY (id_gasto, id_participante),
    FOREIGN KEY (id_gasto) REFERENCES gastos(id_gasto) ON DELETE CASCADE,
    FOREIGN KEY (id_participante) REFERENCES participantes(id_participante) ON DELETE RESTRICT
);

-- 6. Tabla LIQUIDACIONES (pagos entre miembros para saldar deudas)
CREATE TABLE IF NOT EXISTS liquidaciones (
    id_liquidacion    INTEGER PRIMARY KEY AUTOINCREMENT,
    id_grupo          INTEGER NOT NULL,
    id_pagador        INTEGER NOT NULL,
    id_receptor       INTEGER NOT NULL,
    importe_centimos  INTEGER NOT NULL CHECK (importe_centimos > 0),
    fecha_liquidacion TEXT NOT NULL DEFAULT (datetime('now')),
    notas             TEXT,
    CHECK (id_pagador <> id_receptor),
    FOREIGN KEY (id_grupo) REFERENCES grupos(id_grupo) ON DELETE RESTRICT,
    FOREIGN KEY (id_pagador) REFERENCES participantes(id_participante) ON DELETE RESTRICT,
    FOREIGN KEY (id_receptor) REFERENCES participantes(id_participante) ON DELETE RESTRICT
);

-- Índices de rendimiento para consultas frecuentes
CREATE INDEX IF NOT EXISTS idx_gastos_grupo_fecha ON gastos(id_grupo, fecha_gasto);
CREATE INDEX IF NOT EXISTS idx_gastos_pagador ON gastos(id_pagador);
CREATE INDEX IF NOT EXISTS idx_cuotas_participante ON cuotas_gasto(id_participante);
CREATE INDEX IF NOT EXISTS idx_liquidaciones_grupo ON liquidaciones(id_grupo, fecha_liquidacion);

-- 1. ELIMINAR BASE DE DATOS SI EXISTE
DROP DATABASE IF EXISTS plataforma_academica;

-- 2. CREAR BASE DE DATOS NUEVA
CREATE DATABASE plataforma_academica
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

-- 3. USAR LA BASE DE DATOS
USE plataforma_academica;

-- 4. CREAR TABLA ROL
CREATE TABLE rol (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(50) UNIQUE NOT NULL,
    descripcion VARCHAR(255)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 5. CREAR TABLA USUARIO
CREATE TABLE usuario (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    rol_id BIGINT,
    fecha_creacion DATETIME DEFAULT CURRENT_TIMESTAMP,
    activo BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (rol_id) REFERENCES rol(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 6. INSERTAR ROLES
INSERT INTO rol (id, nombre, descripcion) VALUES 
(1, 'ADMIN', 'Administrador del sistema'),
(2, 'PROFESOR', 'Profesor de la plataforma'),
(3, 'ESTUDIANTE', 'Estudiante de la plataforma');

-- 7. INSERTAR USUARIOS (CON LAS CREDENCIALES EXACTAS)
INSERT INTO usuario (id, nombre, email, password, rol_id, activo) VALUES 
(1, 'Admin Principal', 'admin@plataforma.com', 'admin123', 1, true),
(2, 'Profesor Ejemplo', 'profesor@plataforma.com', 'profesor123', 2, true),
(3, 'Estudiante Ejemplo', 'estudiante@plataforma.com', 'estudiante123', 3, true);

-- ============================================
-- VERIFICACIÓN DE DATOS
-- ============================================

-- 8. MOSTRAR TABLAS CREADAS
SELECT 'TABLAS CREADAS:' AS '';
SHOW TABLES;

-- 9. MOSTRAR ESTRUCTURA DE LAS TABLAS
SELECT 'ESTRUCTURA DE TABLA ROL:' AS '';
DESCRIBE rol;

SELECT 'ESTRUCTURA DE TABLA USUARIO:' AS '';
DESCRIBE usuario;

-- 10. VERIFICAR DATOS INSERTADOS
SELECT '=== DATOS DE ROLES ===' AS '';
SELECT * FROM rol;

SELECT '=== DATOS DE USUARIOS ===' AS '';
SELECT 
    u.id,
    u.nombre,
    u.email,
    u.password,
    r.nombre AS rol_nombre,
    DATE_FORMAT(u.fecha_creacion, '%Y-%m-%d %H:%i:%s') AS fecha_creacion,
    CASE WHEN u.activo = 1 THEN 'Activo' ELSE 'Inactivo' END AS estado
FROM usuario u
LEFT JOIN rol r ON u.rol_id = r.id
ORDER BY u.id;

-- 11. VERIFICACIÓN ESPECÍFICA PARA LOGIN
SELECT '=== VERIFICACIÓN PARA LOGIN ===' AS '';
SELECT 
    'admin@plataforma.com' AS email_esperado,
    (SELECT email FROM usuario WHERE id = 1) AS email_real,
    CASE 
        WHEN (SELECT email FROM usuario WHERE id = 1) = 'admin@plataforma.com' 
        THEN '✓ CORRECTO' 
        ELSE '✗ ERROR' 
    END AS estado_email_admin;

SELECT 
    'profesor@plataforma.com' AS email_esperado,
    (SELECT email FROM usuario WHERE id = 2) AS email_real,
    CASE 
        WHEN (SELECT email FROM usuario WHERE id = 2) = 'profesor@plataforma.com' 
        THEN '✓ CORRECTO' 
        ELSE '✗ ERROR' 
    END AS estado_email_profesor;

SELECT 
    'estudiante@plataforma.com' AS email_esperado,
    (SELECT email FROM usuario WHERE id = 3) AS email_real,
    CASE 
        WHEN (SELECT email FROM usuario WHERE id = 3) = 'estudiante@plataforma.com' 
        THEN '✓ CORRECTO' 
        ELSE '✗ ERROR' 
    END AS estado_email_estudiante;

-- 12. VERIFICACIÓN DE CONTRASEÑAS
SELECT '=== VERIFICACIÓN DE CONTRASEÑAS ===' AS '';
SELECT 
    u.email,
    u.password AS contraseña_almacenada,
    CASE 
        WHEN u.id = 1 AND u.password = 'admin123' THEN '✓ CORRECTA'
        WHEN u.id = 2 AND u.password = 'profesor123' THEN '✓ CORRECTA'
        WHEN u.id = 3 AND u.password = 'estudiante123' THEN '✓ CORRECTA'
        ELSE '✗ INCORRECTA'
    END AS estado_contraseña
FROM usuario u
ORDER BY u.id;

-- 13. CONSULTA DE PRUEBA PARA EL REPOSITORIO
SELECT '=== PRUEBA DE BÚSQUEDA POR EMAIL ===' AS '';
SELECT 
    'admin@plataforma.com' AS email_buscado,
    CASE 
        WHEN EXISTS (SELECT 1 FROM usuario WHERE email = 'admin@plataforma.com') 
        THEN '✓ ENCONTRADO' 
        ELSE '✗ NO ENCONTRADO' 
    END AS resultado;

SELECT 
    'profesor@plataforma.com' AS email_buscado,
    CASE 
        WHEN EXISTS (SELECT 1 FROM usuario WHERE email = 'profesor@plataforma.com') 
        THEN '✓ ENCONTRADO' 
        ELSE '✗ NO ENCONTRADO' 
    END AS resultado;

SELECT 
    'estudiante@plataforma.com' AS email_buscado,
    CASE 
        WHEN EXISTS (SELECT 1 FROM usuario WHERE email = 'estudiante@plataforma.com') 
        THEN '✓ ENCONTRADO' 
        ELSE '✗ NO ENCONTRADO' 
    END AS resultado;

-- 14. RESUMEN FINAL
SELECT '=== RESUMEN FINAL ===' AS '';
SELECT 
    'Base de Datos' AS item,
    'plataforma_academica' AS valor,
    '✓ CREADA' AS estado
UNION ALL
SELECT 
    'Tablas creadas',
    CONCAT(COUNT(*), ' tablas'),
    '✓ OK'
FROM information_schema.tables 
WHERE table_schema = 'plataforma_academica'
UNION ALL
SELECT 
    'Total roles',
    CONCAT(COUNT(*), ' roles'),
    '✓ OK'
FROM rol
UNION ALL
SELECT 
    'Total usuarios',
    CONCAT(COUNT(*), ' usuarios'),
    '✓ OK'
FROM usuario
UNION ALL
SELECT 
    'Login admin',
    'admin@plataforma.com / admin123',
    CASE 
        WHEN EXISTS (SELECT 1 FROM usuario WHERE email = 'admin@plataforma.com' AND password = 'admin123') 
        THEN '✓ LISTO' 
        ELSE '✗ ERROR' 
    END
UNION ALL
SELECT 
    'Login profesor',
    'profesor@plataforma.com / profesor123',
    CASE 
        WHEN EXISTS (SELECT 1 FROM usuario WHERE email = 'profesor@plataforma.com' AND password = 'profesor123') 
        THEN '✓ LISTO' 
        ELSE '✗ ERROR' 
    END
UNION ALL
SELECT 
    'Login estudiante',
    'estudiante@plataforma.com / estudiante123',
    CASE 
        WHEN EXISTS (SELECT 1 FROM usuario WHERE email = 'estudiante@plataforma.com' AND password = 'estudiante123') 
        THEN '✓ LISTO' 
        ELSE '✗ ERROR' 
    END;
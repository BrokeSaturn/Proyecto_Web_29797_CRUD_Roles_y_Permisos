-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost:3306
-- Tiempo de generación: 13-02-2026 a las 13:37:39
-- Versión del servidor: 8.0.44
-- Versión de PHP: 8.1.25

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `proyecto_29797`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `alumnos`
--

CREATE TABLE `alumnos` (
  `id_alumno` int NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `apellido` varchar(100) NOT NULL,
  `cedula` varchar(10) NOT NULL,
  `email` varchar(100) NOT NULL,
  `usuario` varchar(50) NOT NULL,
  `clave` varchar(255) NOT NULL,
  `fecha_nacimiento` date DEFAULT NULL,
  `direccion` varchar(200) DEFAULT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `estado` varchar(20) DEFAULT 'activo'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auditoria`
--

CREATE TABLE `auditoria` (
  `id_log` int NOT NULL,
  `id_user` int DEFAULT NULL,
  `usuario` varchar(50) DEFAULT NULL,
  `rol` varchar(50) DEFAULT NULL,
  `permisos` text,
  `accion` varchar(50) DEFAULT NULL,
  `detalle` text,
  `fecha` datetime DEFAULT CURRENT_TIMESTAMP,
  `ip` varchar(45) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Volcado de datos para la tabla `auditoria`
--

INSERT INTO `auditoria` (`id_log`, `id_user`, `usuario`, `rol`, `permisos`, `accion`, `detalle`, `fecha`, `ip`) VALUES
(1, 1, 'admin', 'Administrador', '[]', 'Login Admin', 'Ingreso al sistema: admin', '2026-02-13 00:10:01', '::1'),
(2, 1, 'admin', 'Administrador', '[]', 'Login Admin', 'Ingreso al sistema: admin', '2026-02-13 00:10:16', '::1'),
(3, 1, 'admin', 'Administrador', '[\"asignar_permisos\",\"calificar_notas\",\"crear_usuario\",\"editar_usuario\",\"eliminar_usuario\",\"gestionar_alumnos\",\"gestionar_cursos\",\"gestionar_roles\",\"matricular_alumnos\",\"ver_reportes\",\"ver_usuarios\"]', 'Login Admin', 'Ingreso al sistema: admin', '2026-02-13 00:11:51', '::1'),
(4, 1, 'admin', 'Administrador', '[\"asignar_permisos\",\"calificar_notas\",\"crear_usuario\",\"editar_usuario\",\"eliminar_usuario\",\"gestionar_alumnos\",\"gestionar_cursos\",\"gestionar_roles\",\"matricular_alumnos\",\"ver_reportes\",\"ver_usuarios\"]', 'Login Admin', 'Ingreso al sistema: admin', '2026-02-13 00:32:33', '::1'),
(5, 1, 'admin', 'Administrador', '[\"asignar_permisos\",\"calificar_notas\",\"crear_usuario\",\"editar_usuario\",\"eliminar_usuario\",\"gestionar_alumnos\",\"gestionar_cursos\",\"gestionar_roles\",\"matricular_alumnos\",\"ver_reportes\",\"ver_usuarios\"]', 'Login Admin', 'Ingreso al sistema: admin', '2026-02-13 00:34:04', '::1'),
(6, 1, 'admin', 'Administrador', '[\"asignar_permisos\",\"calificar_notas\",\"crear_usuario\",\"editar_usuario\",\"eliminar_usuario\",\"gestionar_alumnos\",\"gestionar_cursos\",\"gestionar_roles\",\"matricular_alumnos\",\"ver_reportes\",\"ver_usuarios\"]', 'Login Admin', 'Ingreso al sistema: admin', '2026-02-13 07:11:44', '::1');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cursos`
--

CREATE TABLE `cursos` (
  `id_curso` int NOT NULL,
  `nombre_curso` varchar(100) NOT NULL,
  `capacidad` int NOT NULL,
  `instructor` varchar(100) DEFAULT NULL,
  `especialidad` varchar(100) DEFAULT NULL,
  `estado_curso` enum('activo','inactivo') DEFAULT 'activo'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `notas`
--

CREATE TABLE `notas` (
  `id_nota` int NOT NULL,
  `id_user` int DEFAULT NULL,
  `id_alumno` int DEFAULT NULL,
  `id_curso` int NOT NULL,
  `nota1` decimal(4,2) DEFAULT '0.00',
  `nota2` decimal(4,2) DEFAULT '0.00',
  `nota3` decimal(4,2) DEFAULT '0.00',
  `promedio` decimal(4,2) DEFAULT '0.00',
  `supletorio` decimal(4,2) DEFAULT NULL,
  `estado_academico` varchar(20) DEFAULT 'Cursando'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `permisos`
--

CREATE TABLE `permisos` (
  `id_permiso` int NOT NULL,
  `nombre_clave` varchar(50) NOT NULL,
  `descripcion` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Volcado de datos para la tabla `permisos`
--

INSERT INTO `permisos` (`id_permiso`, `nombre_clave`, `descripcion`) VALUES
(1, 'ver_usuarios', 'Ver listado de usuarios'),
(2, 'crear_usuario', 'Registrar nuevos usuarios'),
(3, 'editar_usuario', 'Modificar usuarios existentes'),
(4, 'eliminar_usuario', 'Eliminar o desactivar usuarios'),
(5, 'gestionar_roles', 'Crear y ver roles'),
(6, 'asignar_permisos', 'Asignar permisos a los roles'),
(7, 'gestionar_cursos', 'Crear, editar y eliminar cursos'),
(8, 'matricular_alumnos', 'Asignar estudiantes a cursos'),
(9, 'calificar_notas', 'Registrar notas y supletorios'),
(10, 'ver_reportes', 'Ver y generar reportes PDF'),
(11, 'gestionar_alumnos', 'Registrar alumnos nuevos especificamente');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `rol`
--

CREATE TABLE `rol` (
  `id_rol` int NOT NULL,
  `nombre_rol` varchar(50) DEFAULT NULL,
  `descripcion_rol` varchar(100) DEFAULT NULL,
  `estado_rol` enum('activo','inactivo') DEFAULT 'activo'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Volcado de datos para la tabla `rol`
--

INSERT INTO `rol` (`id_rol`, `nombre_rol`, `descripcion_rol`, `estado_rol`) VALUES
(1, 'Administrador', NULL, 'activo');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `rol_permisos`
--

CREATE TABLE `rol_permisos` (
  `id_rol` int NOT NULL,
  `id_permiso` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Volcado de datos para la tabla `rol_permisos`
--

INSERT INTO `rol_permisos` (`id_rol`, `id_permiso`) VALUES
(1, 1),
(1, 2),
(1, 3),
(1, 4),
(1, 5),
(1, 6),
(1, 7),
(1, 8),
(1, 9),
(1, 10),
(1, 11);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id_user` int NOT NULL,
  `nombre_user` varchar(100) DEFAULT NULL,
  `apellido_user` varchar(100) DEFAULT NULL,
  `usuario_user` varchar(50) DEFAULT NULL,
  `cedula_user` varchar(10) DEFAULT NULL,
  `estado_user` enum('activo','inactivo') DEFAULT NULL,
  `clave_user` varchar(255) DEFAULT NULL,
  `id_rol` int DEFAULT NULL,
  `direccion_user` varchar(255) DEFAULT NULL,
  `telefono_user` varchar(20) DEFAULT NULL,
  `fecha_nacimiento` date DEFAULT NULL,
  `edad` int DEFAULT NULL,
  `intentos_fallidos` int DEFAULT '0',
  `bloqueo_hasta` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id_user`, `nombre_user`, `apellido_user`, `usuario_user`, `cedula_user`, `estado_user`, `clave_user`, `id_rol`, `direccion_user`, `telefono_user`, `fecha_nacimiento`, `edad`, `intentos_fallidos`, `bloqueo_hasta`) VALUES
(1, 'Super', 'Administrador', 'admin', '1700000000', 'activo', '$2y$10$JO6WvM1nDnsHPGhfbpvDQeEtrzzVesOD7mKsvMPuZuzBrrrp20tpa', 1, NULL, NULL, '2000-01-01', NULL, 0, NULL);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `alumnos`
--
ALTER TABLE `alumnos`
  ADD PRIMARY KEY (`id_alumno`),
  ADD UNIQUE KEY `cedula` (`cedula`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `usuario` (`usuario`);

--
-- Indices de la tabla `auditoria`
--
ALTER TABLE `auditoria`
  ADD PRIMARY KEY (`id_log`);

--
-- Indices de la tabla `cursos`
--
ALTER TABLE `cursos`
  ADD PRIMARY KEY (`id_curso`);

--
-- Indices de la tabla `notas`
--
ALTER TABLE `notas`
  ADD PRIMARY KEY (`id_nota`),
  ADD KEY `id_user` (`id_user`),
  ADD KEY `id_curso` (`id_curso`),
  ADD KEY `fk_notas_alumno` (`id_alumno`);

--
-- Indices de la tabla `permisos`
--
ALTER TABLE `permisos`
  ADD PRIMARY KEY (`id_permiso`),
  ADD UNIQUE KEY `nombre_clave` (`nombre_clave`);

--
-- Indices de la tabla `rol`
--
ALTER TABLE `rol`
  ADD PRIMARY KEY (`id_rol`);

--
-- Indices de la tabla `rol_permisos`
--
ALTER TABLE `rol_permisos`
  ADD PRIMARY KEY (`id_rol`,`id_permiso`),
  ADD KEY `id_permiso` (`id_permiso`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id_user`),
  ADD UNIQUE KEY `cedula_user` (`cedula_user`),
  ADD KEY `id_rol` (`id_rol`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `alumnos`
--
ALTER TABLE `alumnos`
  MODIFY `id_alumno` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `auditoria`
--
ALTER TABLE `auditoria`
  MODIFY `id_log` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `cursos`
--
ALTER TABLE `cursos`
  MODIFY `id_curso` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `notas`
--
ALTER TABLE `notas`
  MODIFY `id_nota` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `permisos`
--
ALTER TABLE `permisos`
  MODIFY `id_permiso` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT de la tabla `rol`
--
ALTER TABLE `rol`
  MODIFY `id_rol` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id_user` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `notas`
--
ALTER TABLE `notas`
  ADD CONSTRAINT `fk_notas_alumno` FOREIGN KEY (`id_alumno`) REFERENCES `alumnos` (`id_alumno`),
  ADD CONSTRAINT `notas_ibfk_1` FOREIGN KEY (`id_user`) REFERENCES `usuarios` (`id_user`),
  ADD CONSTRAINT `notas_ibfk_2` FOREIGN KEY (`id_curso`) REFERENCES `cursos` (`id_curso`);

--
-- Filtros para la tabla `rol_permisos`
--
ALTER TABLE `rol_permisos`
  ADD CONSTRAINT `rol_permisos_ibfk_1` FOREIGN KEY (`id_rol`) REFERENCES `rol` (`id_rol`) ON DELETE CASCADE,
  ADD CONSTRAINT `rol_permisos_ibfk_2` FOREIGN KEY (`id_permiso`) REFERENCES `permisos` (`id_permiso`) ON DELETE CASCADE;

--
-- Filtros para la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD CONSTRAINT `usuarios_ibfk_1` FOREIGN KEY (`id_rol`) REFERENCES `rol` (`id_rol`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

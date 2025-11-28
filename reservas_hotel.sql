-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 28-11-2025 a las 23:18:22
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `reservas_hotel`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `habitaciones`
--

CREATE TABLE `habitaciones` (
  `id_habitacion` int(11) NOT NULL,
  `id_hotel` int(11) NOT NULL,
  `tipo` varchar(100) NOT NULL,
  `precio_noche` decimal(10,2) NOT NULL,
  `disponible` tinyint(1) DEFAULT 1,
  `capacidad` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `habitaciones`
--

INSERT INTO `habitaciones` (`id_habitacion`, `id_hotel`, `tipo`, `precio_noche`, `disponible`, `capacidad`) VALUES
(1, 1, 'Doble Deluxe', 350000.00, 1, 2),
(2, 1, 'Suite Familiar', 480000.00, 1, 4),
(3, 2, 'Individual Económica', 200000.00, 1, 1),
(4, 3, 'Suite Panorámica', 500000.00, 1, 3),
(5, 4, 'Doble Estándar', 250000.00, 1, 2),
(6, 5, 'Suite Colonial', 400000.00, 1, 3),
(7, 6, 'Habitación Vista al Mar', 380000.00, 1, 2),
(8, 7, 'Eco Suite', 300000.00, 1, 2),
(9, 8, 'Habitación Campestre', 270000.00, 1, 2),
(10, 9, 'Suite Ejecutiva', 450000.00, 1, 3);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `hoteles`
--

CREATE TABLE `hoteles` (
  `id_hotel` int(11) NOT NULL,
  `nombre` varchar(150) NOT NULL,
  `direccion` varchar(255) NOT NULL,
  `ciudad` varchar(100) NOT NULL,
  `pais` varchar(100) NOT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `descripcion` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `hoteles`
--

INSERT INTO `hoteles` (`id_hotel`, `nombre`, `direccion`, `ciudad`, `pais`, `telefono`, `descripcion`) VALUES
(1, 'Hotel Caribe', 'Av. del Mar #45-20', 'Cartagena', 'Colombia', '3114567890', 'Hotel frente al mar con piscina y spa.'),
(2, 'Hotel Andino', 'Cra 10 #12-34', 'Bogotá', 'Colombia', '3102223344', 'Ubicado en el centro financiero de la ciudad.'),
(3, 'Hotel Nevado', 'Calle 5 #23-56', 'Manizales', 'Colombia', '3151112233', 'Hotel de montaña con vista panorámica.'),
(4, 'Hotel Pacífico', 'Carrera 8 #76-11', 'Buenaventura', 'Colombia', '3169988776', 'Ideal para viajes de negocios y descanso.'),
(5, 'Hotel Colonial', 'Calle Real #9-20', 'Popayán', 'Colombia', '3122233445', 'Arquitectura colonial y atención personalizada.'),
(6, 'Hotel Miramar', 'Calle 100 #8-45', 'Santa Marta', 'Colombia', '3181234567', 'Frente al mar con restaurante gourmet.'),
(7, 'Hotel Amazonia', 'Av. Leticia #4-15', 'Leticia', 'Colombia', '3199988776', 'Hotel ecológico en la selva amazónica.'),
(8, 'Hotel Llanero', 'Calle 7 #21-05', 'Villavicencio', 'Colombia', '3205678987', 'Hotel campestre con piscina y caballos.'),
(9, 'Hotel Antioqueño', 'Cra 43 #52-10', 'Medellín', 'Colombia', '3111112233', 'Céntrico y moderno, ideal para turistas.'),
(10, 'Hotel Dorado', 'Calle 15 #7-32', 'Cali', 'Colombia', '3134567890', 'Hotel familiar con desayuno incluido.');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pagos`
--

CREATE TABLE `pagos` (
  `id_pago` int(11) NOT NULL,
  `id_reserva` int(11) NOT NULL,
  `metodo_pago` enum('tarjeta','paypal','transferencia') NOT NULL,
  `monto` decimal(10,2) NOT NULL,
  `fecha_pago` date NOT NULL,
  `confirmado` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `pagos`
--

INSERT INTO `pagos` (`id_pago`, `id_reserva`, `metodo_pago`, `monto`, `fecha_pago`, `confirmado`) VALUES
(1, 1, 'tarjeta', 1400000.00, '2025-04-25', 1),
(2, 2, 'paypal', 2400000.00, '2025-05-08', 0),
(3, 3, 'tarjeta', 1000000.00, '2025-05-15', 1),
(4, 4, 'transferencia', 1500000.00, '2025-05-30', 0),
(5, 5, 'tarjeta', 1250000.00, '2025-06-01', 1),
(6, 6, 'paypal', 2000000.00, '2025-06-10', 1),
(7, 7, 'tarjeta', 1200000.00, '2025-06-15', 0),
(8, 8, 'transferencia', 1350000.00, '2025-06-22', 1),
(9, 9, 'paypal', 1800000.00, '2025-06-28', 1),
(10, 10, 'tarjeta', 2250000.00, '2025-07-05', 0);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `reservas`
--

CREATE TABLE `reservas` (
  `id_reserva` int(11) NOT NULL,
  `id_usuario` int(11) NOT NULL,
  `id_habitacion` int(11) NOT NULL,
  `fecha_inicio` date NOT NULL,
  `fecha_fin` date NOT NULL,
  `estado` enum('pendiente','confirmada','cancelada') DEFAULT 'pendiente'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `reservas`
--

INSERT INTO `reservas` (`id_reserva`, `id_usuario`, `id_habitacion`, `fecha_inicio`, `fecha_fin`, `estado`) VALUES
(1, 1, 1, '2025-05-01', '2025-05-05', 'confirmada'),
(2, 2, 2, '2025-05-10', '2025-05-15', 'pendiente'),
(3, 3, 3, '2025-05-20', '2025-05-25', 'confirmada'),
(4, 4, 4, '2025-06-01', '2025-06-03', 'cancelada'),
(5, 5, 5, '2025-06-05', '2025-06-10', 'confirmada'),
(6, 6, 6, '2025-06-15', '2025-06-20', 'confirmada'),
(7, 7, 7, '2025-06-18', '2025-06-22', 'pendiente'),
(8, 8, 8, '2025-06-25', '2025-06-30', 'pendiente'),
(9, 9, 9, '2025-07-01', '2025-07-05', 'confirmada'),
(10, 2, 10, '2025-07-10', '2025-07-15', 'pendiente');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id_usuario` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `apellido` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `contraseña` varchar(255) NOT NULL,
  `rol` enum('cliente','admin') DEFAULT 'cliente',
  `fecha_registro` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id_usuario`, `nombre`, `apellido`, `email`, `contraseña`, `rol`, `fecha_registro`) VALUES
(1, 'Carlos', 'Gómez', 'carlos.gomez@example.com', 'pass123', 'cliente', '2025-01-15'),
(2, 'María', 'López', 'maria.lopez@example.com', 'maria456', 'cliente', '2025-02-10'),
(3, 'Andrés', 'Pérez', 'andres.perez@example.com', 'andres789', 'cliente', '2025-03-02'),
(4, 'Laura', 'Ruiz', 'laura.ruiz@example.com', 'laura321', 'cliente', '2025-03-25'),
(5, 'Daniel', 'Martínez', 'daniel.martinez@example.com', 'daniel654', 'cliente', '2025-04-01'),
(6, 'Paula', 'Cano', 'paula.cano@example.com', 'paula741', 'cliente', '2025-04-12'),
(7, 'Jorge', 'Ramírez', 'jorge.ramirez@example.com', 'jorge963', 'cliente', '2025-05-20'),
(8, 'Sofía', 'García', 'sofia.garcia@example.com', 'sofia852', 'cliente', '2025-06-02'),
(9, 'Lucía', 'Mejía', 'lucia.mejia@example.com', 'lucia951', 'cliente', '2025-06-25'),
(10, 'Admin', 'Hotel', 'admin.hotel@example.com', 'admin2025', 'admin', '2025-01-01');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `habitaciones`
--
ALTER TABLE `habitaciones`
  ADD PRIMARY KEY (`id_habitacion`),
  ADD KEY `id_hotel` (`id_hotel`);

--
-- Indices de la tabla `hoteles`
--
ALTER TABLE `hoteles`
  ADD PRIMARY KEY (`id_hotel`);

--
-- Indices de la tabla `pagos`
--
ALTER TABLE `pagos`
  ADD PRIMARY KEY (`id_pago`),
  ADD KEY `id_reserva` (`id_reserva`);

--
-- Indices de la tabla `reservas`
--
ALTER TABLE `reservas`
  ADD PRIMARY KEY (`id_reserva`),
  ADD KEY `id_usuario` (`id_usuario`),
  ADD KEY `id_habitacion` (`id_habitacion`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id_usuario`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `habitaciones`
--
ALTER TABLE `habitaciones`
  MODIFY `id_habitacion` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `hoteles`
--
ALTER TABLE `hoteles`
  MODIFY `id_hotel` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `pagos`
--
ALTER TABLE `pagos`
  MODIFY `id_pago` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `reservas`
--
ALTER TABLE `reservas`
  MODIFY `id_reserva` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id_usuario` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `habitaciones`
--
ALTER TABLE `habitaciones`
  ADD CONSTRAINT `habitaciones_ibfk_1` FOREIGN KEY (`id_hotel`) REFERENCES `hoteles` (`id_hotel`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `pagos`
--
ALTER TABLE `pagos`
  ADD CONSTRAINT `pagos_ibfk_1` FOREIGN KEY (`id_reserva`) REFERENCES `reservas` (`id_reserva`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `reservas`
--
ALTER TABLE `reservas`
  ADD CONSTRAINT `reservas_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `reservas_ibfk_2` FOREIGN KEY (`id_habitacion`) REFERENCES `habitaciones` (`id_habitacion`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

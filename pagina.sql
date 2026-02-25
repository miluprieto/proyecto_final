-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 29-11-2024 a las 23:11:59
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
-- Base de datos: `pagina`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `comprobantes`
--

CREATE TABLE `comprobantes` (
  `id_comprobante` int(11) NOT NULL,
  `comprobante` varchar(100) NOT NULL,
  `cliente` varchar(30) NOT NULL,
  `id_turno` int(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `comprobantes`
--

INSERT INTO `comprobantes` (`id_comprobante`, `comprobante`, `cliente`, `id_turno`) VALUES
(35, 'fotos/WhatsAppImage2024-11-20at08.53.08.jpeg', '2', 88),
(36, 'fotos/WhatsAppImage2024-11-20at08.53.08.jpeg', '2', 89),
(37, 'fotos/WhatsAppImage2024-11-20at08.53.08.jpeg', '2', 90),
(38, 'fotos/WhatsAppImage2024-11-20at08.53.08.jpeg', '22', 94);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `imagenes`
--

CREATE TABLE `imagenes` (
  `id_categoria` int(11) NOT NULL,
  `foto` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `imagenes`
--

INSERT INTO `imagenes` (`id_categoria`, `foto`) VALUES
(1, 'fotos/peer.jpeg'),
(2, 'fotos/lifting.jpeg'),
(3, 'fotos/cejas.jpg'),
(4, 'fotos/secar.jpeg'),
(5, 'fotos/wallpaper-11.j'),
(6, 'fotos/po.png'),
(8, 'fotos/cejas.jpg'),
(9, 'fotos/cara1.png'),
(19, 'fotos/WhatsAppImage2'),
(20, 'fotos/peer.jpeg');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `registro`
--

CREATE TABLE `registro` (
  `id_usuario` int(11) NOT NULL,
  `nombre` varchar(30) NOT NULL,
  `apellido` varchar(30) NOT NULL,
  `contraseña` text NOT NULL,
  `correo` text NOT NULL,
  `telefono` int(10) NOT NULL,
  `rol` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `registro`
--

INSERT INTO `registro` (`id_usuario`, `nombre`, `apellido`, `contraseña`, `correo`, `telefono`, `rol`) VALUES
(1, 'Lorena ', 'Val', 'admin1', 'admin@admin.com', 2147483647, 1),
(2, 'ramona', 'flowers', '1234', 'lola@gmail.com', 9090, 0),
(3, 'loana', 'mandioca', '1234', 'loana@gmail.com', 2147483647, 0),
(5, 'victoria', 'riera', '1234', 'riera@gmail.com', 2147483647, 0),
(6, 'milagros', 'gimenez', '123', 'milagros@gmail.com', 2147483647, 0),
(7, 'milagros', 'fernandez', '123', 'milagros@gmail.com', 2147483647, 0),
(8, 'milagros', 'aguirre', '123', 'almendra@gmail.com', 2147483647, 0),
(9, 'Milagros', 'fabre', '123', 'mimiufabre@gmail.com', 2147483647, 0),
(10, 'Estela', 'Fabre', 'vivaperon', 'estelafabre@gmail.com', 2147483647, 0),
(11, 'Miguel', 'prieto', 'fevicmi', 'miguelangel@yahoo.com', 2147483647, 0),
(12, 'Belen', 'Cabana', 'nutricion', 'lic.Belencabana@gmail.com', 2147483647, 0),
(13, 'Mabel', 'Fabre', 'jose', 'mabelfabre@gmail.com', 2147483647, 0),
(14, 'Joaquin', 'Correa', 'AlmaClara', 'joaucorrea05@gmail.com', 2147483647, 0),
(15, 'Valentin', 'cattaneo', 'basquet', 'valencattaneo@gmail.com', 2147483647, 0),
(16, 'Fabricio', 'Contanzo', 'elfaber', 'fabriconz@gmail.com', 2147483647, 0),
(17, 'Celeste', 'gimenez', 'starykids', 'celes@gmail.com', 2147483647, 0),
(18, 'Abril', 'Gonzalez', 'fasolover', 'abrugnz@gmail.com', 2147483647, 0),
(19, 'Catalina', 'zanuttini', '123456789', 'cattaza@gmail.com', 2147483647, 0),
(20, 'Facundo', 'Paz', '989870', 'facuPaz@gmail.com', 2147483647, 0),
(21, 'Milagros', 'prieto', '123', 'mimiufabre@gmail.com', 8989, 0),
(22, 'Carina', 'Benitez', '123', 'carina@gmail.com', 23746282, 0),
(23, 'yamil', 'romero', '12345', 'yamilromero@gmail.com', 123456789, 0);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sevicio`
--

CREATE TABLE `sevicio` (
  `id_servicio` int(11) NOT NULL,
  `profesional` varchar(20) NOT NULL,
  `tipo` varchar(70) NOT NULL,
  `precio` int(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `sevicio`
--

INSERT INTO `sevicio` (`id_servicio`, `profesional`, `tipo`, `precio`) VALUES
(14, 'Lorena Valdez', 'Lifting', 18000),
(15, 'Lorena Valdez', 'Peluquería', 10000),
(16, 'Lorena Valdez', 'Perfilado de cejas', 13000),
(18, 'maipi', 'cejas', 6000);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `turno`
--

CREATE TABLE `turno` (
  `id` int(11) NOT NULL,
  `fecha` varchar(20) NOT NULL,
  `disponible` int(1) NOT NULL,
  `fk_cliente` int(11) NOT NULL,
  `servicio` varchar(30) NOT NULL,
  `fk_pago` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `turno`
--

INSERT INTO `turno` (`id`, `fecha`, `disponible`, `fk_cliente`, `servicio`, `fk_pago`) VALUES
(78, '2024-11-26 11:00', 1, 1, '14', ''),
(84, '2024-11-26 17:00', 1, 8, '15', 'efectivo'),
(85, '2024-11-26 18:00', 1, 15, '15', 'transferencia'),
(86, '2024-11-26 19:00', 1, 15, '14', 'transferencia'),
(87, '2024-11-26 20:00', 0, 0, '', ''),
(88, '2024-11-27 08:30', 1, 2, '15', 'transferencia'),
(89, '2024-11-27 09:30', 1, 2, '14', 'transferencia'),
(90, '2024-11-27 10:30', 1, 2, '15', 'transferencia'),
(91, '2024-11-27 11:30', 1, 2, '14', ''),
(92, '2024-11-28 08:30', 1, 1, '14', 'efectivo'),
(93, '2024-11-28 09:30', 1, 2, '14', ''),
(94, '2024-11-28 10:30', 0, 22, '14', 'transferencia'),
(95, '2024-11-28 11:30', 0, 0, '', ''),
(96, '2024-11-28 14:26', 0, 0, '', ''),
(97, '2024-11-28 15:26', 0, 0, '', ''),
(98, '2024-11-28 16:26', 0, 0, '', ''),
(99, '2024-11-28 17:26', 0, 0, '', ''),
(100, '2024-11-28 18:26', 0, 0, '', ''),
(101, '2024-11-28 19:26', 0, 0, '', ''),
(102, '2024-11-28 20:26', 0, 0, '', ''),
(103, '2024-11-29 14:26', 0, 0, '', ''),
(104, '2024-11-29 15:26', 0, 0, '', ''),
(105, '2024-11-29 16:26', 0, 0, '', ''),
(106, '2024-11-29 17:26', 0, 0, '', ''),
(107, '2024-11-29 18:26', 0, 0, '', ''),
(108, '2024-11-29 19:26', 0, 0, '', ''),
(109, '2024-11-29 20:26', 0, 0, '', '');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `comprobantes`
--
ALTER TABLE `comprobantes`
  ADD PRIMARY KEY (`id_comprobante`),
  ADD UNIQUE KEY `id_comprobante` (`id_comprobante`);

--
-- Indices de la tabla `imagenes`
--
ALTER TABLE `imagenes`
  ADD PRIMARY KEY (`id_categoria`);

--
-- Indices de la tabla `registro`
--
ALTER TABLE `registro`
  ADD PRIMARY KEY (`id_usuario`);

--
-- Indices de la tabla `sevicio`
--
ALTER TABLE `sevicio`
  ADD PRIMARY KEY (`id_servicio`),
  ADD UNIQUE KEY `id_servicio` (`id_servicio`),
  ADD UNIQUE KEY `tipo` (`tipo`);

--
-- Indices de la tabla `turno`
--
ALTER TABLE `turno`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `comprobantes`
--
ALTER TABLE `comprobantes`
  MODIFY `id_comprobante` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=39;

--
-- AUTO_INCREMENT de la tabla `imagenes`
--
ALTER TABLE `imagenes`
  MODIFY `id_categoria` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT de la tabla `registro`
--
ALTER TABLE `registro`
  MODIFY `id_usuario` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT de la tabla `sevicio`
--
ALTER TABLE `sevicio`
  MODIFY `id_servicio` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT de la tabla `turno`
--
ALTER TABLE `turno`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=110;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

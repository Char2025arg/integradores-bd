-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 09-09-2025 a las 22:35:55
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
-- Base de datos: `restaurante`
--
CREATE DATABASE IF NOT EXISTS `restaurante` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `restaurante`;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `menu`
--

CREATE TABLE `menu` (
  `id` int(11) NOT NULL,
  `producto` varchar(50) NOT NULL,
  `precio` decimal(10,2) NOT NULL,
  `stock` int(11) NOT NULL,
  `tipo` varchar(40) NOT NULL,
  `foto` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `menu`
--

INSERT INTO `menu` (`id`, `producto`, `precio`, `stock`, `tipo`, `foto`) VALUES
(1, 'Pastel de papa', 15.00, 10, 'comida', 'pasteldepapa.jpg'),
(2, 'Guiso de lentejas', 20.00, 15, 'comida', 'guisodelenteja.jpg'),
(3, 'Omelette', 9.00, 20, 'comida', 'omelette.jpg'),
(4, 'Empanada de queso', 3.00, 20, 'comida', 'empanadaqueso.jpg'),
(5, 'Empanada de chochlo', 3.00, 10, 'comida', 'empanadadechoclo.jpg'),
(6, 'Flan', 5.00, 10, 'postre', 'postre.jpg'),
(7, 'Helado', 3.00, 10, 'postre', 'postre.jpg'),
(8, 'ensalada', 28.20, 15, 'guarnicion', 'ensalada.jpg'),
(9, 'papas fritas', 7.00, 8, 'guarnicion', 'papasfritas.jpg'),
(10, 'pure de calabaza', 7.50, 5, 'guarnicion', 'puredecalabaza.jpg'),
(11, 'limonada', 5.00, 8, 'bebida', 'limonada.jpg'),
(12, 'pomelada', 5.00, 5, 'bebida', 'pomelada.jpg'),
(13, 'jugo de naranja', 8.00, 12, 'bebida', 'jugodenaranja.jpg'),
(14, 'jugo de maracuya', 8.00, 5, 'bebida', 'jugodemaracuya.jpg'),
(15, 'matambre a la pizza', 25.00, 5, 'comida', 'matambrealapizza.jpg'),
(16, 'ñoqui de papa', 10.00, 5, 'comida', 'ñoquidepapa.jpg'),
(17, 'ñoqui de calabaza', 10.00, 8, 'comida', 'ñoquidecalabaza.jpg'),
(18, 'tallarines de espinaca', 15.00, 10, 'comida', 'tallarinesdeespinaca'),
(19, 'agnolotis de ricota', 14.00, 9, 'comida', 'agnolotisdericota.jp'),
(20, 'berenjenas al escabeche', 5.00, 5, 'entrada', 'berenjenasalescabech');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `mesas`
--

CREATE TABLE `mesas` (
  `id` int(11) NOT NULL,
  `numero` int(11) NOT NULL,
  `reservado` varchar(40) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `mesas`
--

INSERT INTO `mesas` (`id`, `numero`, `reservado`) VALUES
(1, 4, 'NO'),
(2, 6, 'SI'),
(3, 1, 'NO'),
(4, 10, 'NO'),
(5, 7, 'NO');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `promociones`
--

CREATE TABLE `promociones` (
  `id` int(11) NOT NULL,
  `descuento` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `promociones`
--

INSERT INTO `promociones` (`id`, `descuento`) VALUES
(31, '2x1'),
(32, 'promocion primavera '),
(33, 'dias lunes 10% off'),
(34, 'viernes efectivo 15%'),
(35, 'fines semana 20%off'),
(36, 'cumpleaños 25%off');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuario`
--

CREATE TABLE `usuario` (
  `id` int(11) NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `nickname` varchar(50) NOT NULL,
  `password` varchar(40) NOT NULL,
  `correo` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuario`
--

INSERT INTO `usuario` (`id`, `nombre`, `nickname`, `password`, `correo`) VALUES
(1, 'Pablo Gomez', 'Pablo', '1234', 'pablogome@gmail.com'),
(2, 'Paula Garcia', 'Pao', '4321', 'paulagarcia@gmail.co'),
(3, 'Soledad Rodriguez', 'Sole', '64555', 'soledadrodriguez@gma'),
(4, 'Fabian Reynoso', 'Fabi', '12503', 'fabianreynoso@gmail.'),
(5, 'Karen Marino', 'Karen', '92221', 'karenmarino@gmail.co');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `venta`
--

CREATE TABLE `venta` (
  `id` int(11) NOT NULL,
  `fecha` date NOT NULL,
  `total` decimal(10,0) NOT NULL,
  `horario` time NOT NULL,
  `cantidad` int(11) NOT NULL,
  `comensales` int(11) NOT NULL,
  `estado` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `venta`
--

INSERT INTO `venta` (`id`, `fecha`, `total`, `horario`, `cantidad`, `comensales`, `estado`) VALUES
(1, '2025-09-08', 15, '15:36:00', 3, 4, 'pendiente'),
(2, '2025-09-08', 33, '15:36:00', 2, 4, 'pagado'),
(3, '2025-09-08', 45, '15:36:00', 2, 2, 'pendiente'),
(4, '2025-09-08', 115, '15:36:00', 2, 6, 'pagado'),
(5, '2025-09-08', 75, '15:36:00', 3, 5, 'pagado');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `menu`
--
ALTER TABLE `menu`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `mesas`
--
ALTER TABLE `mesas`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `promociones`
--
ALTER TABLE `promociones`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `usuario`
--
ALTER TABLE `usuario`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `venta`
--
ALTER TABLE `venta`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `menu`
--
ALTER TABLE `menu`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT de la tabla `mesas`
--
ALTER TABLE `mesas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `promociones`
--
ALTER TABLE `promociones`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT de la tabla `usuario`
--
ALTER TABLE `usuario`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `venta`
--
ALTER TABLE `venta`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

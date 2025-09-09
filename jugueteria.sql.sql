-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 09-09-2025 a las 22:35:06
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
-- Base de datos: `jugueteria`
--
CREATE DATABASE IF NOT EXISTS `jugueteria` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `jugueteria`;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categoria`
--

CREATE TABLE `categoria` (
  `id` int(11) NOT NULL,
  `nombre` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `categoria`
--

INSERT INTO `categoria` (`id`, `nombre`) VALUES
(1, 'aire libre'),
(2, 'electronica'),
(3, 'ladrillos y bloques'),
(4, 'peluches'),
(5, 'rodados');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `edades`
--

CREATE TABLE `edades` (
  `id` int(11) NOT NULL,
  `nombre` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `edades`
--

INSERT INTO `edades` (`id`, `nombre`) VALUES
(1, '0 a 12 meses'),
(2, '12 a 24 meses'),
(3, '2 a 4 años'),
(4, '5 a 7 años'),
(5, '3 a 5 años');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `empleados`
--

CREATE TABLE `empleados` (
  `id` int(11) NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `rol` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `empleados`
--

INSERT INTO `empleados` (`id`, `nombre`, `rol`) VALUES
(1, 'Javier garcia', 'Vendedor'),
(2, 'Fabiana Perez', 'Vendedora'),
(3, 'Raul Mendoza', 'Supervisor'),
(4, 'Cintia Barroza', 'Gerente'),
(5, 'Dalila Yañez', 'Cajera');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `marcas`
--

CREATE TABLE `marcas` (
  `id` int(11) NOT NULL,
  `nombre` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `marcas`
--

INSERT INTO `marcas` (`id`, `nombre`) VALUES
(1, 'Lecox'),
(2, 'Adidas'),
(3, 'Conbol'),
(4, 'Pupy'),
(5, 'Armaxx');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos`
--

CREATE TABLE `productos` (
  `id` int(11) NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `precio` int(11) NOT NULL,
  `stock` int(11) NOT NULL,
  `destacado` varchar(40) NOT NULL,
  `descripcion` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `productos`
--

INSERT INTO `productos` (`id`, `nombre`, `precio`, `stock`, `destacado`, `descripcion`) VALUES
(1, 'pelota', 15, 15, 'si', 'pelota de river'),
(2, 'paleta de ping pong', 15, 15, 'si', 'paleta 2 unidades'),
(3, 'pistola de agua', 25, 15, 'si', 'pistola amarilla recargable'),
(4, 'peluche unicornio', 35, 15, 'si', 'peluche grande con sonido'),
(5, 'mascara de dragon ball', 10, 15, 'si', 'mascara infantil '),
(6, 'espada samurai', 20, 15, 'si', 'espada simil samurai'),
(7, 'auto de carrera', 5, 15, 'si', 'auto ferrari rojo'),
(8, 'camion de carga', 27, 15, 'si', 'camion de carga gris oscuro'),
(9, 'juego de la oca', 35, 15, 'si', 'juego de mesa con accesorio'),
(10, 'tanque de guerra', 40, 15, 'si', 'tanque verde con soldado'),
(11, 'lego', 10, 15, 'si', 'balde de 50piezas'),
(12, 'triciclo de jirafa', 85, 15, 'si', 'triciclo con accesorio'),
(13, 'arco de futbol plegable', 95, 10, 'si', 'juego de arco doble'),
(14, 'flotador salvavidas infantil ', 10, 8, 'si', 'flotador disney minnie'),
(15, 'aro de basquet', 45, 1, 'si', 'aro nba infantil nyc'),
(16, 'set snorkel buceo', 37, 2, 'si', 'snorket azul marino'),
(17, 'pistola de pintura', 42, 4, 'si', 'pistola paint ball infantil '),
(18, 'set de playa', 55, 20, 'si', 'set playa 4 accesorios'),
(19, 'piloto para lluvia', 23, 3, 'si', 'piloto de lluevia y sombrilla'),
(20, 'pelota de tenis', 15, 15, 'si', 'pelota de tenis x 3');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuario`
--

CREATE TABLE `usuario` (
  `id` int(11) NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `nickname` varchar(50) NOT NULL,
  `pasword` varchar(40) NOT NULL,
  `correo` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuario`
--

INSERT INTO `usuario` (`id`, `nombre`, `nickname`, `pasword`, `correo`) VALUES
(11, 'PauloGomez', 'Paulo', '1234', 'paulog@gmail.com'),
(12, 'Paz Garcia', 'Paz', '4321', 'pazg@gmail.com'),
(13, 'Soledad Rodriguez', 'Sole', '64555', 'soledadr@gmail.com'),
(14, 'Fabiana Reynoso', 'Fabi', '12503', 'fabianr@gmail.com'),
(15, 'Karla Marino', 'Kar', '92221', 'karenm@gmail.com');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `categoria`
--
ALTER TABLE `categoria`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `edades`
--
ALTER TABLE `edades`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `empleados`
--
ALTER TABLE `empleados`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `marcas`
--
ALTER TABLE `marcas`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `productos`
--
ALTER TABLE `productos`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `usuario`
--
ALTER TABLE `usuario`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `categoria`
--
ALTER TABLE `categoria`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `edades`
--
ALTER TABLE `edades`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `empleados`
--
ALTER TABLE `empleados`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `marcas`
--
ALTER TABLE `marcas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `productos`
--
ALTER TABLE `productos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT de la tabla `usuario`
--
ALTER TABLE `usuario`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 04-11-2025 a las 17:23:07
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `equipos_app`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categoria`
--

CREATE TABLE `categoria` (
  `idCategoria` int(11) NOT NULL,
  `nombreCategoria` varchar(50) NOT NULL,
  `descrpcion` varchar(250) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `categoria`
--

INSERT INTO `categoria` (`idCategoria`, `nombreCategoria`, `descrpcion`) VALUES
(1, 'Prebenjamin', '5-7 años'),
(2, 'Benjamin', '8-9 años'),
(3, 'Alevin', '10-11 años'),
(4, 'Infantil', '12-13 años'),
(5, 'Cadete', '14-15 años'),
(6, 'Juvenil', '16-18 años'),
(7, 'Amateur', '18+ años');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `deporte`
--

CREATE TABLE `deporte` (
  `idDeporte` int(11) NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `descripcion` varchar(250) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `deporte`
--

INSERT INTO `deporte` (`idDeporte`, `nombre`, `descripcion`) VALUES
(1, 'Futbol', 'Deporte Futbol'),
(2, 'Baloncesto', 'Deporte Baloncesto'),
(3, 'Voleibol', 'Deporte Voleibol'),
(4, 'Ping Pong', 'Deporte Ping Pong'),
(5, 'Natacion', 'Deporte Natacion'),
(6, 'Atletismo', 'Deporte Atletismo'),
(7, 'Ciclismo', 'Deporte Ciclismo'),
(8, 'Tenis', 'Deporte Tenis'),
(9, 'Boxeo', 'Deporte Boxeo'),
(10, 'Karate', 'Deporte Karate'),
(11, 'Rugby', 'Deporte Rugby'),
(12, 'Hockey', 'Deporte Hockey'),
(13, 'Beisbol', 'Deporte Beisbol'),
(14, 'Gimnasia', 'Deporte Gimnasia');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `directivo`
--

CREATE TABLE `directivo` (
  `idUsuario` int(11) NOT NULL,
  `cargo` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `directivo`
--

INSERT INTO `directivo` (`idUsuario`, `cargo`) VALUES
(12, 'Dueño'),
(24, 'Presidente'),
(36, 'Gerente Deportivo'),
(48, 'Dueño'),
(60, 'Presidente'),
(72, 'Gerente Deportivo'),
(84, 'Dueño');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `directivoequipo`
--

CREATE TABLE `directivoequipo` (
  `idDirectivo` int(11) NOT NULL,
  `idEquipo` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `directivoequipo`
--

INSERT INTO `directivoequipo` (`idDirectivo`, `idEquipo`) VALUES
(12, 1),
(24, 2),
(36, 3),
(48, 4),
(60, 5),
(72, 6),
(84, 7);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `dispositivo`
--

CREATE TABLE `dispositivo` (
  `idDispositivo` int(11) NOT NULL,
  `serial` varchar(100) NOT NULL,
  `idTipo` int(11) DEFAULT NULL,
  `idMarca` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `dispositivo`
--

INSERT INTO `dispositivo` (`idDispositivo`, `serial`, `idTipo`, `idMarca`) VALUES
(1, 'SN0001', 3, 4),
(2, 'SN0002', 1, 3),
(3, 'SN0003', 4, 4),
(4, 'SN0004', 1, 1),
(5, 'SN0005', 1, 3),
(6, 'SN0006', 3, 1),
(7, 'SN0007', 2, 2),
(8, 'SN0008', 1, 1),
(9, 'SN0009', 2, 1),
(10, 'SN0010', 4, 4),
(11, 'SN0011', 3, 2),
(12, 'SN0012', 2, 1),
(13, 'SN0013', 3, 1),
(14, 'SN0014', 2, 2),
(15, 'SN0015', 3, 3),
(16, 'SN0016', 3, 3),
(17, 'SN0017', 2, 1),
(18, 'SN0018', 2, 3),
(19, 'SN0019', 2, 4),
(20, 'SN0020', 4, 4);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `entrenador`
--

CREATE TABLE `entrenador` (
  `idUsuario` int(11) NOT NULL,
  `cargo` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `entrenador`
--

INSERT INTO `entrenador` (`idUsuario`, `cargo`) VALUES
(11, NULL),
(23, NULL),
(35, NULL),
(47, NULL),
(59, NULL),
(71, NULL),
(83, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `entrenadorequipo`
--

CREATE TABLE `entrenadorequipo` (
  `idEntrenador` int(11) NOT NULL,
  `idEquipo` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `entrenadorequipo`
--

INSERT INTO `entrenadorequipo` (`idEntrenador`, `idEquipo`) VALUES
(11, 1),
(23, 2),
(35, 3),
(47, 4),
(59, 5),
(71, 6),
(83, 7);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `entrenamiento`
--

CREATE TABLE `entrenamiento` (
  `idEntrenamiento` int(11) NOT NULL,
  `fecha` date NOT NULL,
  `descripcion` varchar(250) NOT NULL,
  `idEquipo` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `entrenamiento`
--

INSERT INTO `entrenamiento` (`idEntrenamiento`, `fecha`, `descripcion`, `idEquipo`) VALUES
(1, '2025-11-04', 'Entrenamiento #1 equipo 1', 1),
(2, '2025-11-04', 'Entrenamiento #2 equipo 1', 1),
(3, '2025-11-04', 'Entrenamiento #1 equipo 2', 2),
(4, '2025-11-04', 'Entrenamiento #2 equipo 2', 2),
(5, '2025-11-04', 'Entrenamiento #1 equipo 3', 3),
(6, '2025-11-04', 'Entrenamiento #2 equipo 3', 3),
(7, '2025-11-04', 'Entrenamiento #1 equipo 4', 4),
(8, '2025-11-04', 'Entrenamiento #2 equipo 4', 4),
(9, '2025-11-04', 'Entrenamiento #1 equipo 5', 5),
(10, '2025-11-04', 'Entrenamiento #2 equipo 5', 5),
(11, '2025-11-04', 'Entrenamiento #1 equipo 6', 6),
(12, '2025-11-04', 'Entrenamiento #2 equipo 6', 6),
(13, '2025-11-04', 'Entrenamiento #1 equipo 7', 7),
(14, '2025-11-04', 'Entrenamiento #2 equipo 7', 7);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `equipo`
--

CREATE TABLE `equipo` (
  `idEquipo` int(11) NOT NULL,
  `nombre` varchar(150) NOT NULL,
  `idDeporte` int(11) DEFAULT NULL,
  `idCategoria` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `equipo`
--

INSERT INTO `equipo` (`idEquipo`, `nombre`, `idDeporte`, `idCategoria`) VALUES
(1, 'Prebenjamin FC', 1, 1),
(2, 'Benjamin FC', 1, 2),
(3, 'Alevin FC', 1, 3),
(4, 'Infantil FC', 1, 4),
(5, 'Cadete FC', 1, 5),
(6, 'Juvenil FC', 1, 6),
(7, 'Amateur FC', 1, 7);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `equipotorneo`
--

CREATE TABLE `equipotorneo` (
  `idEquipo` int(11) NOT NULL,
  `idTorneo` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `equipotorneo`
--

INSERT INTO `equipotorneo` (`idEquipo`, `idTorneo`) VALUES
(1, 1),
(2, 1),
(3, 1),
(4, 2),
(5, 2),
(6, 3),
(7, 3);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `factura`
--

CREATE TABLE `factura` (
  `idFactura` int(11) NOT NULL,
  `fecha` date DEFAULT NULL,
  `total` decimal(20,2) DEFAULT NULL,
  `idUsuario` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `facturaservicio`
--

CREATE TABLE `facturaservicio` (
  `idFactura` int(11) NOT NULL,
  `idServicio` int(11) NOT NULL,
  `cantidad` int(11) DEFAULT NULL,
  `subtotal` decimal(20,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `jugador`
--

CREATE TABLE `jugador` (
  `idUsuario` int(11) NOT NULL,
  `posicion` varchar(20) DEFAULT NULL,
  `dorsal` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `jugador`
--

INSERT INTO `jugador` (`idUsuario`, `posicion`, `dorsal`) VALUES
(1, 'Delantero', 60),
(2, 'Defensa', 55),
(3, 'Defensa', 95),
(4, 'Delantero', 31),
(5, 'Portero', 20),
(6, 'Delantero', 3),
(7, 'Defensa', 62),
(8, 'Portero', 66),
(9, 'Delantero', 92),
(10, 'Medio', 67),
(13, 'Defensa', 37),
(14, 'Delantero', 89),
(15, 'Defensa', 70),
(16, 'Portero', 27),
(17, 'Portero', 85),
(18, 'Delantero', 81),
(19, 'Defensa', 75),
(20, 'Defensa', 3),
(21, 'Medio', 60),
(22, 'Delantero', 17),
(25, 'Defensa', 88),
(26, 'Delantero', 17),
(27, 'Delantero', 27),
(28, 'Defensa', 60),
(29, 'Medio', 96),
(30, 'Portero', 88),
(31, 'Delantero', 10),
(32, 'Medio', 97),
(33, 'Delantero', 63),
(34, 'Defensa', 26),
(37, 'Portero', 28),
(38, 'Defensa', 93),
(39, 'Medio', 26),
(40, 'Defensa', 56),
(41, 'Defensa', 36),
(42, 'Medio', 82),
(43, 'Defensa', 36),
(44, 'Medio', 32),
(45, 'Medio', 86),
(46, 'Medio', 53),
(49, 'Delantero', 39),
(50, 'Medio', 52),
(51, 'Delantero', 36),
(52, 'Delantero', 19),
(53, 'Defensa', 36),
(54, 'Medio', 18),
(55, 'Delantero', 15),
(56, 'Delantero', 8),
(57, 'Medio', 25),
(58, 'Portero', 91),
(61, 'Portero', 17),
(62, 'Defensa', 89),
(63, 'Medio', 48),
(64, 'Medio', 11),
(65, 'Portero', 74),
(66, 'Medio', 6),
(67, 'Defensa', 36),
(68, 'Delantero', 40),
(69, 'Defensa', 29),
(70, 'Medio', 97),
(73, 'Portero', 84),
(74, 'Delantero', 30),
(75, 'Portero', 7),
(76, 'Delantero', 61),
(77, 'Delantero', 7),
(78, 'Delantero', 77),
(79, 'Delantero', 97),
(80, 'Defensa', 53),
(81, 'Delantero', 41),
(82, 'Medio', 5);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `jugadorequipo`
--

CREATE TABLE `jugadorequipo` (
  `idJugador` int(11) NOT NULL,
  `idEquipo` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `jugadorequipo`
--

INSERT INTO `jugadorequipo` (`idJugador`, `idEquipo`) VALUES
(1, 1),
(2, 1),
(3, 1),
(4, 1),
(5, 1),
(6, 1),
(7, 1),
(8, 1),
(9, 1),
(10, 1),
(13, 2),
(14, 2),
(15, 2),
(16, 2),
(17, 2),
(18, 2),
(19, 2),
(20, 2),
(21, 2),
(22, 2),
(25, 3),
(26, 3),
(27, 3),
(28, 3),
(29, 3),
(30, 3),
(31, 3),
(32, 3),
(33, 3),
(34, 3),
(37, 4),
(38, 4),
(39, 4),
(40, 4),
(41, 4),
(42, 4),
(43, 4),
(44, 4),
(45, 4),
(46, 4),
(49, 5),
(50, 5),
(51, 5),
(52, 5),
(53, 5),
(54, 5),
(55, 5),
(56, 5),
(57, 5),
(58, 5),
(61, 6),
(62, 6),
(63, 6),
(64, 6),
(65, 6),
(66, 6),
(67, 6),
(68, 6),
(69, 6),
(70, 6),
(73, 7),
(74, 7),
(75, 7),
(76, 7),
(77, 7),
(78, 7),
(79, 7),
(80, 7),
(81, 7),
(82, 7);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `jugador_meta`
--

CREATE TABLE `jugador_meta` (
  `idJugador` int(11) NOT NULL,
  `idMeta` int(11) NOT NULL,
  `cumplida` tinyint(1) DEFAULT 0,
  `fechaCumplimiento` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `jugador_meta`
--

INSERT INTO `jugador_meta` (`idJugador`, `idMeta`, `cumplida`, `fechaCumplimiento`) VALUES
(1, 1, 0, NULL),
(1, 2, 0, NULL),
(2, 1, 0, NULL),
(2, 2, 0, NULL),
(3, 1, 0, NULL),
(3, 2, 0, NULL),
(4, 1, 0, NULL),
(4, 2, 0, NULL),
(5, 1, 0, NULL),
(5, 2, 0, NULL),
(6, 1, 0, NULL),
(6, 2, 0, NULL),
(7, 1, 0, NULL),
(7, 2, 0, NULL),
(8, 1, 0, NULL),
(8, 2, 0, NULL),
(9, 1, 0, NULL),
(9, 2, 0, NULL),
(10, 1, 0, NULL),
(10, 2, 0, NULL),
(13, 1, 0, NULL),
(13, 2, 0, NULL),
(14, 1, 0, NULL),
(14, 2, 0, NULL),
(15, 1, 0, NULL),
(15, 2, 0, NULL),
(16, 1, 0, NULL),
(16, 2, 0, NULL),
(17, 1, 0, NULL),
(17, 2, 0, NULL),
(18, 1, 0, NULL),
(18, 2, 0, NULL),
(19, 1, 0, NULL),
(19, 2, 0, NULL),
(20, 1, 0, NULL),
(20, 2, 0, NULL),
(21, 1, 0, NULL),
(21, 2, 0, NULL),
(22, 1, 0, NULL),
(22, 2, 0, NULL),
(25, 1, 0, NULL),
(25, 2, 0, NULL),
(26, 1, 0, NULL),
(26, 2, 0, NULL),
(27, 1, 0, NULL),
(27, 2, 0, NULL),
(28, 1, 0, NULL),
(28, 2, 0, NULL),
(29, 1, 0, NULL),
(29, 2, 0, NULL),
(30, 1, 0, NULL),
(30, 2, 0, NULL),
(31, 1, 0, NULL),
(31, 2, 0, NULL),
(32, 1, 0, NULL),
(32, 2, 0, NULL),
(33, 1, 0, NULL),
(33, 2, 0, NULL),
(34, 1, 0, NULL),
(34, 2, 0, NULL),
(37, 1, 0, NULL),
(37, 2, 0, NULL),
(38, 1, 0, NULL),
(38, 2, 0, NULL),
(39, 1, 0, NULL),
(39, 2, 0, NULL),
(40, 1, 0, NULL),
(40, 2, 0, NULL),
(41, 1, 0, NULL),
(41, 2, 0, NULL),
(42, 1, 0, NULL),
(42, 2, 0, NULL),
(43, 1, 0, NULL),
(43, 2, 0, NULL),
(44, 1, 0, NULL),
(44, 2, 0, NULL),
(45, 1, 0, NULL),
(45, 2, 0, NULL),
(46, 1, 0, NULL),
(46, 2, 0, NULL),
(49, 1, 0, NULL),
(49, 2, 0, NULL),
(50, 1, 0, NULL),
(50, 2, 0, NULL),
(51, 1, 0, NULL),
(51, 2, 0, NULL),
(52, 1, 0, NULL),
(52, 2, 0, NULL),
(53, 1, 0, NULL),
(53, 2, 0, NULL),
(54, 1, 0, NULL),
(54, 2, 0, NULL),
(55, 1, 0, NULL),
(55, 2, 0, NULL),
(56, 1, 0, NULL),
(56, 2, 0, NULL),
(57, 1, 0, NULL),
(57, 2, 0, NULL),
(58, 1, 0, NULL),
(58, 2, 0, NULL),
(61, 1, 0, NULL),
(61, 2, 0, NULL),
(62, 1, 0, NULL),
(62, 2, 0, NULL),
(63, 1, 0, NULL),
(63, 2, 0, NULL),
(64, 1, 0, NULL),
(64, 2, 0, NULL),
(65, 1, 0, NULL),
(65, 2, 0, NULL),
(66, 1, 0, NULL),
(66, 2, 0, NULL),
(67, 1, 0, NULL),
(67, 2, 0, NULL),
(68, 1, 0, NULL),
(68, 2, 0, NULL),
(69, 1, 0, NULL),
(69, 2, 0, NULL),
(70, 1, 0, NULL),
(70, 2, 0, NULL),
(73, 1, 0, NULL),
(73, 2, 0, NULL),
(74, 1, 0, NULL),
(74, 2, 0, NULL),
(75, 1, 0, NULL),
(75, 2, 0, NULL),
(76, 1, 0, NULL),
(76, 2, 0, NULL),
(77, 1, 0, NULL),
(77, 2, 0, NULL),
(78, 1, 0, NULL),
(78, 2, 0, NULL),
(79, 1, 0, NULL),
(79, 2, 0, NULL),
(80, 1, 0, NULL),
(80, 2, 0, NULL),
(81, 1, 0, NULL),
(81, 2, 0, NULL),
(82, 1, 0, NULL),
(82, 2, 0, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `jugador_trofeo`
--

CREATE TABLE `jugador_trofeo` (
  `idJugador` int(11) NOT NULL,
  `idTrofeo` int(11) NOT NULL,
  `fechaEntrega` date DEFAULT curdate()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `jugador_trofeo`
--

INSERT INTO `jugador_trofeo` (`idJugador`, `idTrofeo`, `fechaEntrega`) VALUES
(1, 1, '2025-11-04'),
(2, 1, '2025-11-04'),
(3, 1, '2025-11-04'),
(4, 1, '2025-11-04'),
(5, 1, '2025-11-04'),
(6, 1, '2025-11-04'),
(7, 1, '2025-11-04'),
(8, 1, '2025-11-04'),
(9, 1, '2025-11-04'),
(10, 1, '2025-11-04');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `lugarpartido`
--

CREATE TABLE `lugarpartido` (
  `idLugarPartido` int(11) NOT NULL,
  `nombre` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `lugarpartido`
--

INSERT INTO `lugarpartido` (`idLugarPartido`, `nombre`) VALUES
(1, 'Estadio Municipal'),
(2, 'Cancha Norte'),
(3, 'Complejo Deportivo Central'),
(4, 'Polideportivo Sur');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `marcadispositivo`
--

CREATE TABLE `marcadispositivo` (
  `idMarca` int(11) NOT NULL,
  `nombre` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `marcadispositivo`
--

INSERT INTO `marcadispositivo` (`idMarca`, `nombre`) VALUES
(1, 'Garmin'),
(2, 'Polar'),
(3, 'Xiaomi'),
(4, 'Fitbit');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `meta`
--

CREATE TABLE `meta` (
  `idMeta` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `descripcion` varchar(255) DEFAULT NULL,
  `criterio` varchar(100) NOT NULL,
  `valorObjetivo` decimal(10,2) NOT NULL,
  `idTrofeo` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `meta`
--

INSERT INTO `meta` (`idMeta`, `nombre`, `descripcion`, `criterio`, `valorObjetivo`, `idTrofeo`) VALUES
(1, 'Pasos', 'Cumplir pasos objetivos', 'rendimiento', 10000.00, NULL),
(2, 'Ritmo', 'Mantener ritmo', 'ritmo cardiaco', 120.00, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `monitoreo`
--

CREATE TABLE `monitoreo` (
  `idDispositivo` int(11) NOT NULL,
  `idJugador` int(11) NOT NULL,
  `fecha` date NOT NULL,
  `rendimiento` decimal(10,2) NOT NULL,
  `pasos` int(11) DEFAULT NULL,
  `ritmoCardiaco` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `notificacion`
--

CREATE TABLE `notificacion` (
  `idNotificacion` int(11) NOT NULL,
  `idUsuario` int(11) NOT NULL,
  `titulo` varchar(100) NOT NULL,
  `mensaje` text NOT NULL,
  `fecha` timestamp NULL DEFAULT current_timestamp(),
  `leida` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `partido`
--

CREATE TABLE `partido` (
  `idPartido` int(11) NOT NULL,
  `fecha` date NOT NULL,
  `idLugar` int(11) DEFAULT NULL,
  `idTipo` int(11) DEFAULT NULL,
  `marcadorFinal` varchar(10) NOT NULL,
  `marcadorLocal` int(11) NOT NULL,
  `marcadorVisitante` int(11) NOT NULL,
  `idEquipoLocal` int(11) DEFAULT NULL,
  `idEquipoVisitante` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `partido`
--

INSERT INTO `partido` (`idPartido`, `fecha`, `idLugar`, `idTipo`, `marcadorFinal`, `marcadorLocal`, `marcadorVisitante`, `idEquipoLocal`, `idEquipoVisitante`) VALUES
(1, '2025-11-04', NULL, NULL, '0-0', 0, 0, 1, 6),
(2, '2025-11-04', NULL, NULL, '0-0', 0, 0, 4, 7),
(3, '2025-11-04', NULL, NULL, '0-0', 0, 0, 1, 7),
(4, '2025-11-04', NULL, NULL, '0-0', 0, 0, 2, 3),
(5, '2025-11-04', NULL, NULL, '0-0', 0, 0, 6, 7),
(6, '2025-11-04', NULL, NULL, '0-0', 0, 0, 4, 5),
(7, '2025-11-04', NULL, NULL, '0-0', 0, 0, 3, 7),
(8, '2025-11-04', NULL, NULL, '0-0', 0, 0, 3, 4),
(9, '2025-11-04', NULL, NULL, '0-0', 0, 0, 3, 6),
(10, '2025-11-04', NULL, NULL, '0-0', 0, 0, 3, 5);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tipodispositivo`
--

CREATE TABLE `tipodispositivo` (
  `idTipo` int(11) NOT NULL,
  `nombre` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `tipodispositivo`
--

INSERT INTO `tipodispositivo` (`idTipo`, `nombre`) VALUES
(1, 'Reloj inteligente'),
(2, 'Manilla deportiva'),
(3, 'GPS Tracker'),
(4, 'Pulsometro');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tipopartido`
--

CREATE TABLE `tipopartido` (
  `idTipoPartido` int(11) NOT NULL,
  `nombre` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `tipopartido`
--

INSERT INTO `tipopartido` (`idTipoPartido`, `nombre`) VALUES
(1, 'Amistoso'),
(2, 'Eliminatoria'),
(3, 'Final');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tiposervicio`
--

CREATE TABLE `tiposervicio` (
  `idServicio` int(11) NOT NULL,
  `nombreServicio` varchar(50) DEFAULT NULL,
  `descripcionServicio` varchar(250) DEFAULT NULL,
  `costo` decimal(20,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `tiposervicio`
--

INSERT INTO `tiposervicio` (`idServicio`, `nombreServicio`, `descripcionServicio`, `costo`) VALUES
(1, 'Mensualidad', 'Mensualidad para deportistas', 80000.00),
(2, 'Inscripcion Torneo', 'Inscripcion Torneo para deportistas', 150000.00),
(3, 'Compra Uniforme', 'Compra Uniforme para deportistas', 120000.00),
(4, 'Fisioterapia', 'Fisioterapia para deportistas', 90000.00);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tipotrofeo`
--

CREATE TABLE `tipotrofeo` (
  `idTipoTrofeo` int(11) NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `descripcion` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `tipotrofeo`
--

INSERT INTO `tipotrofeo` (`idTipoTrofeo`, `nombre`, `descripcion`) VALUES
(1, 'Campeon', 'Trofeo para los campeones');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `torneo`
--

CREATE TABLE `torneo` (
  `idTorneo` int(11) NOT NULL,
  `nombre` varchar(150) NOT NULL,
  `idCategoria` int(11) DEFAULT NULL,
  `fechaInicio` date NOT NULL,
  `fechaFin` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `torneo`
--

INSERT INTO `torneo` (`idTorneo`, `nombre`, `idCategoria`, `fechaInicio`, `fechaFin`) VALUES
(1, 'Torneo Verano', 5, '2025-11-04', '2025-12-04'),
(2, 'Torneo Invierno', 7, '2025-11-04', '2025-12-04'),
(3, 'Pretemporada', 7, '2025-11-04', '2025-12-04');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `trofeo`
--

CREATE TABLE `trofeo` (
  `idTrofeo` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `descripcion` varchar(255) DEFAULT NULL,
  `icono` varchar(255) DEFAULT NULL,
  `idTipoTrofeo` int(11) NOT NULL,
  `puntosOtorgados` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `trofeo`
--

INSERT INTO `trofeo` (`idTrofeo`, `nombre`, `descripcion`, `icono`, `idTipoTrofeo`, `puntosOtorgados`) VALUES
(1, 'Trofeo Torneo Verano', 'Premio al campeón del Torneo Verano', NULL, 1, 0),
(2, 'Trofeo Torneo Invierno', 'Premio al campeón del Torneo Invierno', NULL, 1, 0),
(3, 'Trofeo Pretemporada', 'Premio al campeón del Pretemporada', NULL, 1, 0);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `idUsuario` int(11) NOT NULL,
  `identificacion` varchar(10) NOT NULL,
  `primerNombre` varchar(20) NOT NULL,
  `segundoNombre` varchar(20) DEFAULT NULL,
  `primerApellido` varchar(20) NOT NULL,
  `segundoApellido` varchar(20) DEFAULT NULL,
  `email` varchar(150) NOT NULL,
  `contraseña` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`idUsuario`, `identificacion`, `primerNombre`, `segundoNombre`, `primerApellido`, `segundoApellido`, `email`, `contraseña`) VALUES
(1, '1001', 'Oscar', NULL, 'Sanchez', NULL, 'oscar.sanchez1@mail.com', '1234'),
(2, '1002', 'Pablo', NULL, 'Gomez', NULL, 'pablo.gomez2@mail.com', '1234'),
(3, '1003', 'Carlos', NULL, 'Rojas', NULL, 'carlos.rojas3@mail.com', '1234'),
(4, '1004', 'Pablo', NULL, 'Lopez', NULL, 'pablo.lopez4@mail.com', '1234'),
(5, '1005', 'Sergio', NULL, 'Martinez', NULL, 'sergio.martinez5@mail.com', '1234'),
(6, '1006', 'Carlos', NULL, 'Gomez', NULL, 'carlos.gomez6@mail.com', '1234'),
(7, '1007', 'Mario', NULL, 'Navarro', NULL, 'mario.navarro7@mail.com', '1234'),
(8, '1008', 'Pablo', NULL, 'Vargas', NULL, 'pablo.vargas8@mail.com', '1234'),
(9, '1009', 'Fernando', NULL, 'Sanchez', NULL, 'fernando.sanchez9@mail.com', '1234'),
(10, '1010', 'Jorge', NULL, 'Navarro', NULL, 'jorge.navarro10@mail.com', '1234'),
(11, '1011', 'Fernando', NULL, 'Navarro', NULL, 'fernando.navarro11@mail.com', '1234'),
(12, '1012', 'Carlos', NULL, 'Navarro', NULL, 'carlos.navarro12@mail.com', '1234'),
(13, '1013', 'David', NULL, 'Navarro', NULL, 'david.navarro13@mail.com', '1234'),
(14, '1014', 'Sergio', NULL, 'Lopez', NULL, 'sergio.lopez14@mail.com', '1234'),
(15, '1015', 'Daniel', NULL, 'Garcia', NULL, 'daniel.garcia15@mail.com', '1234'),
(16, '1016', 'Juan', NULL, 'Rodriguez', NULL, 'juan.rodriguez16@mail.com', '1234'),
(17, '1017', 'Carlos', NULL, 'Rodriguez', NULL, 'carlos.rodriguez17@mail.com', '1234'),
(18, '1018', 'Miguel', NULL, 'Rojas', NULL, 'miguel.rojas18@mail.com', '1234'),
(19, '1019', 'Pablo', NULL, 'Navarro', NULL, 'pablo.navarro19@mail.com', '1234'),
(20, '1020', 'Rafael', NULL, 'Rodriguez', NULL, 'rafael.rodriguez20@mail.com', '1234'),
(21, '1021', 'Oscar', NULL, 'Lopez', NULL, 'oscar.lopez21@mail.com', '1234'),
(22, '1022', 'Rafael', NULL, 'Navarro', NULL, 'rafael.navarro22@mail.com', '1234'),
(23, '1023', 'Pablo', NULL, 'Navarro', NULL, 'pablo.navarro23@mail.com', '1234'),
(24, '1024', 'Mario', NULL, 'Sanchez', NULL, 'mario.sanchez24@mail.com', '1234'),
(25, '1025', 'Oscar', NULL, 'Castro', NULL, 'oscar.castro25@mail.com', '1234'),
(26, '1026', 'Daniel', NULL, 'Ramirez', NULL, 'daniel.ramirez26@mail.com', '1234'),
(27, '1027', 'Sergio', NULL, 'Moreno', NULL, 'sergio.moreno27@mail.com', '1234'),
(28, '1028', 'Mario', NULL, 'Rodriguez', NULL, 'mario.rodriguez28@mail.com', '1234'),
(29, '1029', 'Jose', NULL, 'Prieto', NULL, 'jose.prieto29@mail.com', '1234'),
(30, '1030', 'Miguel', NULL, 'Prieto', NULL, 'miguel.prieto30@mail.com', '1234'),
(31, '1031', 'Carlos', NULL, 'Lopez', NULL, 'carlos.lopez31@mail.com', '1234'),
(32, '1032', 'Sergio', NULL, 'Rojas', NULL, 'sergio.rojas32@mail.com', '1234'),
(33, '1033', 'Jorge', NULL, 'Gomez', NULL, 'jorge.gomez33@mail.com', '1234'),
(34, '1034', 'Oscar', NULL, 'Navarro', NULL, 'oscar.navarro34@mail.com', '1234'),
(35, '1035', 'Pablo', NULL, 'Martinez', NULL, 'pablo.martinez35@mail.com', '1234'),
(36, '1036', 'Fernando', NULL, 'Moreno', NULL, 'fernando.moreno36@mail.com', '1234'),
(37, '1037', 'Andres', NULL, 'Perez', NULL, 'andres.perez37@mail.com', '1234'),
(38, '1038', 'Carlos', NULL, 'Rojas', NULL, 'carlos.rojas38@mail.com', '1234'),
(39, '1039', 'Luis', NULL, 'Lopez', NULL, 'luis.lopez39@mail.com', '1234'),
(40, '1040', 'Jose', NULL, 'Navarro', NULL, 'jose.navarro40@mail.com', '1234'),
(41, '1041', 'Oscar', NULL, 'Lopez', NULL, 'oscar.lopez41@mail.com', '1234'),
(42, '1042', 'Andres', NULL, 'Castro', NULL, 'andres.castro42@mail.com', '1234'),
(43, '1043', 'Luis', NULL, 'Lopez', NULL, 'luis.lopez43@mail.com', '1234'),
(44, '1044', 'Hector', NULL, 'Rojas', NULL, 'hector.rojas44@mail.com', '1234'),
(45, '1045', 'Daniel', NULL, 'Castro', NULL, 'daniel.castro45@mail.com', '1234'),
(46, '1046', 'Pablo', NULL, 'Ramirez', NULL, 'pablo.ramirez46@mail.com', '1234'),
(47, '1047', 'Sergio', NULL, 'Rodriguez', NULL, 'sergio.rodriguez47@mail.com', '1234'),
(48, '1048', 'Sergio', NULL, 'Ramirez', NULL, 'sergio.ramirez48@mail.com', '1234'),
(49, '1049', 'Sergio', NULL, 'Perez', NULL, 'sergio.perez49@mail.com', '1234'),
(50, '1050', 'Oscar', NULL, 'Navarro', NULL, 'oscar.navarro50@mail.com', '1234'),
(51, '1051', 'Jorge', NULL, 'Rojas', NULL, 'jorge.rojas51@mail.com', '1234'),
(52, '1052', 'Andres', NULL, 'Castro', NULL, 'andres.castro52@mail.com', '1234'),
(53, '1053', 'Pablo', NULL, 'Lopez', NULL, 'pablo.lopez53@mail.com', '1234'),
(54, '1054', 'Jose', NULL, 'Torres', NULL, 'jose.torres54@mail.com', '1234'),
(55, '1055', 'Juan', NULL, 'Vargas', NULL, 'juan.vargas55@mail.com', '1234'),
(56, '1056', 'Rafael', NULL, 'Prieto', NULL, 'rafael.prieto56@mail.com', '1234'),
(57, '1057', 'Andres', NULL, 'Rojas', NULL, 'andres.rojas57@mail.com', '1234'),
(58, '1058', 'Daniel', NULL, 'Torres', NULL, 'daniel.torres58@mail.com', '1234'),
(59, '1059', 'Miguel', NULL, 'Gomez', NULL, 'miguel.gomez59@mail.com', '1234'),
(60, '1060', 'Fernando', NULL, 'Lopez', NULL, 'fernando.lopez60@mail.com', '1234'),
(61, '1061', 'Jose', NULL, 'Ramirez', NULL, 'jose.ramirez61@mail.com', '1234'),
(62, '1062', 'Pablo', NULL, 'Vargas', NULL, 'pablo.vargas62@mail.com', '1234'),
(63, '1063', 'Rafael', NULL, 'Torres', NULL, 'rafael.torres63@mail.com', '1234'),
(64, '1064', 'Hector', NULL, 'Castro', NULL, 'hector.castro64@mail.com', '1234'),
(65, '1065', 'Oscar', NULL, 'Garcia', NULL, 'oscar.garcia65@mail.com', '1234'),
(66, '1066', 'Oscar', NULL, 'Torres', NULL, 'oscar.torres66@mail.com', '1234'),
(67, '1067', 'Miguel', NULL, 'Martinez', NULL, 'miguel.martinez67@mail.com', '1234'),
(68, '1068', 'Daniel', NULL, 'Moreno', NULL, 'daniel.moreno68@mail.com', '1234'),
(69, '1069', 'Fernando', NULL, 'Castro', NULL, 'fernando.castro69@mail.com', '1234'),
(70, '1070', 'Carlos', NULL, 'Vargas', NULL, 'carlos.vargas70@mail.com', '1234'),
(71, '1071', 'Andres', NULL, 'Garcia', NULL, 'andres.garcia71@mail.com', '1234'),
(72, '1072', 'Oscar', NULL, 'Torres', NULL, 'oscar.torres72@mail.com', '1234'),
(73, '1073', 'Oscar', NULL, 'Ramirez', NULL, 'oscar.ramirez73@mail.com', '1234'),
(74, '1074', 'Daniel', NULL, 'Moreno', NULL, 'daniel.moreno74@mail.com', '1234'),
(75, '1075', 'Carlos', NULL, 'Martinez', NULL, 'carlos.martinez75@mail.com', '1234'),
(76, '1076', 'Juan', NULL, 'Castro', NULL, 'juan.castro76@mail.com', '1234'),
(77, '1077', 'David', NULL, 'Castro', NULL, 'david.castro77@mail.com', '1234'),
(78, '1078', 'Hector', NULL, 'Navarro', NULL, 'hector.navarro78@mail.com', '1234'),
(79, '1079', 'Mario', NULL, 'Vargas', NULL, 'mario.vargas79@mail.com', '1234'),
(80, '1080', 'Jorge', NULL, 'Vargas', NULL, 'jorge.vargas80@mail.com', '1234'),
(81, '1081', 'Andres', NULL, 'Rodriguez', NULL, 'andres.rodriguez81@mail.com', '1234'),
(82, '1082', 'Pablo', NULL, 'Vargas', NULL, 'pablo.vargas82@mail.com', '1234'),
(83, '1083', 'David', NULL, 'Martinez', NULL, 'david.martinez83@mail.com', '1234'),
(84, '1084', 'Juan', NULL, 'Ramirez', NULL, 'juan.ramirez84@mail.com', '1234');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `categoria`
--
ALTER TABLE `categoria`
  ADD PRIMARY KEY (`idCategoria`);

--
-- Indices de la tabla `deporte`
--
ALTER TABLE `deporte`
  ADD PRIMARY KEY (`idDeporte`);

--
-- Indices de la tabla `directivo`
--
ALTER TABLE `directivo`
  ADD PRIMARY KEY (`idUsuario`);

--
-- Indices de la tabla `directivoequipo`
--
ALTER TABLE `directivoequipo`
  ADD PRIMARY KEY (`idDirectivo`,`idEquipo`),
  ADD KEY `idEquipo` (`idEquipo`);

--
-- Indices de la tabla `dispositivo`
--
ALTER TABLE `dispositivo`
  ADD PRIMARY KEY (`idDispositivo`),
  ADD KEY `idTipo` (`idTipo`),
  ADD KEY `idMarca` (`idMarca`);

--
-- Indices de la tabla `entrenador`
--
ALTER TABLE `entrenador`
  ADD PRIMARY KEY (`idUsuario`);

--
-- Indices de la tabla `entrenadorequipo`
--
ALTER TABLE `entrenadorequipo`
  ADD PRIMARY KEY (`idEntrenador`,`idEquipo`),
  ADD KEY `idEquipo` (`idEquipo`);

--
-- Indices de la tabla `entrenamiento`
--
ALTER TABLE `entrenamiento`
  ADD PRIMARY KEY (`idEntrenamiento`),
  ADD KEY `idEquipo` (`idEquipo`);

--
-- Indices de la tabla `equipo`
--
ALTER TABLE `equipo`
  ADD PRIMARY KEY (`idEquipo`),
  ADD KEY `idDeporte` (`idDeporte`),
  ADD KEY `idCategoria` (`idCategoria`);

--
-- Indices de la tabla `equipotorneo`
--
ALTER TABLE `equipotorneo`
  ADD PRIMARY KEY (`idEquipo`,`idTorneo`),
  ADD KEY `idTorneo` (`idTorneo`);

--
-- Indices de la tabla `factura`
--
ALTER TABLE `factura`
  ADD PRIMARY KEY (`idFactura`),
  ADD KEY `idUsuario` (`idUsuario`);

--
-- Indices de la tabla `facturaservicio`
--
ALTER TABLE `facturaservicio`
  ADD PRIMARY KEY (`idFactura`,`idServicio`),
  ADD KEY `idServicio` (`idServicio`);

--
-- Indices de la tabla `jugador`
--
ALTER TABLE `jugador`
  ADD PRIMARY KEY (`idUsuario`);

--
-- Indices de la tabla `jugadorequipo`
--
ALTER TABLE `jugadorequipo`
  ADD PRIMARY KEY (`idJugador`,`idEquipo`),
  ADD KEY `idEquipo` (`idEquipo`);

--
-- Indices de la tabla `jugador_meta`
--
ALTER TABLE `jugador_meta`
  ADD PRIMARY KEY (`idJugador`,`idMeta`),
  ADD KEY `idMeta` (`idMeta`);

--
-- Indices de la tabla `jugador_trofeo`
--
ALTER TABLE `jugador_trofeo`
  ADD PRIMARY KEY (`idJugador`,`idTrofeo`),
  ADD KEY `idTrofeo` (`idTrofeo`);

--
-- Indices de la tabla `lugarpartido`
--
ALTER TABLE `lugarpartido`
  ADD PRIMARY KEY (`idLugarPartido`);

--
-- Indices de la tabla `marcadispositivo`
--
ALTER TABLE `marcadispositivo`
  ADD PRIMARY KEY (`idMarca`);

--
-- Indices de la tabla `meta`
--
ALTER TABLE `meta`
  ADD PRIMARY KEY (`idMeta`),
  ADD KEY `idTrofeo` (`idTrofeo`);

--
-- Indices de la tabla `monitoreo`
--
ALTER TABLE `monitoreo`
  ADD PRIMARY KEY (`idDispositivo`,`idJugador`,`fecha`),
  ADD KEY `idJugador` (`idJugador`);

--
-- Indices de la tabla `notificacion`
--
ALTER TABLE `notificacion`
  ADD PRIMARY KEY (`idNotificacion`),
  ADD KEY `idUsuario` (`idUsuario`);

--
-- Indices de la tabla `partido`
--
ALTER TABLE `partido`
  ADD PRIMARY KEY (`idPartido`),
  ADD KEY `idLugar` (`idLugar`),
  ADD KEY `idTipo` (`idTipo`),
  ADD KEY `idEquipoLocal` (`idEquipoLocal`),
  ADD KEY `idEquipoVisitante` (`idEquipoVisitante`);

--
-- Indices de la tabla `tipodispositivo`
--
ALTER TABLE `tipodispositivo`
  ADD PRIMARY KEY (`idTipo`);

--
-- Indices de la tabla `tipopartido`
--
ALTER TABLE `tipopartido`
  ADD PRIMARY KEY (`idTipoPartido`);

--
-- Indices de la tabla `tiposervicio`
--
ALTER TABLE `tiposervicio`
  ADD PRIMARY KEY (`idServicio`);

--
-- Indices de la tabla `tipotrofeo`
--
ALTER TABLE `tipotrofeo`
  ADD PRIMARY KEY (`idTipoTrofeo`),
  ADD UNIQUE KEY `nombre` (`nombre`);

--
-- Indices de la tabla `torneo`
--
ALTER TABLE `torneo`
  ADD PRIMARY KEY (`idTorneo`),
  ADD KEY `idCategoria` (`idCategoria`);

--
-- Indices de la tabla `trofeo`
--
ALTER TABLE `trofeo`
  ADD PRIMARY KEY (`idTrofeo`),
  ADD KEY `idTipoTrofeo` (`idTipoTrofeo`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`idUsuario`),
  ADD UNIQUE KEY `identificacion` (`identificacion`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `categoria`
--
ALTER TABLE `categoria`
  MODIFY `idCategoria` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de la tabla `deporte`
--
ALTER TABLE `deporte`
  MODIFY `idDeporte` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT de la tabla `dispositivo`
--
ALTER TABLE `dispositivo`
  MODIFY `idDispositivo` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT de la tabla `entrenamiento`
--
ALTER TABLE `entrenamiento`
  MODIFY `idEntrenamiento` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT de la tabla `equipo`
--
ALTER TABLE `equipo`
  MODIFY `idEquipo` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de la tabla `factura`
--
ALTER TABLE `factura`
  MODIFY `idFactura` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `lugarpartido`
--
ALTER TABLE `lugarpartido`
  MODIFY `idLugarPartido` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `marcadispositivo`
--
ALTER TABLE `marcadispositivo`
  MODIFY `idMarca` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `meta`
--
ALTER TABLE `meta`
  MODIFY `idMeta` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `notificacion`
--
ALTER TABLE `notificacion`
  MODIFY `idNotificacion` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `partido`
--
ALTER TABLE `partido`
  MODIFY `idPartido` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `tipodispositivo`
--
ALTER TABLE `tipodispositivo`
  MODIFY `idTipo` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `tipopartido`
--
ALTER TABLE `tipopartido`
  MODIFY `idTipoPartido` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `tiposervicio`
--
ALTER TABLE `tiposervicio`
  MODIFY `idServicio` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `tipotrofeo`
--
ALTER TABLE `tipotrofeo`
  MODIFY `idTipoTrofeo` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `torneo`
--
ALTER TABLE `torneo`
  MODIFY `idTorneo` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `trofeo`
--
ALTER TABLE `trofeo`
  MODIFY `idTrofeo` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `idUsuario` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=85;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `directivo`
--
ALTER TABLE `directivo`
  ADD CONSTRAINT `directivo_ibfk_1` FOREIGN KEY (`idUsuario`) REFERENCES `usuarios` (`idUsuario`);

--
-- Filtros para la tabla `directivoequipo`
--
ALTER TABLE `directivoequipo`
  ADD CONSTRAINT `directivoEquipo_ibfk_1` FOREIGN KEY (`idDirectivo`) REFERENCES `directivo` (`idUsuario`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `directivoEquipo_ibfk_2` FOREIGN KEY (`idEquipo`) REFERENCES `equipo` (`idEquipo`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `dispositivo`
--
ALTER TABLE `dispositivo`
  ADD CONSTRAINT `dispositivo_ibfk_1` FOREIGN KEY (`idTipo`) REFERENCES `tipodispositivo` (`idTipo`),
  ADD CONSTRAINT `dispositivo_ibfk_2` FOREIGN KEY (`idMarca`) REFERENCES `marcadispositivo` (`idMarca`);

--
-- Filtros para la tabla `entrenador`
--
ALTER TABLE `entrenador`
  ADD CONSTRAINT `entrenador_ibfk_1` FOREIGN KEY (`idUsuario`) REFERENCES `usuarios` (`idUsuario`);

--
-- Filtros para la tabla `entrenadorequipo`
--
ALTER TABLE `entrenadorequipo`
  ADD CONSTRAINT `entrenadorEquipo_ibfk_1` FOREIGN KEY (`idEntrenador`) REFERENCES `entrenador` (`idUsuario`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `entrenadorEquipo_ibfk_2` FOREIGN KEY (`idEquipo`) REFERENCES `equipo` (`idEquipo`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `entrenamiento`
--
ALTER TABLE `entrenamiento`
  ADD CONSTRAINT `entrenamiento_ibfk_1` FOREIGN KEY (`idEquipo`) REFERENCES `equipo` (`idEquipo`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `equipo`
--
ALTER TABLE `equipo`
  ADD CONSTRAINT `equipo_ibfk_1` FOREIGN KEY (`idDeporte`) REFERENCES `deporte` (`idDeporte`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `equipo_ibfk_2` FOREIGN KEY (`idCategoria`) REFERENCES `categoria` (`idCategoria`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `equipotorneo`
--
ALTER TABLE `equipotorneo`
  ADD CONSTRAINT `equipoTorneo_ibfk_1` FOREIGN KEY (`idEquipo`) REFERENCES `equipo` (`idEquipo`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `equipoTorneo_ibfk_2` FOREIGN KEY (`idTorneo`) REFERENCES `torneo` (`idTorneo`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `factura`
--
ALTER TABLE `factura`
  ADD CONSTRAINT `factura_ibfk_1` FOREIGN KEY (`idUsuario`) REFERENCES `usuarios` (`idUsuario`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `facturaservicio`
--
ALTER TABLE `facturaservicio`
  ADD CONSTRAINT `facturaServicio_ibfk_1` FOREIGN KEY (`idFactura`) REFERENCES `factura` (`idFactura`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `facturaServicio_ibfk_2` FOREIGN KEY (`idServicio`) REFERENCES `tiposervicio` (`idServicio`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `jugador`
--
ALTER TABLE `jugador`
  ADD CONSTRAINT `jugador_ibfk_1` FOREIGN KEY (`idUsuario`) REFERENCES `usuarios` (`idUsuario`);

--
-- Filtros para la tabla `jugadorequipo`
--
ALTER TABLE `jugadorequipo`
  ADD CONSTRAINT `jugadorEquipo_ibfk_1` FOREIGN KEY (`idJugador`) REFERENCES `jugador` (`idUsuario`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `jugadorEquipo_ibfk_2` FOREIGN KEY (`idEquipo`) REFERENCES `equipo` (`idEquipo`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `jugador_meta`
--
ALTER TABLE `jugador_meta`
  ADD CONSTRAINT `jugador_meta_ibfk_1` FOREIGN KEY (`idJugador`) REFERENCES `jugador` (`idUsuario`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `jugador_meta_ibfk_2` FOREIGN KEY (`idMeta`) REFERENCES `meta` (`idMeta`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `jugador_trofeo`
--
ALTER TABLE `jugador_trofeo`
  ADD CONSTRAINT `jugador_trofeo_ibfk_1` FOREIGN KEY (`idJugador`) REFERENCES `jugador` (`idUsuario`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `jugador_trofeo_ibfk_2` FOREIGN KEY (`idTrofeo`) REFERENCES `trofeo` (`idTrofeo`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `meta`
--
ALTER TABLE `meta`
  ADD CONSTRAINT `meta_ibfk_1` FOREIGN KEY (`idTrofeo`) REFERENCES `trofeo` (`idTrofeo`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Filtros para la tabla `monitoreo`
--
ALTER TABLE `monitoreo`
  ADD CONSTRAINT `monitoreo_ibfk_1` FOREIGN KEY (`idDispositivo`) REFERENCES `dispositivo` (`idDispositivo`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `monitoreo_ibfk_2` FOREIGN KEY (`idJugador`) REFERENCES `jugador` (`idUsuario`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `notificacion`
--
ALTER TABLE `notificacion`
  ADD CONSTRAINT `notificacion_ibfk_1` FOREIGN KEY (`idUsuario`) REFERENCES `usuarios` (`idUsuario`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `partido`
--
ALTER TABLE `partido`
  ADD CONSTRAINT `partido_ibfk_1` FOREIGN KEY (`idLugar`) REFERENCES `lugarpartido` (`idLugarPartido`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `partido_ibfk_2` FOREIGN KEY (`idTipo`) REFERENCES `tipopartido` (`idTipoPartido`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `partido_ibfk_3` FOREIGN KEY (`idEquipoLocal`) REFERENCES `equipo` (`idEquipo`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `partido_ibfk_4` FOREIGN KEY (`idEquipoVisitante`) REFERENCES `equipo` (`idEquipo`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `torneo`
--
ALTER TABLE `torneo`
  ADD CONSTRAINT `torneo_ibfk_1` FOREIGN KEY (`idCategoria`) REFERENCES `categoria` (`idCategoria`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `trofeo`
--
ALTER TABLE `trofeo`
  ADD CONSTRAINT `trofeo_ibfk_1` FOREIGN KEY (`idTipoTrofeo`) REFERENCES `tipotrofeo` (`idTipoTrofeo`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

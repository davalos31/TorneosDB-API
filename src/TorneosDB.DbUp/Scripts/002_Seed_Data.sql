-- ============================================================
-- DATOS INICIALES (SEED) - CATALOGOS Y CONFIGURACION BASE
-- Se ejecuta despues de 001_Schema_Initial.sql
-- No crea base de datos ni usa transacciones incompatibles:
-- solo INSERTs sobre tablas ya existentes.
-- ============================================================

-- ============================================================
-- tipos_documento (RF 1.1)
-- ============================================================
INSERT INTO tipos_documento (codigo, nombre, descripcion, patron_validacion, activo) VALUES
('CEDULA',       'Cedula de Ciudadania', 'Documento de identidad nacional', '^[0-9]{6,10}$', 1),
('PASAPORTE',    'Pasaporte',            'Documento de identidad internacional', '^[A-Z0-9]{6,12}$', 1),
('TARJETA_ID',   'Tarjeta de Identidad', 'Documento para menores de edad', '^[0-9]{6,11}$', 1),
('DNI',          'Documento Nacional de Identidad', 'Documento de identidad (otros paises)', '^[0-9]{6,10}$', 1),
('CEDULA_EXTR',  'Cedula de Extranjeria', 'Documento de identidad para extranjeros residentes', '^[A-Z0-9]{6,12}$', 1);
GO

-- ============================================================
-- tipos_usuario (categoria general de la cuenta)
-- ============================================================
INSERT INTO tipos_usuario (codigo, nombre, descripcion, activo) VALUES
('REGULAR', 'Usuario Regular', 'Cuenta estandar registrada en la plataforma (RF 1.1)', 1);
GO

-- ============================================================
-- tipos_rol (RF 1.6) - Roles acumulables, JUGADOR es el rol base
-- ============================================================
INSERT INTO tipos_rol (codigo, nombre, descripcion, nivel_jerarquia, es_rol_base, activo) VALUES
('JUGADOR',    'Jugador',            'Rol base asignado a todo usuario registrado (RF 1.1)', 1, 1, 1),
('CAPITAN',    'Capitan',            'Jugador designado como capitan de un equipo (RF 3.1)', 2, 0, 1),
('ARBITRO',    'Arbitro',            'Usuario habilitado para dirigir partidos (RF 1.7, 1.8)', 3, 0, 1),
('SUBADMIN',   'Subadministrador',   'Administrador con permisos limitados (verificaciones, aprobaciones)', 4, 0, 1),
('ADMIN',      'Administrador',      'Administrador de torneos con permisos amplios', 5, 0, 1),
('SUPERADMIN', 'Super Administrador','Maximo nivel de permisos sobre la plataforma', 6, 0, 1);
GO

-- ============================================================
-- deportes (RF 2.1, 4.3)
-- ============================================================
INSERT INTO deportes (codigo, nombre, descripcion, jugadores_por_equipo, permite_empate, tiempo_partido_minutos, tiempo_medio_tiempo_minutos, permite_prorroga, tiempo_prorroga_minutos, permite_penales, activo) VALUES
('FUTBOL',      'Futbol',              'Futbol 11 jugadores', 11, 1, 90, 15, 1, 30, 1, 1),
('FUTSAL',      'Futbol Sala (Futsal)','Futbol sala 5 jugadores',  5, 1, 40, 10, 1, 10, 1, 1),
('FUTBOL7',     'Futbol 7',            'Futbol reducido 7 jugadores', 7, 1, 60, 10, 1, 20, 1, 1),
('BALONCESTO',  'Baloncesto',          'Baloncesto 5 jugadores', 5, 0, 40, 10, 1, 5, 0, 1),
('VOLEIBOL',    'Voleibol',            'Voleibol 6 jugadores',   6, 0, 0, 0, 0, 0, 0, 1);
GO

-- ============================================================
-- tipos_formato_torneo (RF 2.1)
-- ============================================================
INSERT INTO tipos_formato_torneo (codigo, nombre, descripcion, activo) VALUES
('LIGA',                  'Liga (Todos contra Todos)',    'Formato de liga con tabla de posiciones', 1),
('ELIMINATORIA',          'Eliminatoria Directa',         'Formato de bracket con eliminacion directa', 1),
('GRUPOS_ELIMINATORIA',   'Grupos + Eliminatoria',        'Fase de grupos seguida de eliminatoria directa', 1);
GO

-- ============================================================
-- fases_torneo_catalogo (RF 2.1)
-- ============================================================
INSERT INTO fases_torneo_catalogo (codigo, nombre, orden, equipos_requeridos, descripcion, activo) VALUES
('GRUPOS',          'Fase de Grupos',       1, NULL, 'Fase de grupos previa a la eliminatoria', 1),
('DIECISEISAVOS',   'Dieciseisavos de Final', 2, 32, 'Ronda de 32 equipos', 1),
('OCTAVOS',         'Octavos de Final',     3, 16, 'Ronda de 16 equipos', 1),
('CUARTOS',         'Cuartos de Final',     4, 8,  'Ronda de 8 equipos', 1),
('SEMIFINAL',       'Semifinal',            5, 4,  'Ronda de 4 equipos', 1),
('TERCER_LUGAR',    'Partido por el Tercer Lugar', 6, 2, 'Definicion del tercer puesto', 1),
('FINAL',           'Final',                7, 2,  'Partido definitorio del torneo', 1);
GO

-- ============================================================
-- tipos_notificacion (RF 7.1) - segun eventos listados en el RF
-- ============================================================
INSERT INTO tipos_notificacion (codigo, nombre, descripcion, categoria, prioridad, activo) VALUES
('REGISTRO_EXITOSO',        'Registro exitoso',              'Confirmacion de creacion de cuenta', 'CUENTA',   'MEDIA', 1),
('NUEVO_ROL',                'Nuevo rol asignado',            'Se asigno un nuevo rol al usuario', 'CUENTA',   'MEDIA', 1),
('EQUIPO_INSCRITO',          'Equipo inscrito',               'Confirmacion de inscripcion de equipo', 'TORNEO',   'MEDIA', 1),
('EQUIPO_APROBADO',          'Equipo aprobado',               'El equipo fue aprobado en el torneo', 'TORNEO',   'ALTA', 1),
('EQUIPO_RECHAZADO',         'Equipo rechazado',              'El equipo fue rechazado del torneo', 'TORNEO',   'ALTA', 1),
('JUGADOR_AGREGADO',         'Agregado a un equipo',          'El jugador fue agregado a la plantilla', 'EQUIPO',   'MEDIA', 1),
('PARTIDO_PROGRAMADO',       'Partido programado',            'Se programo un nuevo partido', 'PARTIDO',  'MEDIA', 1),
('PARTIDO_REPROGRAMADO',     'Partido reprogramado',          'Un partido cambio de fecha/hora', 'PARTIDO',  'ALTA', 1),
('RESULTADO_PARTIDO',        'Resultado de partido',          'Resultado oficial de un partido finalizado', 'PARTIDO',  'MEDIA', 1),
('MULTA_APLICADA',           'Multa aplicada',                'Se aplico una multa al equipo/jugador', 'FINANZAS', 'ALTA', 1),
('MULTA_VENCIMIENTO',        'Vencimiento de pago de multa',  'Recordatorio de plazo de pago proximo a vencer', 'FINANZAS', 'ALTA', 1),
('SUSPENSION_JUGADOR',       'Suspension de jugador',         'El jugador fue suspendido', 'DISCIPLINA','ALTA', 1),
('ANUNCIO_ADMIN',            'Anuncio del administrador',     'Comunicado enviado por el administrador', 'COMUNICACION','MEDIA', 1),
('INICIO_TORNEO',            'Inicio de torneo',              'El torneo ha comenzado', 'TORNEO',   'MEDIA', 1),
('CAMBIO_POSICION',          'Cambio en tabla de posiciones', 'La posicion del equipo cambio', 'ESTADISTICAS','BAJA', 1),
('LOGRO_ALCANZADO',          'Logro alcanzado',               'El jugador alcanzo un nuevo logro', 'ESTADISTICAS','BAJA', 1),
('CONVOCATORIA_PENDIENTE',   'Convocatoria pendiente',        'Recordatorio de convocatoria 24h antes del partido', 'PARTIDO', 'ALTA', 1),
('ASISTENCIA_PENDIENTE',     'Confirmacion de asistencia pendiente', 'Recordatorio al arbitro antes del partido', 'PARTIDO', 'ALTA', 1),
('LOGIN_NUEVO_DISPOSITIVO',  'Nuevo inicio de sesion',        'Inicio de sesion detectado desde un nuevo dispositivo', 'SEGURIDAD','ALTA', 1),
('CAMBIO_CONTRASENA',        'Cambio de contrasena',          'La contrasena de la cuenta fue modificada', 'SEGURIDAD','CRITICA', 1);
GO

-- ============================================================
-- tipos_multa (RF 6.1)
-- ============================================================
INSERT INTO tipos_multa (codigo, nombre, descripcion, categoria, activo) VALUES
('WO_INASISTENCIA',       'Walk Over por inasistencia',        'Multa por no presentarse a un partido programado', 'DISCIPLINA', 1),
('TARJETA_ROJA',          'Tarjeta roja',                       'Multa por expulsion directa o doble amarilla', 'DISCIPLINA', 1),
('TARJETAS_ACUMULADAS',   'Acumulacion de tarjetas amarillas',  'Multa por acumulacion de amarillas segun reglas del torneo', 'DISCIPLINA', 1),
('CONDUCTA_ANTIDEPORTIVA','Conducta antideportiva',             'Multa por comportamiento indebido dentro o fuera de la cancha', 'DISCIPLINA', 1),
('RETIRO_TORNEO',         'Retiro del torneo',                  'Multa por retiro de un equipo ya inscrito y aprobado', 'ADMINISTRATIVA', 1),
('DOCUMENTACION_TARDIA',  'Documentacion entregada fuera de plazo', 'Multa por incumplimiento de plazos administrativos', 'ADMINISTRATIVA', 1);
GO

-- ============================================================
-- metodos_pago (RF 6.3)
-- ============================================================
INSERT INTO metodos_pago (codigo, nombre, descripcion, requiere_comprobante, es_automatico, activo) VALUES
('EFECTIVO',        'Efectivo',              'Pago en efectivo directamente al organizador', 1, 0, 1),
('TRANSFERENCIA',   'Transferencia Bancaria','Transferencia a cuenta del torneo/organizacion', 1, 0, 1),
('TARJETA',         'Tarjeta de Credito/Debito', 'Pago con pasarela de tarjeta', 0, 1, 1),
('BILLETERA_DIGITAL','Billetera Digital',    'Pago mediante billetera digital (QR/App)', 1, 0, 1);
GO

-- ============================================================
-- motivos_reprogramacion (RF 4.2)
-- ============================================================
INSERT INTO motivos_reprogramacion (codigo, nombre, descripcion, requiere_aprobacion, activo) VALUES
('CLIMA',                 'Condiciones climaticas',       'Lluvia, tormenta u otra condicion climatica adversa', 0, 1),
('CANCHA_NO_DISPONIBLE',  'Cancha no disponible',         'La cancha asignada no esta disponible', 1, 1),
('ACUERDO_EQUIPOS',       'Acuerdo entre equipos',        'Ambos equipos solicitan el cambio de horario', 1, 1),
('EMERGENCIA',            'Emergencia',                    'Situacion de emergencia que impide jugar', 1, 1),
('ARBITRO_NO_DISPONIBLE', 'Arbitro no disponible',        'El arbitro asignado no puede asistir', 1, 1),
('OTRO',                  'Otro motivo',                   'Motivo no contemplado en el catalogo', 1, 1);
GO

-- ============================================================
-- tipos_documento_adjunto (RF 1.7)
-- ============================================================
INSERT INTO tipos_documento_adjunto (codigo, nombre, descripcion, activo) VALUES
('CERTIFICACION', 'Certificacion',            'Certificacion oficial emitida por una entidad', 1),
('LICENCIA',       'Licencia',                 'Licencia o carnet de arbitro vigente', 1),
('DIPLOMA',        'Diploma',                  'Diploma de curso o formacion', 1),
('CURSO',          'Curso',                    'Constancia de curso realizado', 1),
('OTRO',           'Otro documento',            'Documento de soporte no clasificado', 1);
GO

-- ============================================================
-- permisos (RF 1.6) - Permisos atomicos por modulo/accion
-- ============================================================
INSERT INTO permisos (codigo, nombre, descripcion, modulo, accion, activo) VALUES
('USUARIOS_VER',            'Ver usuarios',                 'Consultar informacion de usuarios', 'USUARIOS', 'VER', 1),
('USUARIOS_EDITAR',         'Editar usuarios',              'Modificar datos de usuarios', 'USUARIOS', 'EDITAR', 1),
('ROLES_ASIGNAR',           'Asignar roles',                'Asignar o remover roles a usuarios', 'USUARIOS', 'ASIGNAR', 1),
('VERIFICACION_APROBAR',    'Aprobar verificacion de identidad', 'Aprobar/rechazar verificacion de identidad de jugadores', 'USUARIOS', 'APROBAR', 1),
('ARBITROS_APROBAR',        'Aprobar solicitudes de arbitro', 'Aprobar/rechazar solicitudes para ser arbitro', 'USUARIOS', 'APROBAR', 1),
('TORNEOS_CREAR',           'Crear torneos',                'Crear nuevos torneos', 'TORNEOS', 'CREAR', 1),
('TORNEOS_EDITAR',          'Editar torneos',               'Modificar configuracion de torneos', 'TORNEOS', 'EDITAR', 1),
('TORNEOS_PUBLICAR_FIXTURE','Publicar fixture',             'Aprobar y publicar el fixture de un torneo', 'TORNEOS', 'PUBLICAR', 1),
('TORNEOS_CLONAR',          'Clonar torneos',               'Clonar un torneo existente', 'TORNEOS', 'CREAR', 1),
('EQUIPOS_APROBAR',         'Aprobar equipos',              'Aprobar o rechazar equipos inscritos en un torneo', 'EQUIPOS', 'APROBAR', 1),
('JUGADORES_GESTIONAR',     'Gestionar jugadores de equipo','Agregar/remover jugadores de un equipo', 'EQUIPOS', 'GESTIONAR', 1),
('SUSPENSIONES_GESTIONAR',  'Gestionar suspensiones',       'Aplicar o anular suspensiones manuales', 'EQUIPOS', 'GESTIONAR', 1),
('PARTIDOS_GESTIONAR',      'Gestionar partidos',           'Crear, editar y reprogramar partidos', 'PARTIDOS', 'GESTIONAR', 1),
('PARTIDOS_ARBITRAR',       'Dirigir partidos',             'Registrar eventos en vivo y cerrar actas', 'PARTIDOS', 'ARBITRAR', 1),
('MULTAS_CONFIGURAR',       'Configurar multas',            'Definir catalogo de multas del torneo', 'FINANZAS', 'CONFIGURAR', 1),
('MULTAS_APLICAR',          'Aplicar multas',               'Aplicar multas a equipos o jugadores', 'FINANZAS', 'APLICAR', 1),
('MULTAS_VERIFICAR_PAGO',   'Verificar pagos de multas',    'Aprobar o rechazar comprobantes de pago', 'FINANZAS', 'VERIFICAR', 1),
('ANUNCIOS_ENVIAR',         'Enviar anuncios',              'Redactar y enviar anuncios/comunicados', 'COMUNICACION', 'ENVIAR', 1),
('CANCHAS_GESTIONAR',       'Gestionar canchas',            'Registrar, editar y bloquear canchas', 'CANCHAS', 'GESTIONAR', 1),
('REPORTES_GENERAR',        'Generar reportes',             'Generar y exportar reportes del sistema', 'REPORTES', 'GENERAR', 1),
('AUDITORIA_VER',           'Ver auditoria',                'Consultar el panel de auditoria del sistema', 'AUDITORIA', 'VER', 1);
GO

-- ============================================================
-- roles_permisos (RF 1.6) - Matriz de permisos por rol
-- ============================================================

-- SUPERADMIN y ADMIN: todos los permisos
INSERT INTO roles_permisos (id_rol, id_permiso)
SELECT r.id, p.id
FROM tipos_rol r
CROSS JOIN permisos p
WHERE r.codigo IN ('SUPERADMIN','ADMIN');

-- SUBADMIN: verificaciones, aprobaciones y soporte operativo (sin config financiera global ni clonar torneos)
INSERT INTO roles_permisos (id_rol, id_permiso)
SELECT r.id, p.id
FROM tipos_rol r
CROSS JOIN permisos p
WHERE r.codigo = 'SUBADMIN'
  AND p.codigo IN ('USUARIOS_VER','VERIFICACION_APROBAR','ARBITROS_APROBAR',
                    'EQUIPOS_APROBAR','PARTIDOS_GESTIONAR','MULTAS_VERIFICAR_PAGO',
                    'ANUNCIOS_ENVIAR','REPORTES_GENERAR');

-- ARBITRO: solo lo necesario para dirigir partidos
INSERT INTO roles_permisos (id_rol, id_permiso)
SELECT r.id, p.id
FROM tipos_rol r
CROSS JOIN permisos p
WHERE r.codigo = 'ARBITRO'
  AND p.codigo IN ('PARTIDOS_ARBITRAR');

-- CAPITAN: gestion de su propio equipo
INSERT INTO roles_permisos (id_rol, id_permiso)
SELECT r.id, p.id
FROM tipos_rol r
CROSS JOIN permisos p
WHERE r.codigo = 'CAPITAN'
  AND p.codigo IN ('JUGADORES_GESTIONAR');

-- JUGADOR: sin permisos administrativos (rol base, solo acceso a su propio perfil/estadisticas)
GO

-- ============================================================
-- configuracion_seguridad (RF 10.3) - Politica por defecto
-- Los valores replican los defaults del RF; se deja una fila activa.
-- ============================================================
INSERT INTO configuracion_seguridad (
    codigo, longitud_minima, requiere_mayusculas, requiere_minusculas,
    requiere_numeros, requiere_caracteres_especiales, no_permite_comunes,
    expiracion_dias, historial_contrasenas, intentos_maximos,
    tiempo_bloqueo_minutos, fa2_obligatorio, captcha_despues_intentos, activo
) VALUES (
    'DEFAULT', 8, 1, 1,
    1, 1, 1,
    90, 5, 5,
    30, 0, 3, 1
);
GO

-- ============================================================
-- plantillas_email (RF 7.4) - Plantillas base con variables dinamicas
-- ============================================================
INSERT INTO plantillas_email (codigo, nombre, tipo, asunto, cuerpo_html, variables_disponibles, activo) VALUES
('EMAIL_REGISTRO',
 'Bienvenida - Registro exitoso',
 'REGISTRO',
 'Bienvenido a TorneosDB, {{nombres}}',
 '<p>Hola {{nombres}},</p><p>Tu cuenta fue creada exitosamente. Tu codigo de verificacion es: <b>{{codigo_otp}}</b></p>',
 '{{nombres}},{{email}},{{codigo_otp}}', 1),
('EMAIL_RECUPERACION',
 'Recuperacion de contrasena',
 'RECUPERACION',
 'Recupera tu contrasena - TorneosDB',
 '<p>Hola {{nombres}},</p><p>Usa el siguiente codigo para restablecer tu contrasena: <b>{{codigo_otp}}</b>. Expira en 15 minutos.</p>',
 '{{nombres}},{{codigo_otp}}', 1),
('EMAIL_NOTIFICACION',
 'Notificacion general',
 'NOTIFICACION',
 '{{titulo_notificacion}}',
 '<p>Hola {{nombres}},</p><p>{{mensaje_notificacion}}</p>',
 '{{nombres}},{{titulo_notificacion}},{{mensaje_notificacion}}', 1),
('EMAIL_ANUNCIO',
 'Anuncio del torneo',
 'ANUNCIO',
 '{{titulo_anuncio}} - {{nombre_torneo}}',
 '<p>{{mensaje_anuncio}}</p>',
 '{{titulo_anuncio}},{{mensaje_anuncio}},{{nombre_torneo}}', 1),
('EMAIL_VERIFICACION',
 'Resultado de verificacion de identidad',
 'VERIFICACION',
 'Resultado de tu verificacion de identidad',
 '<p>Hola {{nombres}},</p><p>Tu verificacion de identidad fue: <b>{{estado_verificacion}}</b>.</p>',
 '{{nombres}},{{estado_verificacion}}', 1),
('EMAIL_RESULTADO',
 'Resultado de partido',
 'RESULTADO',
 'Resultado: {{equipo_local}} vs {{equipo_visitante}}',
 '<p>Resultado final: {{equipo_local}} {{goles_local}} - {{goles_visitante}} {{equipo_visitante}}</p>',
 '{{equipo_local}},{{equipo_visitante}},{{goles_local}},{{goles_visitante}}', 1),
('EMAIL_MULTA',
 'Notificacion de multa aplicada',
 'MULTA',
 'Se aplico una multa - {{nombre_torneo}}',
 '<p>Se aplico una multa por <b>{{monto}} {{moneda}}</b>. Motivo: {{descripcion}}. Plazo de pago: {{fecha_limite_pago}}.</p>',
 '{{nombre_torneo}},{{monto}},{{moneda}},{{descripcion}},{{fecha_limite_pago}}', 1);
GO

-- ============================================================
-- FIN DEL SCRIPT DE DATOS INICIALES
-- Tablas pobladas: tipos_documento, tipos_usuario, tipos_rol, deportes,
-- tipos_formato_torneo, fases_torneo_catalogo, tipos_notificacion,
-- tipos_multa, metodos_pago, motivos_reprogramacion,
-- tipos_documento_adjunto, permisos, roles_permisos,
-- configuracion_seguridad, plantillas_email
--
-- NOTA: No se insertan usuarios, torneos, equipos ni canchas de
-- ejemplo aqui porque requieren datos operativos (hash de password,
-- organizador real, etc.) que dependen de tu app. Si quieres, puedo
-- agregar un 003_Seed_Demo_Data.sql con un SUPERADMIN inicial y un
-- torneo de prueba.
-- ============================================================
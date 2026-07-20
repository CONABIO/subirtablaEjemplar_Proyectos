-- Revisar y ejecutar el procedimiento 00_pasosparalimpieza, modificar las consultas del procedimiento 00_pasosparalimpieza para que se ejecute en las tablas que se localizan en la base de datos integracionXXXX y que serán integradas en la base de datos snib

-- En la base de datos integracionXXXX se crean las tablas con la misma estructura que las tablas del modelo snib
CREATE TABLE integracion####.`ejemplar_curatorial` (
  `llaveejemplar` varchar(32) NOT NULL DEFAULT '' COMMENT 'Clave generada por la CONABIO que identifica de manera única al ejemplar. Se asigna en el momento en que el ejemplar se integra al SNIB.',
  `llavenombre` varchar(32) NOT NULL COMMENT 'Clave generada por la CONABIO que identifica de manera única al nombre. Se asigna en el momento en que la taxonomía original se integra al SNIB.',
  `llaveregionsitiosig` varchar(32) DEFAULT NULL COMMENT 'Clave generada por la CONABIO que identifica de manera única el resultado de la validación geográfica. Se asigna en el momento en que el resultado de la validación geográfica se integra al SNIB.',
  `idcoleccioncatconabio` int(11) NOT NULL COMMENT 'Identificador de la colección que resguarda al ejemplar conforme al catálogo de colecciones de la CONABIO. Llave foránea a la tabla catcoleccioninstitucion.',
  `idinstitucioncatconabio` int(11) NOT NULL COMMENT 'Identificador único de la Institución que custodia la colección científica o que avala el registro de un ejemplar, de acuerdo con el catálogo de colecciones e instituciones de la CONABIO.',
  `numerocatalogo` varchar(330) NOT NULL COMMENT 'Identificador único del ejemplar en la colección biológica, se le asigna cuando se incorpora a esta.',
  `numerocolecta` varchar(255) NOT NULL COMMENT 'Identificador asignado por el recolector u observador para cada evento de recolecta u observación.',
  `procedenciadatos` enum('','HumanObservation','PreservedSpecimen','FossilSpecimen','MaterialCitation','Occurrence','MaterialSample','MachineObservation','LivingSpecimen') NOT NULL COMMENT 'Indica si el ejemplar proviene de un evento de recolecta, observación o de un reporte en publicaciones formales.',
  `idnombredeterminador` mediumint(8) unsigned DEFAULT NULL COMMENT 'Identificador único del nombre del determinador',
  `idabreviadodeterminador` mediumint(8) unsigned DEFAULT NULL COMMENT 'Identificador único del nombre abreviado del determinador',
  `nombredeterminador` varchar(512) NOT NULL COMMENT 'Nombre del grupo de personas que realizaron la recolecta, observación o determinación del ejemplar.',
  `abreviadodeterminador` varchar(512) NOT NULL COMMENT 'Nombre del grupo de personas que realizaron la recolecta, observación o determinación del ejemplar.',
  `aniodeterminacion` smallint(6) DEFAULT NULL COMMENT 'Año en que se realizó la determinación del ejemplar.',
  `mesdeterminacion` tinyint(4) DEFAULT NULL COMMENT 'Mes en que se realizó la determinación del ejemplar.',
  `diadeterminacion` tinyint(4) DEFAULT NULL COMMENT 'Día en que se realizó la determinación del ejemplar.',
  `idtipo` smallint(5) unsigned DEFAULT NULL COMMENT 'Identificador único del tipo nomenclatural',
  `tipo` varchar(255) NOT NULL DEFAULT '' COMMENT 'tipo nomenclatural',
  `altitudinicialejemplar` double DEFAULT NULL COMMENT 'Límite inferior del intervalo de altitud o profundidad del sitio de recolecta u observación del ejemplar.',
  `marcodereferencia` tinyint(4) DEFAULT NULL COMMENT 'Marco de referencia de la altitud o profundidad.',
  `idnombrecolector` mediumint(8) unsigned DEFAULT NULL COMMENT 'Identificador único del nombre del colector',
  `idabreviadocolector` mediumint(8) unsigned DEFAULT NULL COMMENT 'Identificador único del nombre abreviado del colector',
  `nombrecolector` varchar(512) NOT NULL COMMENT 'Nombre del grupo de personas que realizaron la recolecta, observación o determinación del ejemplar.',
  `abreviadocolector` varchar(512) NOT NULL COMMENT 'Nombre del grupo de personas que realizaron la recolecta, observación o determinación del ejemplar.',
  `aniocolecta` smallint(6) DEFAULT NULL COMMENT 'Año del evento de recolecta u observación del ejemplar.',
  `mescolecta` tinyint(4) DEFAULT NULL COMMENT 'Mes del evento de recolecta u observación del ejemplar.',
  `diacolecta` tinyint(4) DEFAULT NULL COMMENT 'Día del evento de recolecta u observación del ejemplar.',
  `diafinalcolecta` tinyint(4) DEFAULT NULL COMMENT 'Día final del evento de recolecta u observación del ejemplar.',
  `mesfinalcolecta` tinyint(4) DEFAULT NULL COMMENT 'Mes final del evento de recolecta u observación del ejemplar.',
  `aniofinalcolecta` smallint(6) DEFAULT NULL COMMENT 'Año final del evento de recolecta u observación del ejemplar.',
  `idmetododecolecta` smallint(5) unsigned DEFAULT NULL COMMENT 'Identificador único del método de recolecta',
  `metododecolecta` varchar(255) NOT NULL COMMENT 'Método de recolecta utilizado para capturar o recolectar al ejemplar.', 
  `hora` varchar(50) NOT NULL COMMENT 'Hora de recolecta u observación del ejemplar.',
  `numeroindividuoscopias` int(11) DEFAULT NULL COMMENT 'Número de individuos recolectados u observados o número de duplicados o fragmentos que provienen de un evento de recolecta.',
  `idsexo` smallint(5) unsigned DEFAULT NULL COMMENT 'Identificador único del sexo',
  `idtipopreparacion` smallint(5) unsigned DEFAULT NULL COMMENT 'Identificador único del tipo de preparación',
  `idambienteejemplar` smallint(5) unsigned DEFAULT NULL COMMENT 'Identificador único del medio ambiente del ejemplar',
  `idtipovegetacion` smallint(5) unsigned DEFAULT NULL COMMENT 'Identificador único del tipo de vegetación',
  `idedad` smallint(5) unsigned DEFAULT NULL COMMENT 'Identificador único de la edad',
  `idhabitat` mediumint(8) unsigned DEFAULT NULL COMMENT 'Identificador único del hábitat del ejemplar',
  `sexo` varchar(80) NOT NULL COMMENT 'Condición biológica masculina, femenina o hermafrodita del ejemplar.',
  `tipopreparacion` varchar(870) NOT NULL COMMENT 'Técnica utilizada o forma de preservación del ejemplar.',
  `habitat` varchar(1500) NOT NULL COMMENT 'Descripción del lugar en donde el ejemplar fue recolectado u observado, considerando las características ambientales.',
  `ambienteejemplar` varchar(60) NOT NULL COMMENT 'Medio donde el ejemplar fue recolectado u observado.',
  `edad` varchar(90) NOT NULL COMMENT 'Edad o etapa del ciclo de vida del ejemplar en el momento de la recolecta u observación.',
  `tipovegetacion` varchar(255) NOT NULL COMMENT 'Tipo de vegetación de acuerdo con un sistema de clasificación de vegetación, en donde el ejemplar se recolectó u observó.',
  `observacionesejemplar` varchar(10150) NOT NULL COMMENT 'Observaciones o información adicional referente al ejemplar.',
  `calificadordeterminaciongenerooriginal` varchar(100) NOT NULL COMMENT 'Término utilizado cuando el determinador indica que hay incertidumbre en la identificación taxonómica a nivel género.',
  `calificadordeterminacionespecieoriginal` varchar(100) NOT NULL COMMENT 'Término utilizado cuando el determinador indica que hay incertidumbre en la identificación taxonómica a nivel especie.',
  `calificadordeterminacioninfraespecieoriginal` varchar(100) NOT NULL COMMENT 'Término utilizado cuando el determinador indica que hay incertidumbre en la identificación taxonómica a nivel infraespecie.',
  `calificadordeterminacioninfraespecieoriginal2` varchar(100) NOT NULL DEFAULT '' COMMENT 'Término utilizado cuando el determinador indica que hay incertidumbre en la identificación taxonómica a nivel infraespecie2.',
  `idejemplarbdmigrada` int(11) NOT NULL COMMENT 'Identificador del ejemplar en la base de datos migrada al modelo SNIB. Clave que identifica de manera única al ejemplar, se asigna en el momento en que se captura en la base de datos.',
  `idejemplaroriginal` varchar(50) NOT NULL COMMENT 'Identificador del ejemplar en la base de datos final del proyecto, antes de integrarse al SNIB.',
  `proyecto` varchar(50) NOT NULL COMMENT 'Referencia que identifica al proyecto.',
  `clavebasedatos` varchar(150) NOT NULL COMMENT 'Referencia que identifica la versión final de la base de datos que se integra al SNIB.',
  `identificacionarchivo` varchar(60) NOT NULL COMMENT 'Identifica las diferentes bases de datos finales de un mismo proyecto.',
  `fuenteoriginal` varchar(50) NOT NULL COMMENT 'Indica la fuente original de información del ejemplar incorporado a una nueva base de datos en el SNIB.',
  `rutabd` varchar(255) NOT NULL COMMENT 'Ruta de la base de datos migrada al modelo de datos del SNIB.',
  `iddataprovider` smallint(5) unsigned DEFAULT NULL COMMENT 'Identificador único del proveedor de datos',
  `cuarentena` varchar(150) NOT NULL COMMENT 'Comentario resultante de una revisión realizada por la CONABIO que indica si el registro cuenta con alguna inconsistencia de información.',
  `probablelocnodecampo` enum('','SI','NO') NOT NULL COMMENT 'Campo marcado para ejemplares recolectados en probables hábitats no naturales.',
  `idlocalidad` mediumint(8) unsigned DEFAULT NULL COMMENT 'Identificador único del nombre de la localidad',
  `localidad` varchar(2048) NOT NULL COMMENT 'Referencia geográfica que describe la ubicación del lugar de recolecta u observación.',
  `origenlocalidad` enum('','Nombre Original','Nombre','NombreOriginal - Nombre','Nombre - NombreOriginal','NombreOriginal') NOT NULL COMMENT 'Referencia del origen de la localidad.',
  `idejemplarintroducido` smallint(5) unsigned DEFAULT NULL COMMENT 'Identificador único del ejemplar introducido',
  `ejemplarintroducido` varchar(80) NOT NULL COMMENT 'Indica si el ejemplar fue introducido al país.',
  `actualizadopor` varchar(255) NOT NULL DEFAULT '' COMMENT 'indica la llaveejemplar por la cual es actualizado un ejemplar.',
  `idrestriccionejemplar` tinyint(4) NOT NULL COMMENT 'Identificador único de la restricción de uso de la información del ejemplar.',
  `llavesitio` varchar(32) DEFAULT NULL COMMENT 'Clave generada por la CONABIO que identifica de manera única a la información original del sitio. Se asigna en el momento en que el ejemplar se integra al SNIB.',
  `ejemplarfosil` enum('','SI','NO') NOT NULL COMMENT 'Indica si el ejemplar es fósil.',
  `validacionambientegeneral` enum('','INFORMACION INSUFICIENTE','SIN INFORMACION','NO DISPONIBLE','NO PROCESADO','NO APLICA','NO VALIDO','VALIDO') NOT NULL COMMENT 'Indica si el resultado de la validación geográfica del ejemplar coincide con el ambiente registrado.',
  `idbufferporambiente` smallint(5) unsigned DEFAULT NULL COMMENT 'Identificador único de la tolerancia en la validación',
  `observacionusoinformacion` varchar(255) NOT NULL COMMENT 'Brinda notas importantes acerca de la información del ejemplar.',
  `ultimafechaactualizacion` date DEFAULT NULL COMMENT 'Fecha de última actualización de los datos.',
  `version` varchar(20) NOT NULL COMMENT 'Versión que corresponde a las decisiones de los procesos de revisión aplicados a los datos en la CONABIO, así como, la información de referencia (mapas, catálogos, etc.) que se utiliza para realizar dicha revisión al integrar al SNIB. Cada vez que se cambien estás decisiones afectando la revisión de los datos, se cambiará la versión y se publicará el documento que describe los nuevos procesos y referencias correspondientes a la versión citada en este campo.',
  `fechaactualizacion` timestamp NOT NULL DEFAULT '0000-00-00 00:00:00' ON UPDATE current_timestamp() COMMENT 'Ultima fecha de actualización del registro.',
  `licenciauso` varchar(255) NOT NULL COMMENT 'Licencia de uso de la información del ejemplar.',
  `urlejemplar` varchar(255) NOT NULL COMMENT 'Dirección de internet que permite consultar la información del ejemplar proporcionada en las bases de datos originales y la estandarizada por la CONABIO de tipo curatorial, taxonómica y geográfica.',
  `urlorigen` varchar(255) NOT NULL DEFAULT '' COMMENT 'Dirección de internet desde la cual originalmente se descargó la información del ejemplar en las páginas de GBIF o Naturalista.',
  `revisionespecial` varchar(255) NOT NULL COMMENT 'Permite identificar a los ejemplares que tuvieron algún tipo de revisión especial y documenta el resultado de la revisión. Con el propósito de evitar que nuevamente se aplique la misma revisión.',
  `estadoregistro` enum('','Eliminado por actualización','Eliminado por duplicidad','Eliminado por el proveedor','Eliminado por información insuficiente','Eliminado por no estar en el alcance de SNIB sin fronteras','Eliminado por no tener grado de investigación','Eliminado porque no se utilizó para el modelado del mapa de distribución','Eliminado por errores en la información geográfica','Eliminado por duplicidad 2017','Eliminado por actualización total','Eliminado por no estar en el alcance de SNIB sin fronteras. Eliminado por actualización total','Eliminado por errores en la información geográfica. Eliminado por actualización total','Eliminado por información insuficiente. Eliminado por actualización total','Eliminado por duplicidad 2017. Eliminado por actualización total','Eliminado por duplicidad. Eliminado por actualización total','Eliminado por sustitución de base de datos') NOT NULL DEFAULT '' COMMENT 'Indica si el ejemplar tiene el estatus de eliminado o en proceso de integración.',
  llaveproyecto varchar(32) NOT NULL DEFAULT '',
  PRIMARY KEY (`llaveejemplar`),
  KEY `Index_2` (`nombredeterminador`(333)),
  KEY `Index_3` (`nombrecolector`(333)),
  KEY `Index_4` (`sexo`),
  KEY `Index_5` (`tipopreparacion`(333)),
  KEY `Index_6` (`habitat`(333)),
  KEY `Index_7` (`edad`),
  KEY `Index_8` (`localidad`(333)),
  KEY `Index_9` (`tipo`),
  KEY `Index_10` (`metododecolecta`),
  KEY `Index_11` (`ambienteejemplar`),
  KEY `Index_12` (`tipovegetacion`)
) ENGINE=Aria DEFAULT CHARSET=utf8 PAGE_CHECKSUM=1 ROW_FORMAT=DYNAMIC COMMENT='En esta tabla se almacenan los datos curatoriales de los ejemplares.'

CALL snib.18_NullAVacioyTrimTabla('integracion####','ejemplar_');

-- ojo con restriccionejemplar y con ProcedenciaDatos, en esta ocación todos era Colectados, pero el mapeo debe ser:
-- colectado --> PreservedSpecimen
-- Reportado --> MaterilaCitation
-- Observado HumanObservation
-- ND --> cadena vacía.

-- antes de correr este qry, verificar que en la tabla integracion####.ejemplar_ ya esta actulizado el campo llavenombre

insert into integracion####.ejemplar_curatorial(llaveejemplar,llavenombre,llaveregionsitiosig,idcoleccioncatconabio,idinstitucioncatconabio,numerocatalogo,numerocolecta,procedenciadatos,idnombredeterminador,idabreviadodeterminador,nombredeterminador,abreviadodeterminador,aniodeterminacion,mesdeterminacion,diadeterminacion,idtipo,tipo,altitudinicialejemplar,marcodereferencia,idnombrecolector,idabreviadocolector,nombrecolector,abreviadocolector,aniocolecta,mescolecta,diacolecta,diafinalcolecta,mesfinalcolecta,aniofinalcolecta,idmetododecolecta,metododecolecta,hora,numeroindividuoscopias,idsexo,idtipopreparacion,idambienteejemplar,idtipovegetacion,idedad,idhabitat,sexo,tipopreparacion,habitat,ambienteejemplar,edad,tipovegetacion,observacionesejemplar,calificadordeterminaciongenerooriginal,calificadordeterminacionespecieoriginal,calificadordeterminacioninfraespecieoriginal,calificadordeterminacioninfraespecieoriginal2,idejemplarbdmigrada,idejemplaroriginal,proyecto,clavebasedatos,identificacionarchivo,fuenteoriginal,rutabd,iddataprovider,cuarentena,probablelocnodecampo,idlocalidad,localidad,origenlocalidad,idejemplarintroducido,ejemplarintroducido,actualizadopor,idrestriccionejemplar,llavesitio,ejemplarfosil,validacionambientegeneral,idbufferporambiente,observacionusoinformacion,ultimafechaactualizacion,version,licenciauso,urlejemplar,urlorigen,revisionespecial,estadoregistro)
select llaveejemplar,llavenombre,'' as llaveregionsitiosig,idcoleccioncatconabio,idinstitucioncatconabio,numerocatalogo,numerocolecta,
if(procedenciadatos='Colectado','PreservedSpecimen',if(procedenciadatos='Reportado','MaterialCitation',if(Procedenciadatos='Observado','HumanObservation',''))) as procedenciadatos,0 as idnombredeterminador,0 as idabreviadodeterminador,
nombredeterminador,abreviadodeterminador,aniodeterminacion,mesdeterminacion,diadeterminacion,0 as idtipo,tipo,altitudinicialejemplar,marcodereferencia,0 as idnombrecolector,0 as idabreviadocolector,nombrecolector,abreviadocolector,
aniocolecta,mescolecta,diacolecta,diafinalcolecta,mesfinalcolecta,aniofinalcolecta,0 as idmetododecolecta,metododecolecta,hora,numeroindividuoscopias,0 as idsexo,0 as idtipopreparacion,0 as idambienteejemplar,0 as idtipovegetacion,0 as idedad,0 as idhabitat,
sexo,tipopreparacion,habitat,ambienteejemplar,edad,tipovegetacion,observacionesejemplar,calificadordeterminaciongenerooriginal,calificadordeterminacionespecieoriginal,calificadordeterminacioninfraespecieoriginal,'' as calificadordeterminacioninfraespecieoriginal2,idejemplarbdmigrada,idejemplaroriginal,
proyecto,clavebasedatos,identificacionarchivo,fuente as fuenteoriginal,rutabd,1 as iddataprovider,'' as cuarentena,'' as probablelocnodecampo,0 as idlocalidad,localidad,'' as origenlocalidad,1 as idejemplarintroducido,'' as ejemplarintroducido,'' as actualizadopor,
1 as idrestriccionejemplar,'' as llavesitio,'' as ejemplarfosil,'' as validacionambientegeneral,1 as idbufferporambiente,observacionusoinformacion,'2024-10-01' as ultimafechaactualizacion,'2023-11' as version,'CC_BY_4_0' as licenciauso,
concat('http://www.snib.mx/snibgeoportal/Ejemplar.php?id=',llaveejemplar) as urlejemplar,'' as urlorigen,'' as revisionespecial,'' as estadoregistro
from integracion####.ejemplar_;

CALL snib.01_Update_NA_tabla('integracion####','ejemplar_curatorial');
CALL snib.02_Update_ND_tabla('integracion####','ejemplar_curatorial');
CALL snib.03_Update_NP_tabla('integracion####','ejemplar_curatorial');

CALL snib.23_BuscaCaracteresControlyComillas_tabla("integracion####","ejemplar_curatorial");

-- pasar a dos comillas simples en localidad cuando la localidad traiga comilla doble y se refiera auna coordenada geográfica

select distinct localidad,replace(localidad,'"',"''") from integracion####.ejemplar_curatorial
where localidad rlike '[0-9]" {0,1}[NW]';

update integracion####.ejemplar_curatorial
set localidad=replace(localidad,'"',"''")
where localidad rlike '[0-9]" {0,1}[NW]';

select distinct localidad,replace(localidad,'"',"''") from integracion####.ejemplar_curatorial
where localidad rlike '[0-9]" {0,1}[EO]';

update integracion####.ejemplar_curatorial
set localidad=replace(localidad,'"',"''")
where localidad rlike '[0-9]" {0,1}[EO]';

-- El siguiente procedimiento se encarga de corregir caracteres de control y comillas dobles en todos los campos que tengan esa condición
CALL geoportal_trabajo.revisatabla_buscacomillas("integracion####");

/*
CALL snib.11_Eliminacaracterctrl_y_act_comillasporcomillasimple_campo('integracion####','ejemplar_curatorial','habitat');
CALL snib.11_Eliminacaracterctrl_y_act_comillasporcomillasimple_campo('integracion####','ejemplar_curatorial','observacionesejemplar');
CALL snib.11_Eliminacaracterctrl_y_act_comillasporcomillasimple_campo('integracion####','ejemplar_curatorial','tipopreparacion');
CALL snib.11_Eliminacaracterctrl_y_act_comillasporcomillasimple_campo('integracion####','ejemplar_curatorial','numerocatalogo');
CALL snib.11_Eliminacaracterctrl_y_act_comillasporcomillasimple_campo('integracion####','ejemplar_curatorial','localidad');
CALL snib.11_Eliminacaracterctrl_y_act_comillasporcomillasimple_campo('integracion####','ejemplar_curatorial','calificadordeterminacionespecieoriginal');
CALL snib.11_Eliminacaracterctrl_y_act_comillasporcomillasimple_campo('integracion####','ejemplar_curatorial','abreviadocolector'); */

update integracion####.ejemplar_curatorial e inner join snib.persona p on e.nombredeterminador=p.persona
set e.idnombredeterminador=p.idpersona;

insert into snib.persona(persona)
select distinct nombredeterminador from integracion####.ejemplar_curatorial
where idnombredeterminador=0 or idnombredeterminador is null;

update integracion####.ejemplar_curatorial e inner join snib.persona p on e.nombredeterminador=p.persona
set e.idnombredeterminador=p.idpersona;

update integracion####.ejemplar_curatorial e inner join snib.persona p on e.abreviadodeterminador=p.persona
set e.idabreviadodeterminador=p.idpersona;

insert into snib.persona(persona)
select distinct abreviadodeterminador from integracion####.ejemplar_curatorial
where idabreviadodeterminador=0 or idabreviadodeterminador is null;

update integracion####.ejemplar_curatorial e inner join snib.persona p on e.abreviadodeterminador=p.persona
set e.idabreviadodeterminador=p.idpersona;

update integracion####.ejemplar_curatorial e inner join snib.tipo p on e.tipo=p.tipo
set e.idtipo=p.idtipo;

insert into snib.tipo(tipo)
select distinct tipo from integracion####.ejemplar_curatorial
where idtipo is null  or idtipo=0;

update integracion####.ejemplar_curatorial e inner join snib.tipo p on e.tipo=p.tipo
set e.idtipo=p.idtipo;

update integracion####.ejemplar_curatorial e inner join snib.persona p on e.nombrecolector=p.persona
set e.idnombrecolector=p.idpersona;

insert into snib.persona(persona)
select distinct nombrecolector from integracion####.ejemplar_curatorial
where idnombrecolector=0 or idnombrecolector is null;

update integracion####.ejemplar_curatorial e inner join snib.persona p on e.nombrecolector=p.persona
set e.idnombrecolector=p.idpersona;

update integracion####.ejemplar_curatorial e inner join snib.persona p on e.abreviadocolector=p.persona
set e.idabreviadocolector=p.idpersona;

insert into snib.persona(persona)
select distinct abreviadocolector from integracion####.ejemplar_curatorial
where idabreviadocolector=0 or idabreviadocolector is null;

update integracion####.ejemplar_curatorial e inner join snib.persona p on e.abreviadocolector=p.persona
set e.idabreviadocolector=p.idpersona;

update integracion####.ejemplar_curatorial e inner join snib.metododecolecta  p on e.metododecolecta=p.metododecolecta
set e.idmetododecolecta=p.idmetododecolecta;

insert into snib.metododecolecta(metododecolecta)
select distinct metododecolecta
from integracion####.ejemplar_curatorial
where idmetododecolecta=0 or idmetododecolecta is null;

update integracion####.ejemplar_curatorial e inner join snib.metododecolecta  p on e.metododecolecta=p.metododecolecta
set e.idmetododecolecta=p.idmetododecolecta;


update integracion####.ejemplar_curatorial e inner join snib.localidad p on e.localidad=p.localidad
set e.idlocalidad=p.idlocalidad;

insert into snib.localidad(localidad)
select distinct localidad from integracion####.ejemplar_curatorial
where idlocalidad=0;

update integracion####.ejemplar_curatorial e inner join snib.localidad p on e.localidad=p.localidad
set e.idlocalidad=p.idlocalidad
where e.idlocalidad=0;

update integracion####.ejemplar_curatorial e inner join snib.sexo p on e.sexo=p.sexo
set e.idsexo=p.idsexo;

insert into snib.sexo(sexo)
select distinct sexo from integracion####.ejemplar_curatorial
where idsexo=0;

update integracion####.ejemplar_curatorial e inner join snib.sexo p on e.sexo=p.sexo
set e.idsexo=p.idsexo;

update integracion####.ejemplar_curatorial e inner join snib.tipopreparacion p on e.tipopreparacion=p.tipopreparacion
set e.idtipopreparacion=p.idtipopreparacion;

insert into snib.tipopreparacion(tipopreparacion)
select distinct tipopreparacion from integracion####.ejemplar_curatorial
where idtipopreparacion=0;

update integracion####.ejemplar_curatorial e inner join snib.tipopreparacion p on e.tipopreparacion=p.tipopreparacion
set e.idtipopreparacion=p.idtipopreparacion;

update integracion####.ejemplar_curatorial e inner join snib.ambienteejemplar p on e.ambienteejemplar=p.ambienteejemplar
set e.idambienteejemplar=p.idambienteejemplar;

insert into snib.ambienteejemplar(ambienteejemplar)
select distinct ambienteejemplar
from integracion####.ejemplar_curatorial
where idambienteejemplar is null or idambienteejemplar=0;

update integracion####.ejemplar_curatorial e inner join snib.ambienteejemplar p on e.ambienteejemplar=p.ambienteejemplar
set e.idambienteejemplar=p.idambienteejemplar;

update integracion####.ejemplar_curatorial e inner join snib.tipovegetacion p on e.tipovegetacion=p.tipovegetacion
set e.idtipovegetacion=p.idtipovegetacion;

insert into snib.tipovegetacion(tipovegetacion)
select distinct tipovegetacion from integracion####.ejemplar_curatorial
where idtipovegetacion=0;

update integracion####.ejemplar_curatorial e inner join snib.tipovegetacion p on e.tipovegetacion=p.tipovegetacion
set e.idtipovegetacion=p.idtipovegetacion;

update integracion####.ejemplar_curatorial e inner join snib.edad p on e.edad=p.edad
set e.idedad=p.idedad;

insert into snib.edad(edad)
select distinct edad from integracion####.ejemplar_curatorial
where idedad=0;

update integracion####.ejemplar_curatorial e inner join snib.edad p on e.edad=p.edad
set e.idedad=p.idedad;

update integracion####.ejemplar_curatorial e inner join snib.habitat p on e.habitat=p.habitat
set e.idhabitat=p.idhabitat;

insert into snib.habitat(habitat)
select distinct habitat from integracion####.ejemplar_curatorial
where idhabitat=0;

update integracion####.ejemplar_curatorial e inner join snib.habitat p on e.habitat=p.habitat
set e.idhabitat=p.idhabitat;

-- primero llenamos los campos llaveregionsitiosig y llavesitio en la tabla que estamos preparando de ejemplar.

-- Del siguiente repositorio de GitHub https://github.com/CONABIO/RegresoValidacionGeografica.git se ejecutan los pasos listados en el archivo regresoValidacionGeografica2025_proyectos.sql para poder regresar el resultado de la validación geográfica en la base de datos snib.

-- después creamos la tabla para proyecto

update integracion####.ejemplar_curatorial
set llaveproyecto=md5(concat(proyecto,clavebasedatos,identificacionarchivo,fuenteoriginal));

create table integracion####.proyecto
select distinct llaveproyecto,proyecto,clavebasedatos,identificacionarchivo,fuenteoriginal,rutabd as rutabdmigrada
from integracion####.ejemplar_curatorial;

select * from integracion####.proyecto;

alter table integracion####.proyecto add column letras varchar(2) NOT NULL DEFAULT '', add column numero smallint not null default 0;

update integracion####.proyecto
set letras=if(length(proyecto)=5,left(proyecto,2),left(proyecto,1)),
numero=right(proyecto,3);


select proyecto,letras,numero from integracion####.proyecto;

-- para fuentegrafico y aniofuente después de insertar el registro se revisa a ojo y se realizan los cambios necesarios por ejemplo cambiar AO10 por A010
insert into snib.proyecto(llaveproyecto,proyecto,clavebasedatos,identificacionarchivo,fuenteoriginal,formadecitar,mestermino,aniotermino,fuentegrafico,aniofuente,urlproyectoconabio,titulo,ultimafechaactualizacion,version,integracion,nombres,apellidos,direccion,colonia,ciudad,nombreestado,nombrepais,codigopostal,email,telefono,resumen,institucion,fuentefinanciamiento,origenbd,fechatermino,tieneejemplares)
select llaveproyecto,p.proyecto,p.clavebasedatos,p.identificacionarchivo,fuenteoriginal,l.formadecitar,l.mestermino,l.añotermino,fuenteoriginal as fuentegrafico,l.añotermino as aniofuente,concat('http://www.conabio.gob.mx/institucion/cgi-bin/datos2.cgi?Letras=',letras,'&Numero=',numero) as urlproyectoconabio,'' as titulo,'2024-11-30' as ultimafechaactualizacion,'2023-11' as version,'2024-11-30' as integracion,'' as nombres,'' as apellidos,'' as direccion,'' as colonia,'' as ciudad,'' as nombreestado,'' as nombrepais,'' as codigopostal,'' as email,'' as telefono,'' as resumen,'' as institucion,'Comisión Nacional para el Conocimiento y Uso de la Biodiversidad (CONABIO)' as fuentefinanciamiento,'financiada' as origenbd,concat(añotermino,'-',mestermino,'-',diatermino) as fechatermino,'SI' as tieneejemplares
from integracion####.proyecto p inner join ListaBasesSNIB.ListaBasesnuevoSNIB l on p.proyecto=l.proyecto and p.clavebasedatos=l.clavebasedatos and p.identificacionarchivo=l.identificacionarchivo and p.rutabdMigrada=l.rutabdMigrada
where AñoDeIntegracion = '####';


-- La Tabla sale de la base J:\desarrollo\portuno\Soluciones\integracion2023\JIRA_2397_MetadatosPrincipal.accdb, primero hay que llenar la tabla con los datos actuales del sistema de proyectos

-- sacamos un respaldo por si las dudas.

create table snibdtap.si__ousp_proyecto_20251024_noborrar
select * from snib.proyecto;

-- tener cuidado con este qry, porque se le da prioridad al sistema de proyectos, pero en ocaciones el sistema de proyectos no esta actualizado.
update integracion####.MetadatosIPTGbifProyCONABIO m inner join snib.proyecto sp using(proyecto)
set sp.titulo=if(m.titulo='' or m.titulo is null,sp.titulo,m.titulo),
sp.nombres=if(m.nombres='' or m.nombres is null,sp.nombres,m.nombres),
sp.apellidos=if(m.nombres='' or m.nombres is null,sp.apellidos,m.apellidos),  -- este if es así, porque solo se actualizo apellido si se actualiza nombres, deben ir de la mano.
sp.direccion=if(m.direccion='' or m.direccion is null,sp.direccion,m.direccion),
sp.colonia=if(m.direccion='' or m.direccion is null,sp.colonia,m.colonia),
sp.ciudad=if(m.direccion='' or m.direccion is null,sp.ciudad,m.ciudad),
sp.nombreestado=if(m.direccion='' or m.direccion is null,sp.nombreestado,m.nombreestado),
sp.nombrepais=if(m.direccion='' or m.direccion is null,sp.nombrepais,m.nombrepais),
sp.codigopostal=if(m.direccion='' or m.direccion is null,sp.codigopostal,m.codigopostal),
sp.email=if(m.email='' or m.email is null,sp.email,m.email),
sp.telefono=if(m.telefono='' or m.teledo is null,sp.email,m.email),
sp.resumen=if(m.descripcion='' or m.descrpcion is null,sp.resumen,m.descripcion),
sp.institucion=if(m.institucion='' or m.institucion is null,sp.institucion,m.institucion),
sp.fechatermino=ifnull(m.FechaDeTermino,sp.fechatermino),
sp.mestermino=ifnull(m.mestermino,sp.mestermino),
sp.aniotermino=ifnull(m.aniotermino,sp.aniotermino);

-- 2024-11-01  Falta realizar el regreso de la validacion geográfica, una vez hecho ese regreso se ejecuta el siguiente qry

insert into snib.ejemplar_curatorial(llaveejemplar,llavenombre,llaveregionsitiosig,idcoleccioncat,idinstitucioncat,numerocatalogo,numerocolecta,procedenciadatos,idnombredeterminador,idabreviadodeterminador,aniodeterminacion,mesdeterminacion,diadeterminacion,idtipo,altitudinicialejemplar,marcodereferencia,idnombrecolector,idabreviadocolector,aniocolecta,mescolecta,diacolecta,diafinalcolecta,mesfinalcolecta,aniofinalcolecta,idmetododecolecta,hora,numeroindividuoscopias,idsexo,idtipopreparacion,idambienteejemplar,idtipovegetacion,idedad,idhabitat,observacionesejemplar,calificadordeterminaciongenerooriginal,calificadordeterminacionespecieoriginal,calificadordeterminacioninfraespecieoriginal,calificadordeterminacioninfraespecieoriginal2,idejemplarbdmigrada,idejemplaroriginal,llaveproyecto,rutabd,iddataprovider,cuarentena,probablelocnodecampo,idlocalidad,origenlocalidad,idejemplarintroducido,actualizadopor,idrestriccionejemplar,llavesitio,validacionambientegeneral,idbufferporambiente,observacionusoinformacion,ultimafechaactualizacion,version,fechaactualizacion,licenciauso,urlejemplar,urlorigen,revisionespecial,estadoregistro);
select llaveejemplar,llavenombre,llaveregionsitiosig,idcoleccioncatconabio,idinstitucioncatconabio,numerocatalogo,numerocolecta,procedenciadatos,idnombredeterminador,idabreviadodeterminador,aniodeterminacion,mesdeterminacion,diadeterminacion,idtipo,altitudinicialejemplar,marcodereferencia,idnombrecolector,idabreviadocolector,aniocolecta,mescolecta,diacolecta,diafinalcolecta,mesfinalcolecta,aniofinalcolecta,idmetododecolecta,hora,numeroindividuoscopias,idsexo,idtipopreparacion,idambienteejemplar,idtipovegetacion,idedad,idhabitat,observacionesejemplar,calificadordeterminaciongenerooriginal,calificadordeterminacionespecieoriginal,calificadordeterminacioninfraespecieoriginal,calificadordeterminacioninfraespecieoriginal2,idejemplarbdmigrada,idejemplaroriginal,llaveproyecto,rutabd,iddataprovider,cuarentena,probablelocnodecampo,idlocalidad,origenlocalidad,idejemplarintroducido,actualizadopor,idrestriccionejemplar,llavesitio,validacionambientegeneral,idbufferporambiente,observacionusoinformacion,ultimafechaactualizacion,version,fechaactualizacion,licenciauso,urlejemplar,urlorigen,revisionespecial,estadoregistro
from integracion####..ejemplar_curatorial;

select idrestriccionejemplar,count(1)
from integracion####..ejemplar_curatorial
group by 1;

-- subir catalogoejemplar, preguntar si se sube, las ultimas integraciones no se ha subido esta tabla.

insert into snib.catalogoejemplar(llaveejemplar,catalogo,observaciones,ultimafechaactualizacion,version)
SELECT llaveejemplar,catalogo,observaciones,'2023-04-13','2023-11' FROM integracion####..catalogoejemplar_ c;
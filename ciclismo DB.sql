--create database ciclismo;

drop table if exists etapa cascade;
drop table if exists equipo cascade;
drop table if exists ciclista cascade;
drop table if exists puerto cascade;
drop table if exists maillot cascade;
drop table if exists lleva;


--Equipo: Contiene los datos del equipo de ciclistas participantes en el evento
create table equipo(
	nomequipo varchar(50) primary key, -- Nombre del equipo
	director varchar(50) -- Nombre del director del equipo
);

--Ciclista: Contiene los datos de cada ciclista
create table ciclista(
	dorsal int primary key,-- número del dorsal
	nombre varchar(100), -- nombre del ciclista 
	edad int, -- edad del ciclista 
	nomequipo varchar(50) references Equipo(nomequipo) on update cascade on delete cascade

);


--Etapa: contiene los datos de las etapas que componen la vuelta ciclística
create table etapa(
	numetapa serial primary key, -- número de la etapa (las etapas se numeran consecutivamente: 1, 2, ...) 
	kms float, -- kilómetros que tiene la etapa
	salida varchar(50), --  nombre de la población de donde sale la etapa
	llegada varchar(50), -- nombre de la población donde está la meta de la etapa 
	dorsal int references ciclista(dorsal)

);


--Puerto: contiene los datos de los puertos de montaña que visita la vuelta ciclística
create table puerto(
	nompuerto varchar(50) primary key, --nombre del puerto
	altura float, --  altura máxima del puerto
	categoria varchar(50), -- categoría del puerto: primera, especial, etc.
	Pendiente float, --  porcentaje que indica la pendiente media del puerto
	numetapa int references etapa(numetapa),
	dorsal int references ciclista (dorsal)
);

--Maillot : contiene los datos de los premios que se otorgan mediante los distintos maillots
create table maillot(
	codigo varchar(5) primary key, --  código del maillot
	tipo varchar(50), -- clasificación que premia ese maillot: general, montaña, etc. ()
	color varchar(30), -- color de la camiseta asociada 
	premio float -- importe del premio que corresponde al ciclista que termine la vuelta llevando el maillot.
);

--Relación entre ciclista, etapa y maillot
create table lleva(
	codigo varchar(5) references maillot(codigo),
	numetapa int references etapa(numetapa),
	dorsal int references ciclista(dorsal),
	primary key(codigo,numetapa,dorsal)
);
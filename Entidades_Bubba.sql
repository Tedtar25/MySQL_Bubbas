create database Bubbas_API;
use Bubbas_API;

create table Usuario(
id_usuario int primary key auto_increment,
nombre varchar(100) not null,
email varchar(100) unique not null,
contrasenia varchar(250) not null
);

create table Producto(
id_producto int primary key auto_increment,
nombre varchar(50) not null,
descripcion varchar(250),
precio double not null,
disponible boolean default(false),
categoria enum('bebida', 'comida', 'snack')
);

create table Pedido(
id_pedido int primary key auto_increment,
id_usuario int not null,
total double not null,
estado enum('pendiente','preparando','listo','entregado'),
constraint fk_id_usuario foreign key (id_usuario) references Usuario(id_usuario)
);

create table Detalle_Pedido(
id_detalle_pedido int primary key auto_increment,
id_pedido int not null,
id_producto int not null,
cantidad int not null default(0),
constraint fk_id_pedido foreign key (id_pedido) references Pedido(id_pedido),
constraint fk_id_producto foreign key (id_producto) references Producto(id_producto)
);
create database loja;

use loja;
create table vendedor(
	id_vendedor int primary key auto_increment,
    nome varchar(100),
    salarioFixo double,
    faixaComissao char
);

use loja;
create table cliente(
	id_cliente int primary key auto_increment,
    nome varchar(100),
    logradouro varchar(100),
    numero varchar(6),
    complemento varchar(45),
    bairro varchar(50),
    cep varchar(15),
    cidade varchar(60),
    uf varchar(2)
);

use loja;
create table produto(
	id_produto int primary key auto_increment,
    descricao varchar(100),
    unidade int,
    valorUnitario double
);

use loja;
create table pedido(
	id_pedido int primary key auto_increment,
    id_cliente int,
    id_vendedor int,
    constraint cliente_pedido foreign key (id_cliente)
    references cliente(id_cliente),
    constraint vendedor_pedido foreign key (id_vendedor)
    references vendedor(id_vendedor),
    prazoEntrega int
);

use loja;
create table itemPedido(
	id_pedido int,
    id_produto int,
	constraint pedido_itemPedido foreign key (id_pedido)
    references pedido(id_pedido),
    constraint produto_itemPedido foreign key (id_produto)
    references produto(id_produto), 
    quantidade int
);
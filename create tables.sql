create table Produtos (
id_produtos serial primary key,
nome varchar(100) not null,
preco decimal (10,2) not null,
estoque int not null
);

create table Cliente (
id_Cliente serial primary key,
nome varchar (100) not null,
telefone varchar (11),
email varchar (100) not null
);

create table Locacao (
id_Locacao serial primary key,
id_Cliente int,
data_locacao date,
foreign key (id_Cliente) references Cliente(id_Cliente)
);

create table itens_locacao (
id_itens serial primary key,
id_produtos int,
id_locacao int,
quantidade int not null,

foreign key (id_produtos) references Produtos(id_produtos),
foreign key (id_Locacao) references Locacao(id_Locacao)
);

create table Categoria (
id_categoria serial primary key,
nome_categoria varchar (100) not null
);


ALTER TABLE Produtos
ADD COLUMN id_categoria INT;

ALTER TABLE Produtos
ADD CONSTRAINT fk_categoria
FOREIGN KEY (id_categoria)
REFERENCES Categoria(id_categoria);

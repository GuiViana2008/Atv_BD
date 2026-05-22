create database BD_Industria;
use BD_Industria;

create table fornecedores(
Cod_Fornecedor int primary key,
Razao_Social varchar(70) not null,
Nome_Fantasia varchar(70) not null,
CNPJ varchar(20) not null,
Endereco varchar(50) not null,
Num varchar(7) not null,
Bairro varchar(25) not null,
Cidade varchar(25) not null,
Fone varchar(18) not null,
Nome_Contato varchar(20) not null,
Email varchar(50) not null
);

create table produtos(
Cod_Produto int primary key,
Descricao varchar(50) not null,
Unidade varchar(2) not null,
Qtde_Estoque double not null,
Caracteristicas varchar(50) not null,
Cod_Fornecedor int,
constraint FK_Fornecedor foreign key(Cod_Fornecedor)
references fornecedores(Cod_Fornecedor)
);

insert into fornecedores values
(1,'Comércio de Papéis Vuki Ltda','Vuki Papéis','03.847.655/0001-98','Rua das Ameixeiras','21','Penha','São Paulo','(11) 2365-6398','Pedro','vuki@provedor.com.br');

insert into fornecedores values
(2,'Comércio de Papéis ABC Ltda','Papelia ABC','14.218.635/0001-27','Av. Iguaçu','1698','Tatuapé','São Paulo','(11) 2369-9685','Bete','p_ABC@provedor.com.br');

insert into fornecedores values
(3,'Distribuidora Kalunga S.A','Kalunga','23.222.835/0001-07','Av. Rio das Pedras','1752','Itaquera','São Paulo','(11) 2596-9586','Marcos','kalunga@provedor.com.br');

insert into fornecedores values
(4,'Indústria e Comércio Nobel S.A','Nobel','07.256.898/0001-10','Rua das Bolhas','900','Itaquera','São Paulo','(11) 2475-6598','Paulo','nobel@provedor.com.br');

insert into fornecedores values
(5,'Papelaria Americanas Ltda','Americanas','01.659.427/0001-04','Rua das Ovelhas','21','Pari','São Paulo','(11) 2456-9874','Antonio','americanas@provedor.com.br');

insert into fornecedores values
(6,'Distribuidora Brasileiras S.A','Brasileiras','01.326.265/0001-04','Av. Brasil','12','Brás','São Paulo','(11) 6598-6958','Paula','brasileiras@provedor.com.br');

insert into fornecedores values
(7,'Ind e Comércio de Papéis Ltda','Papéis Oil','01.362.126/0001-04','Av. dos Trilhos','1362','Pari','São Paulo','(11) 2365-2154','Ana','oi@provedor.com.br');

insert into fornecedores values
(8,'Armarinhos Fernando Ltda','Fernando','01.956.236/0001-04','Alameda Santos','362','Centro','São Paulo','(11) 2362-3659','Matheus','fernando@provedor.com.br');

insert into fornecedores values
(9,'Armarinhos Alegria S.A','Alegria','14.632.326/0001-14','Rua das Fagulhas','12','Cambuci','São Paulo','(11) 2362-5487','Alegrete','alegria@provedor.com.br');

insert into fornecedores values
(10,'Comércio de Papéis Tchau Ltda','Tchau','11.659.652/0001-04','Alameda dos Anhambiguaras','326','Morumbi','São Paulo','(11) 3265-6958','Bento','tchau@provedor.com.br');

insert into produtos values
(1,'Caneta','un',100,'cor azul',2);
insert into produtos values
(2,'Caneta','un',85,'cor vermelha',2);
insert into produtos values
(3,'Caneta','un',60,'cor preta',2);
insert into produtos values
(4,'Lápis','un',150,'sem borracha',3);
insert into produtos values
(5,'Lápis','un',100,'com borracha',4);
insert into produtos values
(6,'Lápis de cor','cx',25,'12 cores',4);
insert into produtos values
(7,'Lápis de cor','cx',50,'24 cores',4);
insert into produtos values
(8,'Lápis de cor','cx',35,'36 cores',5);
insert into produtos values
(9,'Borracha','dz',35,'Azul/Vermelha',6);
insert into produtos values
(10,'Borracha','dz',25,'Branca',7);
insert into produtos values
(11,'Papel Sulfite','pc',100,'Colorido',8);
insert into produtos values
(12,'Caderno Universitário','pc',25,'1 matéria',9);
insert into produtos values
(13,'Caderno Universitário','pc',150,'10 matérias',9);
insert into produtos values
(14,'Régua','un',250,'Acrílica - 30 cm',10);
insert into produtos values
(15,'Lapiseira','pc',86,'Grafite 0.5',10);
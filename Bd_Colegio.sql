create database Bd_Colegio;
use Bd_Colegio;

create table disciplinas(
coddisciplina char(2) primary key,
nomedisciplina varchar(30) not null
);

create table cursos(
codcurso char(2) primary key,
nome varchar(50) not null,
coddisc1 char(2),
coddisc2 char(2),
coddisc3 char(2),
constraint FK_Disc1 foreign key(coddisc1)
references disciplinas(coddisciplina),

constraint FK_Disc2 foreign key(coddisc2)
references disciplinas(coddisciplina),

constraint FK_Disc3 foreign key(coddisc3)
references disciplinas(coddisciplina)
);

create table alunos(
matricula varchar(5) primary key,
nome varchar(50) not null,
endereco varchar(50) not null,
cidade varchar(30) not null,
codcurso char(2),
constraint FK_Curso foreign key(codcurso)
references cursos(codcurso)
);

insert into disciplinas values
('11','Banco de Dados');
insert into disciplinas values
('12','Lógica de Programação');
insert into disciplinas values
('13','Desenvolvimento de Software 1');
insert into disciplinas values
('21','Banco de Dados 2');
insert into disciplinas values
('22','Desenvolvimento de Software 2');
insert into disciplinas values
('23','Programação de Computadores 1');
insert into disciplinas values
('31','Banco de Dados 3');
insert into disciplinas values
('32','Programação de Computadores 2');
insert into disciplinas values
('33','Desenvolvimento de Software 3');

insert into cursos values
('01','Auxiliar de Informática','11','12','13');
insert into cursos values
('02','Programador de Computadores','21','22','23');
insert into cursos values
('03','Técnico em Informática','31','32','33');

insert into alunos values
('10001','Marcos Moraes','Rua Pe Roque, 2057','Mogi Mirim','01');
insert into alunos values
('10002','Maria Conceição Lopes','Rua Araras, 23','Mogi Guaçu','01');
insert into alunos values
('10003','Ana Carina Lopes','Rua Peraltas, 222','Santos','01');
insert into alunos values
('10004','Carlos Aguiar','Rua Botafogo, 33','Santos','01');
insert into alunos values
('10005','André Luiz dos Santos','Rua Lopes Conte, 3343','Sapucaí','01');
insert into alunos values
('10006','Pedro Antonio Pimenta','Rua Altair Lopes, 33','Itapira','02');
insert into alunos values
('10007','Rita de Cássia da Silva','Rua Eletromais, 33','Itapira','02');
insert into alunos values
('10008','Caique dos Santos','Rua das Amoreiras, 55','Campinas','02');
insert into alunos values
('10009','Carlos Tavares','Rua Peixe, 99','Santos','02');
insert into alunos values
('10010','Antonio Carlos Caetano','Rua Josefina Alface, 987','Campinas','02');
insert into alunos values
('10011','Ricardo Moreira','Rua do Pinhal, 332','Aparecida','03');
insert into alunos values
('10012','Richardson S. P. Campeão','Rua do Tricolor, 433','São Paulo','03');
insert into alunos values
('10013','Junior Camisa Seis','Rua do Morumbi, 433','São Paulo','03');
insert into alunos values
('10014','Carina Melo','Rua Osvaldo Ramos, 88','Mogi Guaçu','03');
insert into alunos values
('10015','Pedro Mello','Rua Itororó, 3999','Mogi Mirim','03');
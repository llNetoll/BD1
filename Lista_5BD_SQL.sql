create sequence seq_editora START 1; 

create table editora (
cod_editora int not null 
    default nextval ('seq_editora'),
descricao varchar (30) null,
endereco varchar (30) null,
constraint pk_editora 
    primary key (cod_editora)
);


create sequence seq_livro START 1;

create table livro (
cod_livro int not null 
      default nextval ('seq_livro'),
isbn varchar (20) null,
titulo varchar (45) null,
num_edicao int null,
preco float null,
cod_editora int not null,
constraint pk_livro 
    primary key (cod_livro),
constraint fk_livro_editora
    foreign key (cod_editora) 
       references editora (cod_editora)    
);


create sequence seq_autor START 1;

create table autor (
cod_autor int not null primary key 
     default nextval ('seq_autor'),
nome varchar (45) null,
sexo char (1) null,
data_nascimento date null
);

create table livro_autor (
cod_livro int not null,
cod_autor int not null,
constraint pk_livro_autor
   primary key (cod_livro, cod_autor),
constraint fk_livro_autor_livro
   foreign key (cod_livro)
      references livro (cod_livro),
constraint fk_livro_autor_autor
   foreign key (cod_autor)
     references autor (cod_autor)      
);


insert into editora 
         (descricao, endereco)
  values 
         ('campus', 'rua do timbó'),
         ('abril', null), 
         ('editora teste', null);

insert into livro
    (isbn, titulo, num_edicao, preco, cod_editora)
 values
    ('12345', 'banco de dados', 3, 70.00, 1),
    ('35790', 'sgbd', 1, 85.00, 2),
    ('98765', 'redes de computadores', 2, 80.00,2);

insert into autor 
   (nome, sexo, data_nascimento)
 values
   ('João', 'M', '1970/01/01'),
   ('Maria', 'F', '1974/05/17'),
   ('José', 'M', '1977/10/10'),
   ('Carla', 'F', '1964/12/08');

insert into livro_autor 
    (cod_livro, cod_autor)
 values (1, 1), (1,2), (2, 2), (2,4), (3,3);

--1
UPDATE editora 
SET endereco = 'Av.ACM' 
WHERE descricao = 'campus';

--2
UPDATE LIVRO 
SET PRECO = PRECO*1.10;

--3
DELETE FROM EDITORA 
WHERE DESCRICAO = 'editora teste';

--4
select nome, data_nascimento 
from autor;

--5
select nome, data_nascimento, sexo 
from autor
order by nome;

--6
select nome, data_nascimento, sexo 
from autor
where sexo = 'F'
order by nome;

--7
select descricao 
from editora
where endereco IS NULL;

--8
select titulo, descricao
from livro L
inner join editora E
on L.cod_editora = E.cod_editora;

--9
insert into editora 
         (descricao, endereco)
  values 
         ('alta books', 'sao caetano');


select descricao, titulo
from editora E
Left join livro L
on E.cod_editora = L.cod_editora;

--10
select titulo, nome 
from livro E
inner join livro_autor LA
on E.cod_livro = LA.cod_livro
inner join autor A
on LA.cod_autor = A.cod_autor;

--11
select 
	E.descricao as nome_da_editora,
	A.nome as nome_do_autor
from 
	livro L
inner join 
	editora E
on 
	L.cod_editora = E.cod_editora
inner join 
	livro_autor LA
on 
	LA.cod_livro = L.cod_livro
inner join 
	autor A
on 
	LA.cod_autor = A.cod_autor;

--12
select titulo 
from livro
where titulo like 'banco%';

--13
select titulo 
from livro
where titulo like '%do%';


select * from livro;
















 SELECT * FROM livro;
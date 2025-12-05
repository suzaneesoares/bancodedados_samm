create database sammautopecas_bd;
use sammautopecas_bd;

create table produto(
idproduto int primary key auto_increment,
nome varchar (255) not null,
marca varchar (255) not null,
modelo varchar (255) not null,
anodefabricacao int not null,
compatibilidade varchar (255) not null,
quantidademin int not null,
valorcusto decimal (10,2) not null,
valorvenda decimal (10,2) not null
);

create table estoque(
idestoque int primary key auto_increment,
quantidade int not null,
dataentrada date not null,
datasaida date not null,
idproduto int,
foreign key (idproduto) references produto (idproduto)
);

create table cadastro(
idcadastro int primary key auto_increment,
nome varchar (255) not null,
cpf varchar (255) not null,
email varchar (255) not null,
senha varchar (255) not null
);

alter table produto add imagem varchar (255);

update produto 
set imagem = 'filtrodeoleo.pnj'
where idproduto = 1;

update produto
set imagem = 'pastilhadefreio.pnj'
where idproduto = 2;

update produto
set imagem = 'amortecedordianteiro.pnj'
where idproduto = 3;

insert into produto (nome, marca, modelo, anodefabricacao, compatibilidade, quantidademin, valorcusto, valorvenda, imagem)
values 
('Filtro de Óleo', 'Wega', 'JF0-0115', '2023', 'Fiat Uno, Palio, Siena 1.0/1.4', '30', '18.00', '32.00', 'filtrodeoleo.pnj'),
('Pastilha de Freio', 'Bosch', 'BP926', '2024', 'Volkswagen Gol, Voyage, Saveiro(2013-2021)', '30', '54.00', '89.90', 'pastilhadefreio.pnj'),
('Amortecedor Dianteiro', 'Cofap', 'GP32145', '2023', 'Chevrolet, Onix e Prisma (2023-2020)', '30', '170.00', '249.90', 'amortecedordianteiro.pnj');

insert into estoque (quantidade, dataentrada, datasaida, idproduto)
values 
('50', '2025-01-10', '2025-01-20', 1),
('22', '2025-12-01', '2025-12-14', 2),
('64', '2025-11-15', '2025-11-30', 3);

insert into cadastro(nome, cpf, email, senha)
values
('Alice', '47643764824', 'alice@gmail.com', '080808'),
('Maria', '40740896089', 'duda@gmail.com', '321456'),
('Suzane', '47442907873', 'suzane@gmail.com', '123456');

select * from produto;

select * from estoque;

select * from cadastro;
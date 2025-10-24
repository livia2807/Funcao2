create database Ativ_funcao;
use Ativ_funcao;

create table Funcionario(
codfunc integer primary key auto_increment,
nomefunc varchar(50),
sexofunc varchar(50),
bairrofunc varchar(50),
salfunc decimal,
setorfunc varchar(50)
);

insert into Funcionario (nomefunc, sexofunc, bairrofunc, salfunc, setorfunc)
value ('Lari', 'F', 'Jabaquara', 1200.00, 'Marketing'),
	  ('Selma', 'F', 'Grajaú', 3800.00, 'Vendas'),
      ('Leandro', 'M', 'Socorro', 2950.00, 'RH'),
      ('Amélia', 'F', 'Socorro', 4200.00, 'Marketing'),
      ('Cláudio', 'M', 'Jabaquará', 1480.00, 'Vendas'),
      ('Luciano', 'M', 'Pedreira', 1000.00, 'Vendas'),
      ('Gabriela', 'F', 'Jurubatuba',4150.00, 'não tem'),
      ('Rafaela', 'F', 'Jabaquara', 700.00, 'Marketing'),
      ('Suzana', 'F', 'Grajaú', 5600.00, 'Producao'),
      ('Sabrina', 'F', 'Pedreira', 2900.00, 'Marketing'),
      ('Jarbas', 'M', 'Jurubatuba', 5300.00, 'Produção'),
      ('Ralf', 'M', 'Jabaquara', 1600.00, 'Marketing');
      
      select * from Funcionario;
      
      select sum(salfunc) as total_de_salarios
      from Funcionario;
      
      select count(nomefun) as quant_funcionario_mkt
      from Funcionario
      where setorfunc = 'Marketing';
      
      select setorfunc, avg(salfunc) as media_salarios
      from Funcionario
      group by setorfunc
      order by media_salarios desc;
      
      select count(*) as quant_funcionario_socorro
      from Funcionario
      where salfunc < 3000.00 and bairrofunc = 'Socorro';
      
      select setorfunc, count(nomefun) as setor_nome
      from 	Funcionario
      group by setorfunc
      having count(*) > 3;

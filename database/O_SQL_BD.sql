CREATE DATABASE Queijaria;

/*
Tabela que guarda todos os dados dos estafetas da queijaria 
*/
CREATE TABLE Estafetas
(
 id_estafeta INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
 nome_estafeta VARCHAR(50) NOT NULL,
 cartao_cidadao INT NOT NULL, 
 nif INT NOT NULL,
 contacto INT NOT NULL,
 morada_estafeta VARCHAR(50),
 enail_estafeta VARCHAR(50)
);

/*
Guarda os dados do cliente
*/
CREATE TABLE Cliente
(
 id_cliente INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
 cod_zona INT NOT NULL,
 nome_cliente VARCHAR(50) NOT NULL,
 cartao_cidadao INT NOT NULL,
 nif INT NOT NULL,
 contacto_cliente INT NOT NULL,
 morada_cliente VARCHAR(50),
 email_cliente VARCHAR(50)
);

CREATE TABLE Colaborador
(
 id_colaborador INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
 nome_colaborador VARCHAR(50) NOT NULL,
 cartao_cidadao INT NOT NULL,
 funcao VARCHAR(50) NOT NULL,
 morada_colaborador VARCHAR(50),
 email_colaborador VARCHAR(250) NOT NULL
);


/*
Tabela que guarda os dados do queijo como a denominacoa, a referencia ... 
*/
CREATE TABLE Queijo
(
cod_queijo INT PRIMARY KEY IDENTITY(1,1) NOT NULL, --e a denominacoa do quijo 
referencia_do_queijo VARCHAR(50),
peso_liquido FLOAT NOT NULL,
preco_por_kg FLOAT,
data_producao DATE NOT NULL,
data_validade DATE NOT NULL,
preco_de_venda FLOAT,
quatidade_queijo INT
);


/*
Tabela que guarda todos os ingredientes que sao feitos os quijos 
*/
CREATE TABLE Ingredientes
(
  cod_ingrediente INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
  nome_ingrediente VARCHAR(50) NOT NULL,
  derivacao VARCHAR(50) NOT NULL,
  data_fabrico DATE NOT NULL,
  data_validacao DATE NOT NULL,
  quantidade_ingrediente INT
);

/*Tablela que guarda todos as encomentadas a efecturar como tbm quem
registou a emcomeda, o cliente, e o estafeta que fez a entrga da encomenda
*/
CREATE TABLE Encomenda
(
 id_encomenda INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
 id_colaborador int NOT NULL,
 id_cliente INT NOT NULL,
 id_estafeta INT NOT NULL,
 cod_zona INT NOT NULL, --endereco para entrega o que pode ser mudificado pelo cliente
 data_registo DATE NOT NULL
);

/*
Guarda os dados das Respectivas zonas
*/
CREATE TABLE Zona
(
  cod_zona INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
  nome_zona VARCHAR(50) NOT NULL,
  codigo_postal VARCHAR(50) NOT NULL,
  distrito_zona VARCHAR(50) NOT NULL,
  area FLOAT NOT NULL
);


/*
Aramazena os dados da entrega
*/
CREATE TABLE Entrega
(
  cod_entrega INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
  id_estafeta INT NOT NULL, 
  id_escomenda INT NOT NULL,
  data_entrega date NOT NULL,

);

CREATE TABLE Estafeta_Zona
(
 cod_zona INT NOT NULL,
 id_estafeta INT NOT NULL,
 data_entrega_aoCliente date not null,

 );


CREATE TABLE Encomenda_Queijo
(
id_encomenda INT NOT NULL, 
cod_queijo INT NOT NULL,
quantidade INT NOT NULL
);


CREATE TABLE Queijo_Ingredientes 
(
cod_queijo INT NOT NULL,
cod_ingrediente INT NOT NULL,
Quantidade INT NOT NULL,
);


/*
Implementacoa das Relacoes da base de dados 
*/

--Cliente x encomenda
ALTER TABLE Encomenda
    ADD CONSTRAINT fk_ClienteEncomenda FOREIGN KEY(id_cliente) REFERENCES Cliente(id_cliente);


--Zona x Encomenda
ALTER TABLE Encomenda
  ADD CONSTRAINT fk_ZonaEncomenda FOREIGN KEY(cod_zona) REFERENCES Zona(cod_zona);


--Colaborador x Encomenda

ALTER TABLE Encomenda
   ADD  CONSTRAINT fk_ColaboradorEncomenda FOREIGN KEY(id_colaborador) REFERENCES Colaborador(id_colaborador);


/*
Relacao entre o Estafeta e a zona cendo
*/
--Estafeta x EstZona

ALTER TABLE Estafeta_zona
   ADD CONSTRAINT fk_EstZona FOREIGN KEY (id_estafeta) REFERENCES Estafetas(id_estafeta);

--Zona x EstZona

ALTER TABLE Estafeta_zona
   ADD CONSTRAINT fk_ZonaEst FOREIGN KEY (cod_zona) REFERENCES Zona(cod_zona);

/*
Relacoa de muito para muito da tabela Encomenda e Queijo
*/
--Encomenda x Encomenda_Queijo
ALTER TABLE Encomenda_Queijo
  ADD CONSTRAINT fk_EncomendaEQ FOREIGN KEY (id_encomenda) REFERENCES Encomenda(id_encomenda);

--Queijo x Encomenda_Queijo

ALTER TABLE Encomenda_Queijo
   ADD CONSTRAINT fk_QueijoEQ FOREIGN KEY (cod_queijo) REFERENCES Queijo (cod_queijo);


/*
Relacao de muito para muito da tabela queijo e Ingrediente
*/
--Queijo x Ingredientes 

ALTER TABLE Queijo_Ingredientes 
   ADD CONSTRAINT fk_queijoQI FOREIGN KEY (cod_queijo) REFERENCES Queijo(cod_queijo);

-- Queijo x Ingredientes

ALTER TABLE Queijo_Ingredientes 
   ADD CONSTRAINT fk_IngredientesQI FOREIGN KEY (cod_ingrediente) REFERENCES Ingredientes(cod_ingrediente);


--Zona x Cliente
ALTER TABLE Cliente
  ADD CONSTRAINT fk_ZonaCliente FOREIGN KEY (cod_zona) REFERENCES Zona(cod_zona);


--Estafeta x Entrega

ALTER TABLE Entrega
   ADD CONSTRAINT fk_EstafetaEntrega fOREIGN KEY (id_estafeta) REFERENCES Estafetas(id_estafeta);


--Relacao de 1 para 1 de Encomeda x Entrega

ALTER TABLE Entrega
   ADD CONSTRAINT FK_EncomendaEntrega FOREIGN KEY (id_encomenda) REFERENCES Encomenda(id_encomenda);



  ALTER TABLE Entrega
  ADD id_encomenda INT NOT NULL;


  SELECT*
  FROM 
  Entrega;

  /*
  Metodos CRUD da cada Classe
  
  PROCEDURE da base de dados 
  */

  --Este Procudere faz o gerencieamento das zonas

CREATE PROCEDURE gerenciarZonas
                              @opcao VARCHAR(50), @cod_zona INT, @nome_zona VARCHAR(50), @codigo_postal VARCHAR(50),
							  @distrito_zona VARCHAR(50), @area FLOAT 

As
  BEGIN 
       IF @opcao = 'Inserir'
	    --Inserir(Create)

		BEGIN

		  INSERT INTO Zona (nome_zona, codigo_postal, distrito_zona, area)
		           VALUES (@nome_zona, @codigo_postal, @distrito_zona, @area);
       END

        ELSE IF @opcao = 'Ler'
	     -- ler(Read)

	    BEGIN 

	       SELECT nome_zona
	       FROM Zona
	       WHERE cod_zona = @cod_zona;
	    END
	   
	   ELSE IF  @opcao = 'Atualizar'
	   --Atualizar campo(Uodate)

	   BEGIN
	     UPDATE Zona
		 SET nome_zona = @nome_zona, codigo_postal = @codigo_postal,
		     distrito_zona = @distrito_zona, area = @area
		 WHERE cod_zona = @cod_zona;

	   END

	   ELSE IF @opcao = 'Deletar'
	   --Deletar(Delete)

	   BEGIN

	     DELETE 
		 FROM Zona
		 WHERE cod_zona = @cod_zona;

	   END

	   ELSE 
	   --Si caso nao for nemunhum dos comandos
	   BEGIN 

	   print 'INVALIDO....'

	   END
END

--Execu��o

EXEC gerenciarZonas 'Inserir', NULL,  'Baixo Chiado', '3321-101', 'Lisboa', 14.4;
EXEC gerenciarZonas 'LER', 3,  NULL, NULL, NULL, NULL;
EXEC gerenciarZonas 'Atualizar', 6, 'Chaves', '1611-321', 'Braganca', 32.24;
EXEC gerenciarZonas 'Deletar', 3, NULL, NULL, NULL, NULL;

SELECT* 
FROM Zona;

--Esta consulta apresenta os clientes da zona cod_zona
 
SELECT id_cliente, nome_cliente, cartao_cidadao, contacto_cliente, email_cliente
FROM Cliente
WHERE cod_zona = (SELECT cod_zona
                   FROM Zona
				   WHERE nome_zona = 'Reboleira ');


 /*
 Procedure onde gerencia os metodos CRUD do Estafetas
 */
 --DROP PROCEDURE gerenciarEstafetas;

 CREATE PROCEDURE gerenciarEstafetas 
                                     @opcao VARCHAR(50), @id_estafeta INT, @nome_estafeta VARCHAR(50), @cartao_cidadao int, @nif int, 
									 @contacto INT, @morada_estafeta VARCHAR(50), @email_estafetas VARCHAR(50)

AS
BEGIN
   IF @opcao = 'Inserir'
   --Inserir(Create)
   BEGIN
     INSERT INTO Estafetas (nome_estafeta, cartao_cidadao, nif, contacto, morada_estafeta, enail_estafeta)
	                VALUES (@nome_estafeta, @cartao_cidadao, @nif, @contacto, @morada_estafeta, @email_estafetas);

   END

   ELSE IF @opcao = 'Ler'

   --LER
   BEGIN 
        SELECT nome_estafeta
		FROM Estafetas
		WHERE id_estafeta = @id_estafeta;

   END

   ELSE IF @opcao = 'Atualizar'

   --Atualizar
   BEGIN 
    UPDATE Estafetas
    SET nome_estafeta = @nome_estafeta, cartao_cidadao = @cartao_cidadao, nif = @nif, 
	    contacto = @contacto, morada_estafeta = @morada_estafeta, enail_estafeta =  @email_estafetas
	WHERE id_estafeta = @id_estafeta;
		 
    END

	ELSE IF @opcao = 'Deletar'
	--DELETAR

	BEGIN 
       DELETE 
	   fROM Estafetas
	   WHERE id_estafeta = @id_estafeta;

	END
	
	ELSE
	--Si nao for nenhum dos casos

	  BEGIN 
	  print 'INVALIDO....';
	  END

END

--Execu��o

EXEC gerenciarEstafetas'Inserir', NULL,  'Ludjer Sousa Lima',  120002, 293032, 9542344, 'Lisboa-Orinete', 'ludjerlima322@gmail.com' ;
EXEC gerenciarEstafetas 'LER', 1,  NULL, NULL, NULL, NULL, NULL, NULL;
EXEC gerenciarEstafetas 'Atualizar', 1, 'Lucas da silva tavares', 44354, 2324244, 933234222, 'Bragan�a', 'silvalucas44@gmail.com';
EXEC gerenciarEstafetas 'Deletar', 5, NULL, NULL, NULL, NULL, NULL, NULL;


 SELECT*
 FROM Estafetas;


 /*
 Este Procedure faz o gerenciamento do ingredientes
 */
 --DROP PROCEDURE gerenciarIngredientes 

 CREATE PROCEDURE genrenciarIngredientes 
                                        @opcao VARCHAR(50),@cod_ingrediente INT, @nome_ingrediente VARCHAR(50), @derivacao VARCHAR(50),
									@data_fabrco DATE, @data_validacao DATE, @quantindade_ingrediente INT


As
  BEGIN 
       IF @opcao = 'Inserir'
	    --Inserir(Create)

		BEGIN

		  INSERT INTO Ingredientes(nome_ingrediente, derivacao, data_fabrico, data_validacao, quantidade_ingrediente)
		           VALUES (@nome_ingrediente, @derivacao, @data_fabrco, @data_validacao, @quantindade_ingrediente);
       END

        ELSE IF @opcao = 'Ler'
	     -- ler(Read)

	    BEGIN 

	       SELECT nome_ingrediente
	       FROM Ingredientes
	       WHERE cod_ingrediente = @cod_ingrediente;
	    END
	   
	   ELSE IF  @opcao = 'Atualizar'
	   --Atualizar campo(Uodate)

	   BEGIN
	     UPDATE Ingredientes
		 SET nome_ingrediente = @nome_ingrediente, derivacao = @derivacao,data_fabrico = @data_fabrco,
			 data_validacao = @data_validacao, quantidade_ingrediente= @quantindade_ingrediente
		 WHERE cod_ingrediente = @cod_ingrediente;

	   END

	   ELSE IF @opcao = 'Deletar'
	   --Deletar(Delete)

	   BEGIN

	     DELETE 
		 FROM Ingredientes
		 WHERE cod_ingrediente = @cod_ingrediente;

	   END

	   ELSE 
	   --Si caso nao for nemunhum dos comandos
	   BEGIN 

	   print 'INVALIDO....'

	   END
END

--Execu��o

EXEC genrenciarIngredientes 'Inserir',NULL, '�cido L�ctico (Opcional)', 'Derivado de fontes naturais','2023-9-21', '2025-01-22', 3321;
EXEC genrenciarIngredientes 'LER', 3,  NULL, NULL,NULL, NULL, NULL;
EXEC genrenciarIngredientes 'Atualizar', 4, 'Enzimas Coagulantes', 'extra�do de est�mago de animais', '2023-06-13', '2024-02-12', 27;
EXEC genrenciarIngredientes 'Deletar', 3, NULL, NULL, NULL, NULL, NULL;
				   


/*
Este Procedure faz o gerenciamento dos queijos na queijaria
*/

DROP PROCEDURE genrenciarQueijo

 CREATE PROCEDURE genrenciarQueijo
                                    @opcao VARCHAR(50),@cod_queijo INT, @referencia_queijo VARCHAR(50), @peso_liquido float,
									@preco_por_kg float, @data_producao DATE, @data_validade DATE, @quantidade_queijo int

As
  BEGIN 
       IF @opcao = 'Inserir'
	    --Inserir(Create)

		BEGIN

		  INSERT INTO Queijo(referencia_do_queijo, peso_liquido, preco_por_kg, data_producao, data_validade, preco_de_venda, quatidade_queijo)
		           VALUES (@referencia_queijo, @peso_liquido, @preco_por_kg, @data_producao, @data_validade,( @peso_liquido*  @preco_por_kg ), @quantidade_queijo);
       END

        ELSE IF @opcao = 'Ler'
	     -- ler(Read)

	    BEGIN 

	       SELECT referencia_do_queijo
	       FROM Queijo
	       WHERE cod_queijo = @cod_queijo;
	    END
	   
	   ELSE IF  @opcao = 'Atualizar'
	   --Atualizar campo(Uodate)

	   BEGIN
	     UPDATE Queijo
		 SET referencia_do_queijo = @referencia_queijo, peso_liquido = @peso_liquido, preco_por_kg = @preco_por_kg,
			 data_producao = @data_producao, data_validade= @data_validade, preco_de_venda =(@peso_liquido * @preco_por_kg), quatidade_queijo = @quantidade_queijo
		 WHERE cod_queijo = @cod_queijo;

	   END

	   ELSE IF @opcao = 'Deletar'
	   --Deletar(Delete)

	   BEGIN

	     DELETE 
		 FROM Queijo
		 WHERE cod_queijo = @cod_queijo;

	   END

	   ELSE 
	   --Si caso nao for nemunhum dos comandos
	   BEGIN 

	   print 'INVALIDO....'

	   END
END

--Execu��o

EXEC genrenciarQueijo 'Inserir',NULL, 'Queijo Samalica', 1.4, 6.22, '2024-1-7','2024-11-12', 131;
EXEC genrenciarQueijo 'LER', 3,  NULL, NULL,NULL, NULL, NULL, NULL;
EXEC genrenciarQueijo 'Atualizar', 2,' Manchego', 123.4, 2.32, '2024-02-29', '2027-02-12', 266;
EXEC genrenciarQueijo 'Deletar', 3, NULL, NULL, NULL, NULL, NULL, NULL;





/*
Geremciar os colocaboradores da queijaria
*/

CREATE PROCEDURE gerenciarColaborador 
                  @opcao varchar (30),@id_colaborador int,@nome_colaborador varchar(30),
				  @cartao_cidadao int,@funcao varchar(30),@morada_colaborador varchar(30), @email_colaborador varchar(30)

 AS
 BEGIN
	  
	  IF @opcao = 'Inserir'
	     --Inserir (create)
	   BEGIN
		 INSERT INTO Colaborador (nome_colaborador,
							cartao_cidadao,funcao,morada_colaborador,email_colaborador)
					 Values (@nome_colaborador, @cartao_cidadao,@funcao,
							@morada_colaborador , @email_colaborador)
	  END
      ELSE IF @opcao = 'Ler'
	     -- ler(Read)

	    BEGIN 

	       SELECT nome_colaborador from Colaborador
	       WHERE id_colaborador = @id_colaborador;
	    END
	   
	   ELSE IF  @opcao = 'Atualizar'
	   --Atualizar campo(Uodate)

	   BEGIN
	     UPDATE colaborador
		 SET  nome_colaborador = @nome_colaborador,
		      cartao_cidadao = @cartao_cidadao, funcao = @funcao,
			  morada_colaborador = @morada_colaborador,email_colaborador=@email_colaborador
		 WHERE id_colaborador =@id_colaborador;

	   END

	   ELSE IF @opcao = 'Deletar'
	   --Deletar(Delete)

	   BEGIN

	     DELETE 
		 FROM Colaborador
		 WHERE  id_colaborador = @id_colaborador;

	   END

	   ELSE 
	   --Si caso nao for nemunhum dos comandos
	   BEGIN 

	   print 'INVALIDO....'

	   END
END

--Execu��o

EXEC gerenciarColaborador 'Inserir', NULL,'Santiago jos�da cruz', 9924554,'Secretario', 'Rua da Republic n16, Mirndela', 'santiagocruz23@gamil.com';
EXEC gerenciarColaborador 'LER', 1, NULL, NULL, NULL, NULL, NULL;
EXEC gerenciarColaborador 'Atualizar',3,'Maria da rita', 9542384,'Balconista', 'AV 25 Abril n 12, Mirandela', 'Maria23@gmail.com';
EXEC gerenciarColaborador 'Deletar', 5,NULL, NULL, NULL, NULL, NULL;


/*
Este Procedure faz o gerenciamento dos clientes
*/

--DROP PROCEDURE gerenciarClientes;

 CREATE PROCEDURE gerenciarClientes
                                     @opcao VARCHAR(50), @id_cliente INT, @cod_zona INT, @nome_cliente VARCHAR(50), @cartao_cidadao INT,
									 @nif INT, @contacto_cliente INT, @morada_cliente VARCHAR(50), @email_cliente VARCHAR(50)

AS
BEGIN
   IF @opcao = 'Inserir'
   --Inserir(Create
   BEGIN
     INSERT INTO Cliente(cod_zona, nome_cliente, cartao_cidadao, nif, contacto_cliente, morada_cliente, email_cliente)
	                VALUES (@cod_zona, @nome_cliente, @cartao_cidadao, @nif, @contacto_cliente, @morada_cliente, @email_cliente);

   END

   ELSE IF @opcao = 'Ler'

   --LER
   BEGIN 
        SELECT nome_cliente
		FROM Cliente
		WHERE id_cliente = @id_cliente;

   END

   ELSE IF @opcao = 'Atualizar'

   --Atualizar
   BEGIN 
    UPDATE Cliente
    SET nome_cliente = @nome_cliente, cartao_cidadao = @cartao_cidadao, nif = @nif, 
	    contacto_cliente = @contacto_cliente, morada_cliente= @morada_cliente, email_cliente =  @email_cliente
	WHERE id_cliente = @id_cliente;
		 
    END

	ELSE IF @opcao = 'Deletar'
	--DELETAR

	BEGIN 
       DELETE 
	   fROM Cliente
	   WHERE id_cliente = @id_cliente;

	END
	
	ELSE
	--Si nao for nenhum dos casos

	  BEGIN 
	  print 'INVALIDO....';
	  END

END

--Execu��o

EXEC gerenciarClientes 'Inserir', NULL,1, 'Ana Paula Oliveira da silva', 24554, 20034, 99053236, ' Mirandela', 'anapula23@gamil.com';
EXEC gerenciarClientes 'LER', 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL;
EXEC gerenciarClientes 'Atualizar', 3, 5, 'Paulo Almeida',15002, 2000032, 9542384, 'Lisboa(Sete Rios)', 'pauloalmeida23@gmail.com';
EXEC gerenciarClientes 'Deletar', 5,NULL, NULL, NULL, NULL, NULL, NULL, NULL;


/*
Este Procedure faz o gerenciamento os dados das encomendas registadas na queijaria
*/

--DROP PROCEDURE gerenciarEncomenda;

CREATE PROCEDURE gerenciarEncomenda
                              @opcao VARCHAR(50), @id_encomenda INT, @id_colaborador INT, @id_cliente INT, 
						      @cod_zona INT, @data_registo date

As
  BEGIN 
       IF @opcao = 'Inserir'
	    --Inserir(Create)

		BEGIN

		  INSERT INTO encomenda (id_colaborador, id_cliente, cod_zona, data_registo)
		               VALUES   (@id_colaborador, @id_cliente, @cod_zona, @data_registo);

       END

        ELSE IF @opcao = 'Ler'
	     -- ler(Read)

	    BEGIN 

	       SELECT Encomenda.id_cliente, nome_cliente, Encomenda.id_colaborador, nome_colaborador, data_registo

	       FROM Encomenda inner join Cliente on Encomenda.id_cliente = Cliente.id_cliente
		                  inner join Colaborador on Encomenda.id_colaborador = Colaborador.id_colaborador
	       WHERE id_encomenda =  @id_encomenda;
	    END
		
	   ELSE IF  @opcao = 'Atualizar'
	   --Atualizar campo(Uodate)

	   BEGIN
	     UPDATE Encomenda
		 SET id_colaborador = @id_colaborador, id_cliente = @id_cliente,
		     cod_zona = @cod_zona, data_registo = @data_registo
		 WHERE id_encomenda = @id_encomenda;

	   END

	   ELSE IF @opcao = 'Deletar'
	   --Deletar(Delete)

	   BEGIN

	     DELETE 
		 FROM Encomenda
		 WHERE id_encomenda = @id_encomenda;

	   END

	   ELSE 
	   --Si caso nao for nemunhum dos comandos
	   BEGIN 

	   print 'INVALIDO....'

	   END
END

--Execu��o

EXEC gerenciarEncomenda 'Inserir', NULL, 2, 1, 3, '2025-01-22';
EXEC gerenciarEncomenda 'LER', 1, NULL, NULL, NULL, NULL;
EXEC gerenciarEncomenda 'Atualizar',3 , 3, 2,5, '2023-11-12';
EXEC gerenciarEncomenda 'Deletar', 1, NULL, NULL, NULL, NULL;


/*
Este Procedure faz o gerenciamento das encomendas na queiijaria
*/

--DROP PROCEDURE gerenciarEntrega

CREATE PROCEDURE gerenciarEntrega
                  @opcao varchar (30),@cod_entrega int,@id_estafeta int ,@data_entrega date, @id_encomenda int

AS				 
 BEGIN
	  
	  IF @opcao = 'Inserir'
	     --Inserir (create)	   BEGIN
		 Begin

		 INSERT INTO Entrega(id_estafeta,data_entrega, id_encomenda)
					 Values (@id_estafeta,@data_entrega, @id_encomenda);
							
	  END
      Else IF @opcao = 'Ler'
	     -- ler(Read)

	    BEGIN 

	       SELECT Estafetas.nome_estafeta, Entrega.data_entrega from Entrega
		   inner join Estafetas on   Entrega.id_estafeta = Estafetas.id_estafeta
	       WHERE  cod_entrega = @cod_entrega
	    END
	   
	   ELSE IF  @opcao = 'Atualizar'
	   --Atualizar campo(Uodate)

	   BEGIN
	     UPDATE   Entrega
		 SET   
		     id_encomenda = @id_encomenda, id_estafeta = @id_estafeta,
			 data_entrega = @data_entrega
		 WHERE cod_entrega =@cod_entrega;

	   END

	   ELSE IF @opcao = 'Deletar'
	   --Deletar(Delete)

	   BEGIN

	     DELETE 
		 FROM Entrega
		 WHERE  cod_entrega = cod_entrega;

	   END

	   ELSE 
	   --Si caso nao for nemunhum dos comandos
	   BEGIN 

	   print 'INVALIDO....'

	   END
 END

 --Execu��o

EXEC gerenciarEntrega 'Inserir', NULL, 2,'2023-07-01', 1;
EXEC gerenciarEntrega 'LER', 1, NULL, NULL, NULL;
EXEC gerenciarEntrega 'Atualizar',3 , 3, '2023-07-01', 2;
EXEC gerenciarEntrega 'Deletar', 1,NULL, NULL, NULL;


/*
Este Procedure faz o gerenciamento os queijos das encomenda
*/

--DROP PROCEDURE gerenciarEncomenda_Queijo

CREATE PROCEDURE gerenciarEncomenda_Queijo
                  @opcao varchar (30),@new_id_encomenda int ,@new_cod_queijo int , @id_encomenda int, @cod_queijo int , @quantidade int

AS				 
 BEGIN
	  
	  IF @opcao = 'Inserir'
	     --Inserir (create)	   BEGIN
		 Begin

		 INSERT INTO Encomenda_Queijo(id_encomenda, cod_queijo, quantidade,preco_final)
					 Values (@id_encomenda,@cod_queijo, @quantidade,
					 @quantidade * (SELECT preco_de_venda FROM Queijo 
                                        WHERE Queijo.cod_queijo = @cod_queijo) + 12);
							
	  END
      Else IF @opcao = 'Ler'
	     -- ler(Read)

	    BEGIN 

	       SELECT *
		   FROM Encomenda_Queijo
	       WHERE  (id_encomenda = @id_encomenda and cod_queijo = @cod_queijo)
	    END
	   
	   ELSE IF  @opcao = 'Atualizar'
	   --Atualizar campo(Uodate)

	   BEGIN
	     UPDATE   Encomenda_Queijo
		 SET   
		    id_encomenda = @new_id_encomenda, cod_queijo = @new_cod_queijo, quantidade = @quantidade,
			preco_final = @quantidade * (SELECT preco_de_venda FROM Queijo 
                                        WHERE Queijo.cod_queijo = @cod_queijo) + 12
			 
		 WHERE (id_encomenda = @id_encomenda and cod_queijo = @cod_queijo)

	   END

	   ELSE IF @opcao = 'Deletar'
	   --Deletar(Delete)

	   BEGIN

	     DELETE 
		 FROM Encomenda_Queijo
		 WHERE  (id_encomenda = @id_encomenda and cod_queijo = @cod_queijo)

	   END

	   ELSE 
	   --Si caso nao for nemunhum dos comandos
	   BEGIN 

	   print 'INVALIDO....'

	   END
   END
   
 --Execu��o

EXEC gerenciarEncomenda_Queijo 'Inserir', NULL, NULL, 1, 2, 2;
EXEC gerenciarEncomenda_Queijo 'LER',NULL, NULL, 2, 2,  NULL;
EXEC gerenciarEncomenda_Queijo 'Atualizar',1, 3 ,1 , 3, 1 ;
EXEC gerenciarEncomenda_Queijo 'Deletar',NULL, NULL, 1, 3, NULL;

SELECT* from Encomenda_Queijo
SELECT *FROM Queijo


/*
Este Procedure faz o gerenciamento os engredientes do queijos
*/

--DROP PROCEDURE gerenciarQueijo_Ingredientes

CREATE PROCEDURE gerenciarQueijo_Ingredientes
                  @opcao varchar (30),  @new_cod_queijo int,  @new_cod_ingredientes int, @cod_queijo int,@cod_ingrediente int,@quantidade int

AS				 
 BEGIN
	  
	  IF @opcao = 'Inserir'
	     --Inserir (create)	   BEGIN
		 Begin

		 INSERT INTO Queijo_Ingredientes(cod_queijo, cod_ingrediente,quantidade)
					 Values (@cod_queijo, @cod_ingrediente,@quantidade);
							
	  END
      Else IF @opcao = 'Ler'
	     -- ler(Read)

	    BEGIN 

	       SELECT * from  Queijo_Ingredientes
	       WHERE  cod_queijo = @cod_queijo and cod_ingrediente =  @cod_ingrediente
	    END
	   
	   ELSE IF  @opcao = 'Atualizar'
	   --Atualizar campo(Uodate)

	   BEGIN
	     UPDATE   Queijo_Ingredientes
		 SET   
		     cod_queijo = @new_cod_queijo, cod_ingrediente =  @new_cod_ingredientes,
			 quantidade = @quantidade
		 WHERE cod_queijo =@cod_queijo and cod_ingrediente = @cod_ingrediente;
 @opcao = 'Deletar'
	   --Deletar(Delete)

	   BEGIN

	     DELETE 
		 FROM Queijo_Ing
	   END

	   ELSE IFredientes
		 WHERE  cod_queijo = @cod_queijo and cod_ingrediente = @cod_ingrediente;

	   END

	   ELSE 
	   --Si caso nao for nemunhum dos comandos
	   BEGIN 

	   print 'INVALIDO....'

	   END
 END

-- Execu��o

EXEC gerenciarQueijo_Ingredientes 'Inserir', NULL, NULL, 4, 4  , 42;
EXEC gerenciarQueijo_Ingredientes 'LER', NULL, NULL, 2, 2,  NULL;
EXEC gerenciarQueijo_Ingredientes 'Atualizar',4, 2, 2,1 , 10;
EXEC gerenciarQueijo_Ingredientes 'Deletar',  NULL, NULL, 2, 3, NULL;





/*
Este Procedure faz o gerenciamento os queijos das encomenda
*/

--DROP PROCEDURE gerenciarEstafeta_Zona

CREATE PROCEDURE gerenciarEstafeta_Zona
                  @opcao varchar (30), @new_cod_zona int,  @new_id_estafeta int, @cod_zona int, @id_estafeta int , @data_entrega_aoCliente date

AS				 
 BEGIN
	  
	  IF @opcao = 'Inserir'
	     --Inserir (create)	   BEGIN
		 Begin


		   if ((SELECT COUNT(*) FROM Estafeta_Zona WHERE cod_zona = @cod_zona) < 3)
		             INSERT INTO Estafeta_Zona(cod_zona, id_estafeta, data_entrega_aoCliente)
					 Values (@cod_zona, @id_estafeta, @data_entrega_aoCliente);
					
		         ELSE
		            PRINT 'QUANTIDADE ESTAFETA LOTADO'

		 
	  END
      Else IF @opcao = 'Ler'
	     -- ler(Read)

	    BEGIN 

	       SELECT *
		   FROM Estafeta_Zona
	       WHERE  (cod_zona = @cod_zona and id_estafeta = @id_estafeta)
	    END
	   
	   ELSE IF  @opcao = 'Atualizar'
	   --Atualizar campo(Uodate)

	   BEGIN
	     UPDATE   Estafeta_Zona
		 SET   
		   cod_zona = @new_cod_zona, id_estafeta = @new_id_estafeta, data_entrega_aoCliente = @data_entrega_aoCliente
			 
		 WHERE(cod_zona = @cod_zona and id_estafeta = @id_estafeta)

	   END

	   ELSE IF @opcao = 'Deletar'
	   --Deletar(Delete)

	   BEGIN

	     DELETE 
		 FROM Estafeta_Zona
		 WHERE  (cod_zona = @cod_zona and id_estafeta = @id_estafeta)

	   END

	   ELSE 
	   --Si caso nao for nemunhum dos comandos
	   BEGIN 

	   print 'INVALIDO....'

	   END
 END

 -- Execu��o

EXEC gerenciarEstafeta_Zona 'Inserir', NULL, NULL, 2, 4, '2024-1-12';
EXEC gerenciarEstafeta_Zona 'LER',NULL, NULL, 2, 2,  NULL;
EXEC gerenciarEstafeta_Zona 'Atualizar',3, 1, 2 , 2,'2024-1-12';
EXEC gerenciarEstafeta_Zona 'Deletar',NULL, NULL, 1, 1, NULL;




/*
Metodos da queijarai 
*/


/*
Metodos da clase cliente
*/

--listar Todos os Clientes

CREATE PROCEDURE listarTodosClientes

AS
   SELECT nome_cliente, cartao_cidadao
   FROM Cliente

 EXEC listarTodosClientes;


--Listar Todos os Clientes que inicia com a determinada letra

CREATE PROCEDURE listarClientePorLetra @primeiraLetra varchar(100)         

AS
   SELECT nome_cliente, cartao_cidadao
   FROM Cliente
   WHERE nome_cliente LIKE @primeiraLetra


 EXEC listarClientePorLetra 'A%';


 /*
 Listar Cliente de uma detreminada zona
 */

-- DROP PROCEDURE listarClientesDe_Zona

 CREATE PROCEDURE listarClientesDe_Zona @nome_zona varchar(50)

 As

  SELECT Cliente.nome_cliente, Cliente.cartao_cidadao, Zona.nome_zona, Zona.codigo_postal
  FROM Cliente INNER JOIN Zona on Cliente.cod_zona = Zona.cod_zona

  WHERE Zona.nome_zona Like @nome_zona


  EXEC listarClientesDe_Zona 'mirandela'

  /*
  Constrar clientes existentes em uma zona
  */
  DROP PROCEDURE contarClientesNaZona

 CREATE PROCEDURE contarClientesNaZona @nome_zona varchar(50)

 As

     SELECT Zona.nome_zona, COUNT(*) AS Total_Clientes

     FROM Cliente INNER JOIN Zona on Cliente.cod_zona = Zona.cod_zona

     WHERE Zona.nome_zona LIKE @nome_zona
	 GROUP  BY Zona.nome_zona

EXEC contarClientesNaZona 'MIRANDELA';



/*
Metodos da classe colaborador
*/

--listar Todos os Colaboradores 

CREATE PROCEDURE listarTodosColaboradores

AS
   SELECT nome_colaborador, cartao_cidadao
   FROM Colaborador

 EXEC listarTodosColaboradores;


 
--Pesquisar colcaborador

CREATE PROCEDURE pesquisarColaboradorPorNome @nome varchar(100)         

AS
   SELECT*
   FROM Colaborador
   WHERE nome_colaborador LIKE @nome


 EXEC pesquisarColaboradorPorNome 'jo�o%';



 --Total Colaboradores

 CREATE PROCEDURE totalColaboradores

 AS

 SELECT COUNT(*) Total
 FROM Colaborador


 EXEC totalColaboradores

 --Monstrar  a funcao do colaborador

 CREATE PROCEDURE funcao_colaborador @id_colaborador int
 AS

   SELECT nome_colaborador, funcao
   FROM Colaborador
   WHERE id_colaborador = @id_colaborador


EXEC funcao_colaborador 4


 /*
 Metodos da classe Encomenda
 */


 --Monstrar Cliente e o colaborador da ecomenda

 CREATE PROCEDURE detalhesEncomenda @id_encomenda INT

AS

  SELECT Cliente.nome_cliente, Cliente.contacto_cliente, 
  Zona.nome_zona,
  Colaborador.id_colaborador, Colaborador.nome_colaborador,
  Encomenda.data_registo

  FROM Encomenda
  INNER JOIN Cliente ON  Encomenda.id_cliente = Cliente.id_cliente
  INNER JOIN Zona ON Encomenda.cod_zona = Zona.cod_zona
  INNER jOIN Colaborador ON Encomenda.id_colaborador = Colaborador.id_colaborador

  WHERE Encomenda.id_encomenda = @id_encomenda

  EXEC detalhesEncomenda 1




  --Listas Todas os cliente que efectuaram a encomeda entre datas

  CREATE PROCEDURE registo_de_periodo @data_inicio DATE,  @data_fim DATE


  AS

    SELECT Encomenda.id_encomenda,
	Encomenda.id_cliente, Cliente.nome_cliente

	From Encomenda
	INNER JOIN Cliente ON Encomenda.id_cliente = Cliente.id_cliente


	WHERE data_registo BETWEEN @data_inicio and @data_fim

	
	EXEC registo_de_periodo  '2023-11-12','2024-1-12'
	SELECT*
	FROM Encomenda



	/*

	Metodos da classe Ingredientes
	*/

	/*
	Quantidade disponiveis em stock de um ingrediente 
	*/

CREATE PROCEDURE quantidade_ingredientes @nome_ingrediente varchar(50)


AS 
  SELECT nome_ingrediente, quantidade_ingrediente
  FROM Ingredientes

  WHERE nome_ingrediente = @nome_ingrediente
  

EXEC quantidade_ingredientes 'Leite Fresco'


/*
Apresentar a maior quantidade de ingrediente
*/

CREATE PROCEDURE maior_quantidade

AS

SELECT  MAX(quantidade_ingrediente)AS Max_quantidade
FROM Ingredientes


EXEC maior_quantidade



/*
Apresentar a menor quantidade de ingrediente
*/

CREATE PROCEDURE menor_quantidade

AS

SELECT  MIN(quantidade_ingrediente)AS Max_quantidade
FROM Ingredientes

EXEC  menor_quantidade



/*
Metodo da classe queijo
*/

/*
Lista todos os Queijos da queijaria
*/

CREATE PROCEDURE lista_totos_queijos
AS
SELECT referencia_do_queijo, preco_por_kg, preco_de_venda, quatidade_queijo
FROM Queijo

EXEC lista_totos_queijos

/*
Mostra todos os queijos com preco de venda menos que 10

*/


CREATE PROCEDURE mostrarOsPreco_baixo @preco float

As

  SELECT cod_queijo, referencia_do_queijo, quatidade_queijo 
  FROM Queijo
  WHERE preco_de_venda <= @preco


EXEC mostrarOsPreco_baixo 5.0


/*
Metodo da classe Queijo_ingredientes
*/

/*
Listar todos os ingredientes de um determinado queijo
*/


CREATE PROCEDURE listar_Ingredientes_queijo @nome_queijo varchar(50)
As

   SELECT Ingredientes.nome_ingrediente
   FROM Queijo_Ingredientes
   INNER JOIN Ingredientes ON Queijo_Ingredientes.cod_ingrediente = Ingredientes.cod_ingrediente
   
   WHERE Queijo_Ingredientes.cod_queijo IN (SELECT cod_queijo
                                           FROM Queijo
										   WHERE referencia_do_queijo LIKE @nome_queijo)


EXEC listar_Ingredientes_queijo 'Serra da Estrela'


/*
Mostraa quantidade de um ingrediente unsada na queijaria
*/

CREATE PROCEDURE quant_usado_ingrediente @cod_ingrediente int

AS
   SELECT SUM(Quantidade) AS TOTAL
   FROM Queijo_Ingredientes
   WHERE cod_ingrediente = @cod_ingrediente


   EXEC quant_usado_ingrediente 1



/*
Metodos da classe zona
*/

/*
Apresenta a Area de uma zona
*/

CREATE PROCEDURE area_zona @nome_zona VARCHAR(50)

AS 
  
  SELECT nome_zona, area
  FROM Zona
  WHERE nome_zona LIKE @nome_zona

  EXEC area_zona 'ChaVEs'


  /*
  Metodos da classe encomenda_Queijos
  */

  /* Metodo para saber o tipo de queijo que esta num encomenda  e a sua data de producao*/

 CREATE PROCEDURE     Mostrar_queijo_na_encomenda  @id_encomenda int
	AS    
	    SELECT  Queijo.cod_queijo, referencia_do_queijo, Queijo.data_producao
       

		FROM Queijo
		INNER JOIN Encomenda_Queijo ON Encomenda_Queijo.cod_queijo = Queijo.cod_queijo
		INNER JOIN Encomenda ON   Encomenda_Queijo.id_encomenda = Encomenda.id_encomenda

		where Encomenda.id_encomenda = @id_encomenda;


EXEC Mostrar_queijo_na_encomenda 2

 /*
 Metodo para saber qual foi o cliente que pediu uma encomenda com um determinado tipo de queijo
 */

 CREATE PROCEDURE saber_cliente_da_encomenda  @id_encomenda int,@cod_queijo int
	as    
	    SELECT 
        Cliente.nome_cliente,Cliente.morada_cliente
		FROM Queijo
		inner join Encomenda_Queijo on Encomenda_Queijo.cod_queijo = Queijo.cod_queijo
		inner join Encomenda on   Encomenda_Queijo.id_encomenda = Encomenda.id_encomenda
		inner join Cliente on Encomenda.id_cliente = Cliente.id_cliente

		where Encomenda.id_encomenda = @id_encomenda and   Queijo.cod_queijo = @cod_queijo


Exec saber_cliente_da_encomenda  2,1


/*
Metodos da classe Entrega
*/

--Metodo que mostra total de entregas de um estafeta
  

  Create procedure Total_entrega_do_Estafeta  @nome_estafeta varchar(30)
		as
		select  Estafetas.nome_estafeta, Count(*) as total_entrega
		from Entrega
		inner join Estafetas on  Entrega.id_estafeta = Estafetas.id_estafeta

		where  Estafetas.nome_estafeta  like @nome_estafeta
		Group by Estafetas.nome_estafeta
		

     
	Exec Total_entrega_do_Estafeta 'Santigo%' 
	

/* Metodo para saber a data de uma entrega
  */

 CREATE PROCEDURE  mostrar_data_entrega  @cod_entrega INT
AS
		SELECT cod_entrega, data_entrega
		FROM Entrega
		WHERE cod_entrega = @cod_entrega


 Exec mostrar_data_entrega  3


 /*
 Metodos da classe Estafeta_zona
 */

 /* Metodo para  saber quais estafetas fizerma entrega numa zona numa determinada data
  */

CREATE PROCEDURE Listar_estafetas_por_zona_data  @cod_zona INT, @data_entrega DATE
AS
       SELECT Estafetas.nome_estafeta
	   FROM Estafetas
	   INNER JOIN  Estafeta_zona ON Estafetas.id_estafeta = Estafeta_zona.id_estafeta
	   INNER JOIN Zona  ON Estafeta_zona.cod_zona = Zona.cod_zona

	   WHERE  Zona.cod_zona = @cod_zona and Estafeta_zona.data_entrega_aoCliente = @data_entrega

	   GROUP by Estafetas.nome_estafeta

EXEC Listar_estafetas_por_zona_data  2,'2024-01-12'


/* Mostrar todos os estafetas de uma zona */

CREATE PROCEDURE Mostrar_estafetas_da_zona  @cod_zona INT
 AS
	   SELECT Estafetas.nome_estafeta
	   FROM Estafetas
	   INNER JOIN  Estafeta_zona ON Estafetas.id_estafeta = Estafeta_zona.id_estafeta
	   INNER JOIN Zona  ON Estafeta_zona.cod_zona = Zona.cod_zona

	   WHERE  Zona.cod_zona = @cod_zona 

	   GROUP by Estafetas.nome_estafeta


EXEC Mostrar_estafetas_da_zona  2



/*
Metodos da classe Estafetas
*/

/*Mostrar os estafetas por primeiro dois numeros de cartao de cidadao */

CREATE PROCEDURE Mostrar_estafeta_por_2_primeiros_numeros @dois_numeros int
   AS  
     SELECT
	 Estafetas.nome_estafeta,Estafetas.morada_estafeta
	 FROM Estafetas
	 WHERE LEFT (cartao_cidadao,2) = @dois_numeros;


	Exec Mostrar_estafeta_por_2_primeiros_numeros 12

 /*Metodo Estafetas */
/*Mostrar os estafetas e os seus contactos atrav�s do ultimos dois numeros de cartao de cidadao */

Create procedure Mostrar_estafeta_por_2_ultimos_numeros @dois_numeros int
   as  
     select
	 Estafetas.nome_estafeta,Estafetas.contacto
	 from Estafetas
	 where RIGHT (cartao_cidadao,2) = @dois_numeros;


	Exec Mostrar_estafeta_por_2_ultimos_numeros 21



	 /* Trigger que � ativado quando  uma encomenda  que contem um tipo especifico de queijo � feita */
 CREATE TRIGGER trgQuantidadequeijo
 ON Encomenda_Queijo --A tabela em que � inserida os dados
 FOR INSERT
 AS
 BEGIN
	DECLARE @id_encomenda  INT,-- os para a tabela Encomenda_Queijo
			@cod_queijo    INT,
			@quantidade     INT
			
    SELECT  @id_encomenda =  id_encomenda,@cod_queijo = cod_queijo,@quantidade  = quantidade From INSERTED --inser��o de dados
	 
	 UPDATE Queijo   -- Aqui acontece a atualizao da quantidade do queijo apos a inser��o de dados na tabela Encomenda_Queijo
	 Set  quatidade_queijo = quatidade_queijo - @quantidade --atualiza a quantidade
	 Where	Queijo.cod_queijo = @cod_queijo  -- qual queijo em que a quantidade � afetada
	 SELECT * FROM Queijo --Mostras todos os dados da tabela Queijo com a quantidade ja alterada

 End
 GO
 
INSERT INTO Encomenda_Queijo(id_encomenda,cod_queijo,quantidade)
			VALUES(2,2,12)

USE control_vendedores;

CREATE TABLE vendedor (
  idvendedor INT PRIMARY KEY AUTO_INCREMENT,
  nome VARCHAR(100) NOT NULL,
  salario DECIMAL(10,2)
);

INSERT INTO `vendedor`(nome,salario)VALUES('Andre',15000);
INSERT INTO `vendedor`(nome,salario)VALUES('Thiago',14900);
INSERT INTO `vendedor`(nome,salario)VALUES('Carlos',14800);
INSERT INTO `vendedor`(nome,salario)VALUES('Gustavo',14500);
INSERT INTO `vendedor`(nome,salario)VALUES('Machado',13500);

select *from vendedor;

CREATE TABLE endereco(
  idendereco INT PRIMARY KEY AUTO_INCREMENT,
  rua VARCHAR(100),
  cidade VARCHAR(50),
  estado CHAR(2),
  idvendedor INT UNIQUE,
  FOREIGN KEY (idvendedor) REFERENCES vendedor(idvendedor)
);

INSERT INTO `endereco`(rua,cidade,estado,idvendedor)VALUES('R.Praia Grande','Joinville','SC',1);
INSERT INTO `endereco`(rua,cidade,estado,idvendedor)VALUES('R.Witmarsum','Joinville','SC',2);
INSERT INTO `endereco`(rua,cidade,estado,idvendedor)VALUES('R.Apucarana','Joinville','SC',3);
INSERT INTO `endereco`(rua,cidade,estado,idvendedor)VALUES('R.Jataí','Joinville','SC',4);
INSERT INTO `endereco`(rua,cidade,estado,idvendedor)VALUES('R.Paraiso','Joinville','SC',5);

SELECT * FROM endereco;

CREATE VIEW vw_vendedor_publico AS
SELECT idvendedor, nome
FROM vendedor;

CREATE TABLE produto(
	idproduto INT AUTO_INCREMENT PRIMARY KEY,
	descricao VARCHAR(150) NOT NULL
);

INSERT INTO `produto`(descricao)VALUES('Escova dental');
INSERT INTO `produto`(descricao)VALUES('Creme dental');
INSERT INTO `produto`(descricao)VALUES('Lencol 180 fios');
INSERT INTO `produto`(descricao)VALUES('Escova dental');
INSERT INTO `produto`(descricao)VALUES('Creme dental');
INSERT INTO `produto`(descricao)VALUES('Escova dental');
INSERT INTO `produto`(descricao)VALUES('Lencol 180 fios');
INSERT INTO `produto`(descricao)VALUES('Escova dental');
INSERT INTO `produto`(descricao)VALUES('Creme dental');
INSERT INTO `produto`(descricao)VALUES('Lencol 180 fios');

SELECT * FROM produto;

CREATE TABLE venda (
	idvenda INT AUTO_INCREMENT PRIMARY KEY,
	datavenda DATE NOT NULL,
    idproduto INT NOT NULL,
    FOREIGN KEY (idproduto) REFERENCES produto(idproduto)
    );
    
INSERT INTO `venda`(datavenda, idproduto) VALUES ('2025-01-01',1);
INSERT INTO `venda`(datavenda,idproduto) VALUES ('2025-01-01',2);
INSERT INTO `venda`(datavenda,idproduto) VALUES ('2025-01-02',3);
INSERT INTO `venda`(datavenda,idproduto) VALUES ('2025-01-03',4);

SELECT *FROM venda;

CREATE VIEW vw_vendas_produtos AS 
SELECT
	v.datavenda,
    p.descricao
FROM venda AS v
JOIN produto AS p 
ON p.idproduto = v.idproduto
ORDER BY v.datavenda DESC;

CREATE VIEW vw_total_vendas AS SELECT COUNT(*)AS total_vendas FROM venda;

CREATE VIEW vw_vendas_por_produto AS
SELECT
	p.descricao,
    COUNT(v.idvenda) AS total_vendido
FROM produto AS p
LEFT JOIN venda AS v ON v.idproduto=p.idproduto
GROUP BY p.descricao;

CREATE VIEW vw_vendas_por_vendedor AS 
SELECT
	ve.nome AS vendedor,
    COUNT(v.idvenda) AS total_vendas
FROM vendedor AS ve
LEFT JOIN venda AS v ON v.idvendedor = ve.idvendedor
GROUP BY ve.nome;

    
    


-------INSERT CLIENTES-------
INSERT INTO Cad_Cli(nome, cpf, email)
VALUES
('LEANDRO ANDRIOLI','012.123.123.45','leandro@andriolidrones.com'),
('DEBORA ANDRIOLI','016.123.876.71','debora@andriolidrones.com'),
('LISLEY ANDRIOLI','017.183.103.41','lisley@andriolidrones.com'),
('CARLOS ANDRADE','002.003.103.99','teste@teste.com');

-------INSERT ENDERECOS-------
INSERT INTO Cad_End(logradouro, cep, numero, id_cli)
VALUES
('ALFREDO BUDANT','83250000', '10', 13),
('ANTONIO MIOTTO','83250001', '11', 14),
('SAVINO TRIPODI','83250002', '12', 15),
('RUA 30','83250000','22', 16);

-------INSERT PRODUTOS-------
INSERT INTO Cad_Prod(marca, modelo, descricao, preco, qtd_estoque)
VALUES
('DJI','PHANTOM 3 STD', 'SEMI PROFISSIONAL', '3000','5'),
('XIAOMI','FIMI 5', 'SEMI PROFISSIONAL', '1900','2'),
('DJI','AIR 2S', 'PROFISSIONAL', '6900','7'),
('DJI','PROPELLER FULL','PROFISSIONAL','100','10');

-------INSERT TELEFONES-------
INSERT INTO Cad_Tel(ddd, telefone, id_cli)
VALUES
('41','999532726', 13),
('11','999532700', 14),
('41','997539959', 15),
('19','999990000', 16);

-------INSERT ITENS DO PEDIDO-------
INSERT INTO Item_Ped(quantidade, id_prod)
VALUES
('1', 3),
('2', 1),
('1', 2),
('1', 4);

-------INSERT PEDIDO DE VENDA-------
INSERT INTO Ped_Ven(data, forma_pgto, status_entrega, id_cli, id_itemped)
VALUES
('10.11.2025','PIX','ENTREGUE', 13, 3),
('10.11.2025','PIX','ENTREGUE', 14, 2),
('10.11.2025','PIX','ENTREGUE', 15, 1),
('27.11.2025','CREDITO','A CAMINHO', 16, 4);

-------INSERT AVALIACAO PRODUTOS-------
INSERT INTO Ava_Prod(comentario, data, id_cli, id_prod)
VALUES
('EXCELENTE PRODUTO','20.11.2025', 13 , 1),
('GOSTEI MUITO','22.11.2025', 14 , 2),
('ADOREI SHOW','23.11.2025', 15 , 3),
('MUITO BOM PRODUTO','29.11.2025', 16, 4);
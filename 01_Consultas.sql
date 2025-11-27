------HISTÓRICO COMPLETO CLIENTES------
SELECT 
    c.id_cli,
    c.nome,
    c.cpf,
    c.email,

    e.logradouro,
    e.numero,
    e.cep,

    t.ddd,
    t.telefone,

    p.id_ped,
    p.data AS data_pedido,
    p.forma_pgto,
    p.status_entrega,

    ip.id_itemped,
    ip.quantidade,
    
    prod.marca,
    prod.modelo,
    prod.descricao,
    prod.preco,

    a.comentario AS avaliacao,
    a.data AS data_avaliacao

FROM Cad_Cli c
LEFT JOIN Cad_End e      ON e.id_cli = c.id_cli
LEFT JOIN Cad_Tel t      ON t.id_cli = c.id_cli
LEFT JOIN Ped_Ven p      ON p.id_cli = c.id_cli
LEFT JOIN Item_Ped ip    ON ip.id_itemped = p.id_itemped
LEFT JOIN Cad_Prod prod  ON prod.id_prod = ip.id_prod
LEFT JOIN Ava_Prod a     ON a.id_cli = c.id_cli

WHERE c.id_cli = 16;

------PRODUTOS DO CLIENTE------
SELECT 
    c.nome AS cliente,
    prod.id_prod,
    prod.marca,
    prod.modelo,
    prod.descricao,
    prod.preco,
    ip.quantidade,
    pv.data AS data_pedido,
    pv.forma_pgto,
    pv.status_entrega
FROM Cad_Cli c
JOIN Ped_Ven pv      ON pv.id_cli = c.id_cli
JOIN Item_Ped ip     ON ip.id_itemped = pv.id_itemped
JOIN Cad_Prod prod   ON prod.id_prod = ip.id_prod
WHERE c.id_cli = 16;

-----HISTÓRICO DE VENDAS------
SELECT 
    c.id_cli,
    c.nome AS cliente,
    
    pv.id_ped,
    pv.data AS data_pedido,
    pv.forma_pgto,
    pv.status_entrega,

    prod.id_prod,
    prod.marca,
    prod.modelo,
    prod.descricao,
    prod.preco,

    ip.quantidade

FROM Cad_Cli c
JOIN Ped_Ven pv      ON pv.id_cli = c.id_cli
JOIN Item_Ped ip     ON ip.id_itemped = pv.id_itemped
JOIN Cad_Prod prod   ON prod.id_prod = ip.id_prod

ORDER BY c.id_cli, pv.id_ped;
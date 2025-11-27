------ATUALIZANDO O EMAIL DO CLIENTE 13------
UPDATE Cad_Cli
set email = 'leandro.pga@gmail.com'
where id_cli =13;

------ATUALIZANDO OS DADOS DE ENDEREÇO DO CLIENTE 13------
UPDATE Cad_End
set 
    logradouro = 'MARLIN COUTO',
    cep = '83203970',
    numero = '334'
where id_cli =13;

------ATUALIZANDO NUMERO DE TELEFONE DE 3 CLIENTES------
UPDATE Cad_Tel
SET telefone = CASE id_tel
    WHEN 1 THEN '999999999'
    WHEN 2 THEN '988888888'
    WHEN 3 THEN '977777777'
END
WHERE id_tel IN (1, 2, 3);


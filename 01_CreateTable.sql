BEGIN TRANSACTION;

-----TABELA CLIENTE-----
Create table Cad_Cli (
    id_cli INTEGER PRIMARY KEY AUTOINCREMENT,
    nome TEXT NOT NULL,
    cpf TEXT(20),
    email TEXT(50)
);

-----TABELA ENDERECO-----
Create table Cad_End (
    id_end INTEGER PRIMARY KEY AUTOINCREMENT,
    logradouro TEXT NOT NULL,
    cep TEXT(10),
    numero TEXT(10),
    id_cli INTEGER,
    FOREIGN KEY (id_cli) REFERENCES Cad_Cli(id_cli)
);

-----TABELA TELEFONE-----
Create table Cad_Tel (
    id_tel INTEGER PRIMARY KEY AUTOINCREMENT,
    ddd TEXT(2) NOT NULL,
    telefone TEXT(15),
    id_cli INTEGER,
    FOREIGN KEY (id_cli) REFERENCES Cad_Cli(id_cli)
);

-----TABELA PRODUTO-----
Create table Cad_Prod (
    id_prod INTEGER PRIMARY KEY AUTOINCREMENT,
    marca TEXT(100) NOT NULL,
    modelo TEXT(100),
    descricao TEXT(300),
    preco TEXT(10),
    qtd_estoque TEXT(5)
);

-----TABELA ITEM DO PEDIDO-----
Create table Item_Ped (
    id_itemped INTEGER PRIMARY KEY AUTOINCREMENT,
    quantidade TEXT(2) NOT NULL,
    id_prod INTEGER,
    FOREIGN KEY (id_prod) REFERENCES Cad_Prod(id_prod)
);

-----TABELA PEDIDO DE VENDA-----
Create table Ped_Ven (
    id_ped INTEGER PRIMARY KEY AUTOINCREMENT,
    data TEXT NOT NULL,
    forma_pgto TEXT(20),
    status_entrega TEXT(100),
    id_itemped INTEGER,
    FOREIGN KEY (id_cli) REFERENCES Cad_Cli(id_cli)
    FOREIGN KEY (id_itemped) REFERENCES Item_Ped(id_itemped)
);

-----TABELA AVALIACAO-----
Create table Ava_Prod (
    id_ava INTEGER PRIMARY KEY AUTOINCREMENT,
    comentario TEXT(300),
    data TEXT,
    id_cli INTEGER,
    id_prod INTEGER,
    FOREIGN KEY (id_cli) REFERENCES Cad_Cli(id_cli)
    FOREIGN KEY (id_prod) REFERENCES Cad_Prod(id_prod)
);

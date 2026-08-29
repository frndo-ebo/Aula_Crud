create database if not exists Aula_Crud;
use Aula_Crud;
-- Tabela Produtos -- 

create table if not exists produtos (
    id int auto_increment primary key,
    nome varchar(100) not null,
    preco decimal (10,2) not null
);

-- Dados Iniciais --

INSERT INTO produtos (nome, preco)
values
('Teclado', 150.00),
('Mouse', 80.00);

-- remoção caso procedures já existam --

drop procedure if exists sp_listar_produtos;

delimiter //

create procedure sp_listar_produtos()
begin

    SELECT
        id,
        nome,
        preco
    FROM produtos
    order by id;

end //

delimiter ;

-- Create - Cadastrar produto
DELIMITER //

CREATE PROCEDURE sp_cadastrar_produto(
    IN p_nome VARCHAR(100),
    IN p_preco DECIMAL(10,2)
)
BEGIN

    INSERT INTO produtos (
        nome,
        preco
    )
    VALUES (
        p_nome,
        p_preco
    );

    SELECT 
        LAST_INSERT_ID() AS id;

END //
DELIMITER ;

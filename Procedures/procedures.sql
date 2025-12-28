CREATE OR REPLACE PROCEDURE PRC_ATUALIZAR_STATUS_SAFRA(
    p_id_cultura INT,
    p_novo_status VARCHAR
)
LANGUAGE plpgsql
AS $$
BEGIN
    UPDATE TBL_CULTURA
    SET STATUS = p_novo_status
    WHERE ID_CULTURA = p_id_cultura;
END;
$$;


CREATE OR REPLACE FUNCTION PRC_CALCULAR_MARGEM_LUCRO(
    p_id_venda INT,
    p_custo DECIMAL
) RETURNS DECIMAL
LANGUAGE plpgsql
AS $$
DECLARE
    v_valor_total DECIMAL;
    v_margem DECIMAL;
BEGIN
    SELECT VALOR_TOTAL INTO v_valor_total
    FROM TBL_VENDA
    WHERE ID_VENDA = p_id_venda;

    v_margem := v_valor_total - p_custo;
    RETURN v_margem;
END;
$$;


CREATE OR REPLACE PROCEDURE PRC_REGISTRAR_PRODUTOR(
    p_nome VARCHAR,
    p_cpf_cnpj VARCHAR,
    p_regiao VARCHAR,
    p_telefone VARCHAR,
    p_email VARCHAR
)
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO TBL_PRODUTOR (NOME, CPF_CNPJ, REGIAO, TELEFONE, EMAIL)
    VALUES (p_nome, p_cpf_cnpj, p_regiao, p_telefone, p_email);
END;
$$;


CREATE OR REPLACE FUNCTION PRC_RELATORIO_VENDAS_PRODUTOR(
    p_id_produtor INT
) RETURNS TABLE (
    ID_VENDA INT,
    PRODUTO VARCHAR,
    QUANTIDADE DECIMAL,
    VALOR_TOTAL DECIMAL,
    DATA_VENDA DATE
)
LANGUAGE plpgsql
AS $$
BEGIN
    RETURN QUERY
    SELECT 
        V.ID_VENDA,
        V.PRODUTO,
        V.QUANTIDADE,
        V.VALOR_TOTAL,
        V.DATA_VENDA
    FROM TBL_VENDA V
    WHERE V.ID_PRODUTOR = p_id_produtor;
END;
$$;


CREATE OR REPLACE PROCEDURE PRC_ATUALIZAR_ESTOQUE(
    p_id_estoque INT,
    p_nova_quantidade INT
)
LANGUAGE plpgsql
AS $$
BEGIN
    UPDATE TBL_ESTOQUE
    SET QUANTIDADE = p_nova_quantidade
    WHERE ID_ESTOQUE = p_id_estoque;
END;
$$;

from connect_db import query

# Vendas totais por produtor
df_vendas = query("""
    SELECT P.NOME, SUM(V.VALOR_TOTAL) AS TOTAL_VENDAS
    FROM TBL_VENDA V
    INNER JOIN TBL_PRODUTOR P ON V.ID_PRODUTOR = P.ID_PRODUTOR
    GROUP BY P.NOME
""")
print("Vendas por produtor:")
print(df_vendas)

# Produtos mais vendidos
df_produtos = query("""
    SELECT PRODUTO, SUM(QUANTIDADE) AS TOTAL_QTD
    FROM TBL_VENDA
    GROUP BY PRODUTO
    ORDER BY TOTAL_QTD DESC
""")
print("\nProdutos mais vendidos:")
print(df_produtos)

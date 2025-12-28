from connect_db import query

# Estoque atual por produtor
df_estoque = query("""
    SELECT P.NOME, E.ITEM, E.QUANTIDADE, E.UNIDADE
    FROM TBL_ESTOQUE E
    INNER JOIN TBL_PRODUTOR P ON E.ID_PRODUTOR = P.ID_PRODUTOR
""")
print("Estoque consolidado:")
print(df_estoque)

# Itens com baixo estoque
df_alerta = query("""
    SELECT ITEM, QUANTIDADE, UNIDADE
    FROM TBL_ESTOQUE
    WHERE QUANTIDADE < 50
""")
print("\nItens com baixo estoque:")
print(df_alerta)


from connect_db import query

# Lista todos os produtores
df_produtores = query("SELECT * FROM TBL_PRODUTOR")
print("Produtores cadastrados:")
print(df_produtores)

# Quantidade de produtores por região
df_regiao = query("""
    SELECT REGIAO, COUNT(*) AS QTD_PRODUTORES
    FROM TBL_PRODUTOR
    GROUP BY REGIAO
""")
print("\nProdutores por região:")
print(df_regiao)

from connect_db import query

# Quantidade de animais por tipo
df_rebanho = query("""
    SELECT TIPO_ANIMAL, SUM(QUANTIDADE) AS TOTAL_ANIMAIS
    FROM TBL_REBANHO
    GROUP BY TIPO_ANIMAL
""")
print("Resumo de rebanho:")
print(df_rebanho)

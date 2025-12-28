from connect_db import query

# Produtividade por cultura
df_cultura = query("""
    SELECT TIPO_CULTURA, SUM(AREA_HECTARES) AS AREA_TOTAL
    FROM TBL_CULTURA
    GROUP BY TIPO_CULTURA
""")
print("Área total por cultura:")
print(df_cultura)

# Status das safras
df_status = query("""
    SELECT STATUS, COUNT(*) AS QTD
    FROM TBL_CULTURA
    GROUP BY STATUS
""")
print("\nStatus das safras:")
print(df_status)

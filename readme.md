
---

## 🗄️ Estrutura de Banco de Dados

### **Tabelas Principais**
- `TBL_PRODUTOR` → cadastro de produtores rurais  
- `TBL_CULTURA` → culturas agrícolas (milho, soja, café etc.)  
- `TBL_REBANHO` → rebanhos (bovinos, aves, suínos etc.)  
- `TBL_VENDA` → vendas de produtos agropecuários  
- `TBL_ESTOQUE` → estoque de insumos e produtos  

### **Tabelas Auxiliares (Jobs)**
- `TBL_BACKUP` → registros de backup diário  
- `TBL_RELATORIO_VENDAS` → consolidação semanal de vendas  
- `TBL_ALERTA_ESTOQUE` → alertas de estoque baixo  

---

## 🌱 Seeds (Dados Iniciais)

Exemplos de dados inseridos:
- Produtores: João Silva, Maria Oliveira, Carlos Souza  
- Culturas: Milho, Soja, Café, Algodão  
- Rebanhos: Bovinos, Suínos, Aves  
- Vendas: Milho, Café, Algodão, Suínos  
- Estoque: sementes, ração, adubo, vacinas  

---

## 🔎 Views

- `VW_PRODUTIVIDADE_CULTURA` → produtividade por cultura  
- `VW_RESUMO_REBANHO` → resumo de rebanho por produtor  
- `VW_RELATORIO_VENDAS` → relatório consolidado de vendas  
- `VW_ESTOQUE_CONSOLIDADO` → estoque por produtor  
- `VW_PAINEL_AGRO` → visão integrada para relatórios no Power BI  

---

## ⚙️ Procedures

- `PRC_ATUALIZAR_STATUS_SAFRA` → atualizar status da safra  
- `PRC_CALCULAR_MARGEM_LUCRO` → calcular margem de lucro de vendas  
- `PRC_REGISTRAR_PRODUTOR` → cadastrar novo produtor  
- `PRC_RELATORIO_VENDAS_PRODUTOR` → relatório de vendas por produtor  
- `PRC_ATUALIZAR_ESTOQUE` → atualizar quantidade de estoque  

---

## ⏰ Jobs

- `JOB_BACKUP_DIARIO` → backup diário do banco  
- `JOB_RELATORIO_VENDAS_SEMANAL` → relatório semanal de vendas  
- `JOB_CHECAGEM_ESTOQUE_MENSAL` → alerta de estoque baixo  

---

## 🔗 Integração com Power BI

- Conexão direta ao banco (SQLite, MySQL, PostgreSQL ou SQL Server).  
- Consumo das **views** para relatórios dinâmicos.  
- Dashboards com produtividade, vendas e estoque.  

---

## 🛠️ Tecnologias Utilizadas

- **SQL** (MySQL/MariaDB, PostgreSQL ou SQLite)  
- **Python** (SQLAlchemy, Pandas)  
- **Power BI** (visualização e relatórios)  
- **Jupyter Notebook** (análises exploratórias)  

---

## 🚀 Como Executar

1. Clone o repositório:
   ```bash
   git clone https://github.com/seuusuario/agro-database.git

# Análise de Vendas com SQL - Base Contoso

Repositório criado para praticar consultas SQL aplicadas a cenários comerciais, utilizando o banco de dados **Contoso Retail DW** no SQL Server.

### O que foi feito neste projeto:
* **Cruzamento de dados (`INNER JOIN`):** Junção da tabela fato (`FactSales`) com as dimensões de produto (`DimProduct`) e loja (`DimStore`) pelas chaves `ProductKey` e `StoreKey`.
* **Filtros de negócio (`WHERE`):** Recorte de vendas a partir de 2009, considerando apenas pedidos com mais de 1 item e sem devoluções (`ReturnQuantity = 0`).
* **Agrupamento e métricas (`GROUP BY` e `HAVING`):** Cálculo de faturamento total e volume vendido por marca e classe, filtrando apenas grupos com receita acima de $ 500.000.

### Próximo passo:
Levar essa estrutura de dados para o **Power BI** (modelagem Star Schema) para construir a visualização em dashboard.

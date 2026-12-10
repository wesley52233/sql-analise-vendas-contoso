#  Análise de Vendas e Cruzamento de Dados com SQL (Contoso Retail DW)

## Objetivo de Negócio
Extrair, tratar e cruzar dados transacionais de vendas (`FactSales`) com tabelas dimensionais de produtos (`DimProduct`) e lojas (`DimStore`) para identificar os principais geradores de receita e volume da operação.

##  Conceitos e Técnicas Aplicadas
* **Cruzamento de Tabelas (`INNER JOIN`):** Integração entre tabela Fato e Dimensões através de chaves primárias e estrangeiras (`ProductKey` e `StoreKey`).
* **Saneamento de Dados (`WHERE`):** Aplicação de regras de negócio para recorte temporal e exclusão de registros com devoluções (`ReturnQuantity = 0`).
* **Agregação e Inteligência (`GROUP BY` e `HAVING`):** Consolidação de métricas financeiras (`SUM`) e filtragem de grupos de alta performance (faturamento superior a $ 500 mil).
* **Otimização e Ranqueamento (`TOP` e `ORDER BY`):** Controle de leitura em banco e ordenação decrescente para tomada de decisão.

##  Próximos Passos
* Conectar estas consultas tratadas ao **Power BI** utilizando modelagem **Star Schema** para construção de um dashboard executivo.

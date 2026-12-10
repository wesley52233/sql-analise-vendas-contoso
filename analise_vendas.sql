-- Projeto de estudo: Análise de vendas usando a base Contoso (SQL Server)
-- Autor: Wesley

-- Consulta 1: Cruzando a tabela de vendas com produtos e lojas
-- Pegando as 500 primeiras vendas válidas (sem devolução) a partir de 2009 para visualizar os nomes reais em vez dos IDs.

SELECT TOP 500
    DP.ProductName AS Produto,
    DP.BrandName AS Marca,
    DS.StoreName AS Loja,
    FS.SalesAmount AS ValorVenda
FROM FactSales FS
INNER JOIN DimProduct DP 
    ON FS.ProductKey = DP.ProductKey
INNER JOIN DimStore DS 
    ON FS.StoreKey = DS.StoreKey
WHERE FS.DateKey >= '2009-01-01'
    AND FS.SalesQuantity > 1
    AND FS.ReturnQuantity = 0;


-- Consulta 2: Faturamento e volume por Marca e Classe de Produto
-- Agrupando os resultados para ver quais linhas faturaram mais de 500 mil no período.

SELECT
    DP.BrandName AS Marca,
    DP.ClassName AS ClasseProduto,
    SUM(FS.SalesAmount) AS FaturamentoTotal,
    SUM(FS.SalesQuantity) AS VolumeVendido
FROM FactSales FS
INNER JOIN DimProduct DP
    ON FS.ProductKey = DP.ProductKey
WHERE FS.DateKey >= '2009-01-01'
    AND FS.SalesQuantity > 1
    AND FS.ReturnQuantity = 0
GROUP BY DP.BrandName, DP.ClassName
HAVING SUM(FS.SalesAmount) > 500000
ORDER BY FaturamentoTotal DESC;


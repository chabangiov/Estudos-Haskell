--MÓDULO 3. "Big Three" -> Map, Filter, Fold que substituem
--                         a maioria dos laços for e while(de outras ling).


mapear :: (a -> b) -> [a] -> [b]
mapear _ [] = []
mapear f (x:xs) = f x : mapear f xs

alteraEscala fator xs = mapear (* fator) xs
valoresAbs xs = mapear abs xs
inverteStrings xs = mapear reverse xs
--mas não precisamos montar esse "mapear" toda vez
--em Haskell já existe a função predefinida map
-- map :: (a -> b) -> [a] -> [b]

--o map sempre preserva o tamanho da lista


pares xs = filter even xs
--filtra os elementos que respeitam determinado predicado

--função que filtra Strings da lista com mais de n caracteres
stringsLongas n xs = filter (\a -> length a > n) xs
--ou, podemos usar a aplicação parcial de funções para isso tbm
stingsLongasParcial n = filter (\a -> length a > n)

--podemos combinar listas pela aplicação de funções compostas
--   f ( g(x) )   ==    f . g

--estilo poit-free
dobraEfiltraMaioresQue n     = filter (\a -> a >= n) . map (*2)

--estilo sem ponto
dobraEfiltraMaioresQue n xs  = filter (\a -> a >= n) (map (*2) xs)

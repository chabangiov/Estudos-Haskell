--MÓDULO 1.
--essa é a máquina de somatórios
nomeDaFunção :: (Fractional a, Ord a) => a -> a -> (a -> a) -> (a -> a) -> a
nomeDaFunção a b parcela próximo
    | a > b = 0
    | otherwise = (parcela a) + nomeDaFunção (próximo a) b parcela próximo


--essas são as funções que podemos fazer a partir da máquina de somatórios
--são HOFs porque elas são funções que possuem outra função como saída (a "nomeDaFunção")

somaInts a b = nomeDaFunção a b (id) (succ) --essa função somaInts é apenas uma especialização da função genérica "nomeDaFunção"

cubo x = x ^ 3
somaCubos a b = nomeDaFunção a b (cubo) (succ)
--mesma função, mas agora usando a expressão lambda
somaCubos2 a b = nomeDaFunção a b (\x -> x ^ 3) (succ)



somaPi a b = nomeDaFunção a b (\x -> 1 / (x * (x + 2))) (\x -> x + 4)

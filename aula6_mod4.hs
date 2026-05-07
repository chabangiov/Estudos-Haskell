--MÓDULO 4. redução de listas
--        sum
--pega todos os elementos da lista e retorna a soma deles
-- "esmagar" uma lista em um só resultado
--      product
--retorna o produto deles
--      concat
--faz várias listas virarem uma só

--      foldr f v [x1..xn]
--1 : (2 : (3 : [])) troca todo ":" por "f" e o "[]" por "v"

--      foldl f v [x1..xn]
--foldr (+) 0 [1..3]  →  1 + (2 + (3 + 0))
--foldl (+) 0 [1..3]  →  ((0 + 1) + 2) + 3

--com o fold podemos contruir um map 
meuMap f lista = foldr (\x acc -> f x : acc ) [] lista
--podemos fazer o filter tambem
meuFilter p lista = foldr (\x acc -> if p x then (x : acc) else (acc) ) [] lista

--retomando compreensão de Listas
comprimeLista = [ (x*2) | x <- [1..5], (x>3) ]

import Data.Char (toUpper, isLower, isUpper)
--ex 7   usando foldr e expressões lambda
--a)
dig2int :: [Integer] -> Integer
dig2int [] = 0
dig2int (x:xs) = x + 10 * dig2int xs
--ghci> dig2int [1,2,5]       1 + 10 * ( 2 + 10 * ( 5 + 10 * 0)) = 1 + 10 *(2 + 50) = 1 + 520 = 521
--ghci> 521

--FOLD SERVE PARA SUBSTITUIR ESSE TIPO DE RECURSÃO
--foldr (função_lambda) valor_base lista

idig2intFold :: [Int] -> Int
idig2intFold = foldr (\x acc -> x + 10 * acc) 0

--b)

sufixos :: [a] -> [[a]]
sufixos [] = [[]]
sufixos (x:xs) = (x:xs) : sufixos xs

sufixosFold :: [a] -> [[a]]
sufixosFold = foldr (\x (y:ys) -> (x : y) : (y:ys)) [[]]

--ex 14

--ex 15
maior :: [Int] -> Int
maior = foldl (\acc x -> if x > acc then x else acc ) 0

--ex 12

produtoImpares :: [Int] -> Int
produtoImpares xs = product (filter odd xs)

produtoImparesFold :: [Int] -> Int
produtoImparesFold xs = foldr (\x acc -> if odd x then x * acc else acc) 1 xs

--ex 13

--maiúsculas :: [String] -> String 
--maiúsculas xs = foldr (\l acc -> if isLower l then toUpper l else acc) "" xs
--ou
maiúsculas' :: [String] -> String 
maiúsculas' xs = foldr (\palavra acc -> map toUpper palavra ++ acc) "" xs


--ex 20
-- [ RESULTADO | GERADOR, FILTRO ]   construção de listas por compreensão
distancias :: [(Float,Float)] -> [Float]
distancias [] = []
distancias ((x,y):xys) = (sqrt (x^2 + y^2)) : (distancias xys)

distancias' pontos = [ (sqrt (x^2 + y^2)) | (x,y) <- pontos ]



q26a  xs = map (+3) xs
q26a' xs = [(+3)|x<-xs]

q26b' xs = [ x | x <- xs, (x > 7) ]

q26c' xs ys = [ (x,y) | x <- xs, y <- ys ]

q26d' xs = []

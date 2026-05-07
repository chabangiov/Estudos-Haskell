--ex 01
--a) a função "div1" espera receber dois números e divide o primeiro pelo segundo.
div1 :: (Fractional a) => a -> a -> a
div1 = (/)
--   a "div2" espera receber um número para que o 2 seja dividido por.
div2 :: (Fractional a) => a -> a
div2 = (2 /)
--   a "div3" espera receber um número que será dividido por 2.
div3 :: (Fractional a) => a -> a
div3 = (/ 2)
--   a "eqTupla" espera receber uma função e um valor (x,y) e verifica se f(x) == f(y)
eqTupla :: (Eq b) => (a -> b) -> (a, a) -> Bool
eqTupla f = (\(x, y) -> f x == f y)
--   a "eqTupla'" tambem espera receber uma função e um valor (x,y) e os verifica
eqTupla' :: (Eq b) => (a -> b) -> (a, a) -> Bool
eqTupla' f (x, y) = f x == f y
--   div2 e div3 trocam o numero 2 entre numerador e denominador na divisão, exemplo:
--   div2 4 == (2 / 4) e div3 4 == (4 / 2)


-- Se usar (/), use Fractional. Se for usar (==), use Eq

--ex 4     until   ---> faz determinada função ATÉ alguma coisa
--     until p f x = if p x then x else until p f (f x)

--a) O tipo da função until é:
--until :: (a -> Bool) -> (a -> a) -> a -> a
--b) O resultado de until (<10) square 2 é : (2)
--c) Função que remove os caracteres em branco:
removeBrancos :: String -> String
removeBrancos s = until (\str -> null str || head str /= ' ') tail s

--ex 5 
-- As funções f1, f2 e f3 são definidas por f :: [Int] -> Int -> [Int]
-- A função f4 é definida por f :: a -> [a] -> [a]

--ex 6
--tipos:
duasVezes :: (a -> a) -> a -> a
duasVezes f x = f (f x)

dobro :: Num a => a -> a
dobro x = 2 * x

quadrado :: Num a => a -> a
quadrado x = x * x

--comportamentos de:
quádruplo = duasVezes dobro  -- ((2 *) 2 * x) = 4x
quarta = duasVezes quadrado  -- ((x^2)^2) = x^4

-- quádruplo é uma função mesmo sem argumentos explícitos pois usa outras funções como
-- argumentos, e essas por sua vez já possuem argumentos explícitos.






--ex 26                               reescrevendo map, filter e concat
-- [ RESULTADO | GERADOR, FILTRO ]
--a)
q26a  xs = map (+3) xs
q26a' xs = [ (x+3) | x <- xs ]  
--b)
q26b xs  = filter (>7) xs
q26b' xs = [ x | x <- xs, (x>7) ]
--c)
q26c xs ys  = concat (map (\x -> map (\y -> (x,y)) ys) xs)
q26c' xs ys = [ (x,y) | x <- xs, y <- ys ]
--d)
q26d xys  = filter (>3) (map (\(x,y) -> x+y) xys)
q26d' xys = [ (x+y) | (x,y) <- xys, ((x+y) > 3) ]

--ex 20            geometria com listas
distâncias :: [(Float,Float)] -> [Float]
distâncias [] = []
distâncias ((x,y):xys) = (sqrt (x^2 + y^2)) : (distâncias xys)

distancias' pontos = [ (sqrt (x^2 + y^2)) | (x,y) <- pontos ]

--ex 7


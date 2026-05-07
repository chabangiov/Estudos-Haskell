--TIPO SOMA ("ENUM" ou "OU")
data Cor = Azul | Amarelo | Vermelho | Verde
--TIPO PRODUTO ("E")
data Ponto = Ponto Double Double
--SOMA DE PRODUTOS ("OU" com "E")
data Figura = Retângulo Double Double  --lembrar a ordem dos dados
            | Círculo Double
--REGISTROS (RECORDS)
data Pessoa = Pessoa
  {idade :: Int,
  nome :: String
  }
  deriving (Show, Eq)

--ex 8 registro estudante
data Estudante = Estudante
    {matrícula :: Int,
    aluno :: String,
    notas :: [Double]
    }
    deriving (Show, Eq)

médiaAprovação :: Estudante -> Maybe Double
médiaAprovação (Estudante {notas = []}) = Nothing --se o escopo das notas estiver vazio...
médiaAprovação (Estudante {notas = ns}) = Just ( (sum ns) / ( fromIntegral (length ns) ) )

--ex 10
data Livro = Livro
           {título :: String,
           autor :: String,
           emprestado :: Bool
           }
emprestarLivro :: Livro -> Maybe Livro
emprestarLivro livro
    | emprestarLivro livro == True = Nothing
    | otherwise                    = Just (livro {emprestado = True})

--ex 7

data DadosPessoa = DadosPessoa
                 { nome :: String
                 , idade :: Int
                 }
validarIdade :: DadosPessoa -> Either String DadosPessoa
validarIdade pessoa
    | idade pessoa < 0 || idade pessoa > 120 = Left "Idade inválida"
    | otherwise                              = Right pessoa

--ex 9
data Usuário = Usuário
             { login :: String
             , senha :: String
             }
autenticar :: String -> String -> [Usuário] -> Either String Usuário
autenticar _ _ [] = Left "Inválido"
autenticar user password (u:us)
    | user == login u && password == senha u = Right u
    | otherwise                              = autenticar user password us





--type Ponto = (Double, Double)
--distânciaOrigem :: Ponto -> Double
--distânciaOrigem (x,y) = sqrt (x^2 + y^2)

--type String = [Char]     -- tipo sinônimo que já usávamos a muito tempo

--type Nome = String
--type Comidafav  = String
--infopessoa :: Nome -> Comidafav -> String
--infopessoa nome comidafav = nome ++ " gosta de " ++ comidafav ++ " tlgd"



--              PARTE 2
--ex 1
type Cidade = String

data ClasseTrem  = Primeira | Segunda deriving (Show, Eq)
data ClasseAviao = Executivo | Economico deriving (Show, Eq)

data Bilhete = Trem Cidade Cidade ClasseTrem
             | Onibus Cidade Cidade
             | Aviao Cidade Cidade ClasseAviao
             deriving (Show, Eq)

type Viagem = [Bilhete]
--funções auxiliares
origem :: Bilhete -> Cidade
origem (Trem o _ _) = o
origem (Onibus o _) = o
origem (Aviao o _ _) = o
destino :: Bilhete -> Cidade
destino (Trem _ d _) = d
destino (Onibus _ d) = d
destino (Aviao _ d _) = d

viagemValida :: Viagem -> Bool
viagemValida [] = True       -- Uma viagem vazia é válida
viagemValida [_] = True      -- Uma viagem com só um bilhete também é válida
viagemValida (b1 : b2 : resto) 
    -- Se o destino do 1º for igual à origem do 2º, testamos o resto da viagem
    | destino b1 == origem b2 = viagemValida (b2 : resto)
    -- Se não for igual, a viagem é inválida
    | otherwise               = False




--ex 3
data ArvBin a = Vazia | Nó (ArvBin a) a (ArvBin a) deriving (Show)

mapA :: (a -> b) -> ArvBin a -> ArvBin b
mapA _ Vazia = Vazia
mapA f (Nó esq valor dir) = Nó (mapA f esq) (f valor) (mapA f dir)

















--              PARTE 1
--ex 4  map usando foldr       ( map :: (a->b) -> [a] -> [b] )

mapPorFoldr :: (a -> b) -> [a] -> [b]
mapPorFoldr f xs = foldr (\x acc -> f x : acc) [] xs

--ex 5
--a)
pertence :: (Eq a) => a -> [a] -> Bool
pertence elemento lista = foldr (\x acc -> x == elemento || acc ) False lista

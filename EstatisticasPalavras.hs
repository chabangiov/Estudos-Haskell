module Main where
import System.IO


contarPalavras :: String -> (Int, Int, Int)
contarPalavras conteudo = (contLinhas, contPalavras, contChars)
    where
        contLinhas   = length (lines conteudo)
        contPalavras = length (words conteudo)
        contChars    = length conteudo


main = do
    conteudo <- readFile "arq.txt"
    let (l, p, c) = contarPalavras conteudo

    writeFile "stats_palavras.txt" $ unlines
        [ "=== ESTATÍSTICAS DO DOCUMENTO ==="
        , "Linhas: " ++ show l
        , "Palavras: " ++ show p
        , "Caracteres: " ++ show c
        ]
    putStrLn "Estatísticas escritas em stats_palavras.txt"

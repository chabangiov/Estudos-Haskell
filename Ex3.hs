module Main where


main :: IO ()
main = do
    putStrLn "Informe o nome do arquivo texto: "
    nome <- readFile


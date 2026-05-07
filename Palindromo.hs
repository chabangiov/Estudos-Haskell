module Main where

palindromo xs = xs == reverse xs

main :: IO ()
main = do
    PutStrLn "Digite uma frase: "
    frase <- getLine
    if palindromo frase
    then putStrLn "Essa frase é um palíndromo."
    else putStrLn "Essa frase NÃO é um palíndromo."

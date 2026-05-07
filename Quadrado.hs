module Main where

calcula_quadrado x = x * x

main :: IO ()
main = do
    putStrLn "Digite um valor para x: "
    n <- readLn
    putStrLn "O valor desse x ao quadrado é: "
    print (calcula_quadrado n)

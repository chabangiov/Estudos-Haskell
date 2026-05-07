module Main where

main :: IO ()
main = do
    putStrLn "Digite um número: "
    n <- readLn
    putStrLn "O dobro desse número é: "
    print (2 * n)

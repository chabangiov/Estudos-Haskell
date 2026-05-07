module Main where

main = do
    putStrLn "Digite algo:"
    entrada <- getLine
    putStrLn ("Você digitou: " ++ entrada)

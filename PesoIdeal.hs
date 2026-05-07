module Main where

import System.IO (stdout, hSetBuffering, BufferMode(NoBuffering))

pesoIdealH h = 72.7 * h - 58
pesoIdealM h = 62.1 * h - 44.7

main :: IO ()
main = do

    hSetBuffering stdout NoBuffering

    putStrLn "Informe o sexo: (H/M) "
    sexo <- getLine

    putStr "Informe a altura: "
    h <- readLn :: IO Double

    case sexo of
        "H" -> putStrLn $ "O peso ideal é: " ++ show (pesoIdealH h)
        "M" -> putStrLn $ "O peso ideal é: " ++ show (pesoIdealM h)
        _   -> putStrLn "Esse não é um sexo válido. Tente 'H' ou 'M'."

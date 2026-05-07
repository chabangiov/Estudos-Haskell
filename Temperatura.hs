module Main where

import System.IO (stdout, hSetBuffering, BufferMode(NoBuffering))

celsius :: Double -> Double
celsius f = 5 * (f - 32) / 9


main :: IO ()

main = do
    hSetBuffering stdout NoBuffering
    putStr "Digite uma temperatura em Fahrenheit: "
    f <- readLn :: IO Double
    let c = celsius f
    putStrLn $ "Temperatura em Celsius: " ++ show c

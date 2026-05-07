module Main where
import System.IO (stdout, hSetBuffering, BufferMode(NoBuffering))

maiorAB :: Int -> Int -> Int
maiorAB a b = div (a + b + abs(a - b)) 2

main :: IO ()
main = do

    input <- getLine

    let valores = map read (words input) :: [Int]
    let a = valores !! 0
    let b = valores !! 1
    let c = valores !! 2

    let r1     = maiorAB a b
    let rFinal = maiorAB r1 c

    putStrLn (show rFinal ++ " eh o maior")

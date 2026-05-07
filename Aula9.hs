module Main where
import System.IO
import System.Directory (doesFileExist) -- Importa a função de verificação

-- Assinatura de tipo
--readFile :: FilePath -> IO String

-- Exemplo básico
main = do
    hSetBuffering stdout NoBuffering

    putStr "Digite o nome do arquivo para leitura: "
    nomeArquivo <- getLine

    existe <- doesFileExist nomeArquivo

    if existe
    then do
        conteudo <- readFile nomeArquivo
        putStrLn "--- Conteúdo do Arquivo ---"
        putStrLn conteudo
    else do
        putStrLn "Erro: O arquivo informado não existe."

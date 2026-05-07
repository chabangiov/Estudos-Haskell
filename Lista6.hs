module Main where
import System.IO (stdout, hSetBuffering, BufferMode(NoBuffering))
import System.IO



main :: IO ()
main = do
    hSetBuffering stdout NoBuffering
    lacoPrincipal

lacoPrincipal :: IO ()
lacoPrincipal = do
    putStrLn "\n--- MENU DE EXERCÍCIOS ---"
    putStrLn "1. Exercício 1 (Gravar/Ler caracteres)"
    putStrLn "6. Exercício 6 ()"
    putStrLn "0. Sair"
    putStr "Escolha uma opção: "
    opcao <- readLn :: IO Int

    case opcao of
        1 -> exercicio1 >> lacoPrincipal
        6 -> exercicio6 >> lacoPrincipal
        0 -> putStrLn "Fim."
        _ -> putStrLn "Opção inválida!" >> lacoPrincipal


-- --------------------------------------------------------------
exercicio1 :: IO ()
exercicio1 = do
    hSetBuffering stdout NoBuffering
    putStr "Digite o nome do arquivo a ser aberto: "
    nomeArq <- getLine

    --Abre o arquivo para escrita (AppendMode adiciona ao final)
    handle <- openFile nomeArq AppendMode

    putStrLn "Digite os caracteres a escrever no arquivo (ou '0' para sair): "
    gravadorRecursivo handle

    hClose handle
    putStrLn "Gravação concluída."

    getLine -- Adicione isso para "comer" o Enter que sobrou no buffer

    -- Após fechar o handle de escrita...
    conteudo <- readFile nomeArq -- Forma simples de ler tudo
    putStrLn "\nConteúdo lido do arquivo:"
    putStrLn conteudo

    --Abrindo e lendo o arquivo caractere por caractere
    handle <- openFile nomeArq ReadMode
    conteudoLido <- hGetContents handle
    putStrLn conteudoLido
    hClose handle

gravadorRecursivo :: Handle -> IO ()
gravadorRecursivo h = do
    c <- getChar
    if c == '0'
        then return ()
        else do
            hPutChar h c
            gravadorRecursivo h

------------------------------------------------------------------

exercicio6 :: IO ()
exercicio6 = do
    handle <- openFile "cidades.txt" ReadMode
    conteudo <- hGetContents handle

    let linhas = lines conteudo
    let dados = map extrairDados linhas

    let (cidadeRica, popRica) = encontrarMaior dados

    writeFile "mais_populosa.txt" (cidadeRica ++ " " ++ show popRica)

    hClose handle
    putStrLn "Arquivo de saída gerado com sucesso!"

extrairDados :: String -> (String, Int)
estrairDados linha =
    let pedacos = words linha
        nome = head pedacos
        pop  = ruad (last pedacos) :: Int
    in (nome, pop)

encontrarMaior :: [(String, Int)] -> (String, Int)
encontrarMaior [] = error "Lista vazia"
encontrarMaior [cidade] = cidade -- Se só tem uma, ela é a maior
encontrarMaior (atual:resto) =
    let (nomeMaior, popMaior) = encontrarMaior resto
    in if snd atual > popMaior
       then atual
       else (nomeMaior, popMaior)
----------------------------------------------------------------------


module Main where

import Control.Monad (forM_)
import qualified Data.Set as Set
import System.Environment (getArgs)

import Chat (iniciarChat)
import Modelo (Modelo (..))
import Persistencia (guardarModelo, carregarModelo)
import Tokenizador (tokenizar, dividir)
import Treino (treinar, perplexidade)

-- Ponto de entrada do programa.
main :: IO ()
main = do
    argumentos <- getArgs

    case argumentos of
        ["treinar", caminhoCorpus] ->
            modoTreinar caminhoCorpus "modelos/modelo.txt"

        ["treinar", caminhoCorpus, caminhoModelo] ->
            modoTreinar caminhoCorpus caminhoModelo

        ["chat"] ->
            modoChat "modelos/modelo.txt"

        ["chat", caminhoModelo] ->
            modoChat caminhoModelo

        _ -> mostrarAjuda

-- Treina os modelos de bigramas e trigramas.
modoTreinar :: FilePath -> FilePath -> IO ()
modoTreinar caminhoCorpus caminhoModelo = do
    putStrLn "A ler o corpus..."

    conteudo <- readFile caminhoCorpus

    let tokens = tokenizar conteudo
        (tokensTreino, tokensTeste) = dividir 0.9 tokens

    if null tokensTreino then
        putStrLn "Erro: o corpus nao contem tokens suficientes."
    else do
        putStrLn "A treinar os modelos..."

        let modelo2 = treinar 2 tokensTreino
            modelo3 = treinar 3 tokensTreino
            pp2 = perplexidade modelo2 tokensTeste
            pp3 = perplexidade modelo3 tokensTeste
            resultados :: [(Int, Double)]
            resultados = [(2, pp2), (3, pp3)]

        putStrLn ("Tokens: " ++ show (length tokens))
        putStrLn ("Vocabulario: " ++ show (Set.size (vocab modelo3)))
        putStrLn "\nTabela de perplexidades:"

        forM_ resultados $ \(n, pp) ->
            putStrLn ("n = " ++ show n ++ " -> perplexidade " ++ show pp)

        let melhorModelo = if pp2 <= pp3 then modelo2 else modelo3

        resultado <- guardarModelo caminhoModelo melhorModelo

        case resultado of
            Left erro ->
                putStrLn erro

            Right () ->
                putStrLn ("\nMelhor modelo (n = "
                    ++ show (ordem melhorModelo)
                    ++ ") guardado em "
                    ++ caminhoModelo)

-- Carrega o modelo e inicia o chatbot.
modoChat :: FilePath -> IO ()
modoChat caminhoModelo = do
    resultado <- carregarModelo caminhoModelo

    case resultado of
        Left erro ->
            putStrLn erro

        Right modelo ->
            iniciarChat modelo

-- Apresenta as instrucoes de utilizacao.
mostrarAjuda :: IO ()
mostrarAjuda = do
    putStrLn "Mini-Chat-H"
    putStrLn "\nModos de utilizacao:"
    putStrLn "  treinar <corpus> [modelo]"
    putStrLn "  chat [modelo]"

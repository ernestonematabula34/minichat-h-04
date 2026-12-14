
module Chat
    ( Comando (..)
    , Estatisticas (..)
    , lerComando
    , iniciarChat
    ) where

import Text.Read (readMaybe)
import qualified Data.Map.Strict as Map
import qualified Data.Set as Set

import Modelo (Modelo (..))
import Geracao (Semente (..), proximo, aleatorios, gerar)
import Tokenizador (tokenizar)

-- Comandos que o utilizador pode executar no chat.
data Comando
    = Temperatura Double
    | Info
    | Sair
    | Texto String
    deriving (Show, Eq)

-- Estatisticas do modelo carregado.
data Estatisticas = Estatisticas
    { nOrdem     :: Int
    , nVocab     :: Int
    , nContextos :: Int
    }

-- Apresentacao personalizada das estatisticas.
instance Show Estatisticas where
    show estatisticas =
        nomeModelo ++
        " | vocabulario: " ++ show (nVocab estatisticas) ++
        " palavras | contextos: " ++ show (nContextos estatisticas)
      where
        nomeModelo
            | nOrdem estatisticas == 2 = "Modelo de bigramas"
            | nOrdem estatisticas == 3 = "Modelo de trigramas"
            | otherwise = "Modelo de ordem " ++ show (nOrdem estatisticas)

-- Interpreta os comandos escritos pelo utilizador.
lerComando :: String -> Maybe Comando
lerComando linha =
    case words linha of
        ["/temperatura", valor] ->
            case readMaybe valor :: Maybe Double of
                Just temperatura
                    | temperatura > 0
                    , not (isNaN temperatura || isInfinite temperatura) ->
                        Just (Temperatura temperatura)
                _ -> Nothing

        ["/info"] ->
            Just Info

        ["/sair"] ->
            Just Sair

        ("/temperatura" : _) ->
            Nothing

        _ ->
            Just (Texto linha)

-- Calcula as estatisticas do modelo.
estatisticasModelo :: Modelo -> Estatisticas
estatisticasModelo modelo =
    Estatisticas
        (ordem modelo)
        (Set.size (vocab modelo))
        (Map.size (contagens modelo))

-- Inicia a conversa com temperatura 1.0 e semente inicial 42.
iniciarChat :: Modelo -> IO ()
iniciarChat modelo = do
    putStrLn "Mini-Chat-H. Escreva /sair para terminar."
    cicloChat modelo 1.0 (Semente 42)

-- Ciclo interactivo do chatbot.
cicloChat :: Modelo -> Double -> Semente -> IO ()
cicloChat modelo temperatura semente = do
    putStrLn "Utilizador>"
    entrada <- getLine

    case lerComando entrada of
        Nothing -> do
            putStrLn "Comando invalido."
            cicloChat modelo temperatura semente

        Just Sair ->
            putStrLn "Ate a proxima!"

        Just Info -> do
            putStrLn ("Modelo> " ++ show (estatisticasModelo modelo))
            cicloChat modelo temperatura semente

        
        Just (Temperatura novaTemperatura) -> do
            putStrLn ("Temperatura alterada para " ++ show novaTemperatura)
            cicloChat modelo novaTemperatura semente

        Just (Texto mensagem) -> do
            let frase = tokenizar mensagem
                tamanhoContexto = ordem modelo - 1
                contexto = drop (max 0 (length frase - tamanhoContexto)) frase

            if not (Map.member contexto (contagens modelo))
                then do
                    putStrLn "Modelo> Nao encontrei uma continuacao para essa mensagem."
                    cicloChat modelo temperatura (proximo semente)
                else do
                    let numeros = aleatorios semente
                        novas = gerar modelo temperatura 30 frase numeros
                        resposta = unwords (frase ++ novas)

                    putStrLn ("Modelo> " ++ resposta)
                    cicloChat modelo temperatura (proximo semente)

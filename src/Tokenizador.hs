
-- | Módulo responsável pela tokenização e preparação dos dados (Fase 1).
module Tokenizador
    ( Token
    , (|>)
    , tokenizar
    , vocabulario
    , dividir
    , ngramas
    ) where

import Data.Char (isAlphaNum, toLower)
import Data.List (tails)
import Data.Set (Set)
import qualified Data.Set as Set

-- | Representa uma palavra ou sinal de pontuação.
type Token = String

-- Associa à esquerda e com precedência baixa (1), para que
-- xs |> map f |> filter g se leia da esquerda para a direita.
infixl 1 |>

-- | Aplica a função da direita ao valor da esquerda: x |> f equivale a f x.
(|>) :: a -> (a -> b) -> b
x |> f = f x

-- | Converte o texto em minúsculas, separa a pontuação (. , ? !)
-- em tokens próprios e descarta os restantes símbolos.
-- O hífen fica dentro da palavra, por isso "guarda-chuva"
-- é um único token.
tokenizar :: String -> [Token]
tokenizar texto =
    texto
        |> map toLower
        |> concatMap (\c ->
            if c `elem` ".,?!"
                then [' ', c, ' ']
                else if isAlphaNum c || c == '-'
                    then [c]
                    else " ")
        |> words
        |> filter (/= "")
        |> filter (\t -> t `elem` [".", ",", "?", "!"] || any isAlphaNum t)

-- | Obtém o conjunto de tokens distintos.
vocabulario :: [Token] -> Set Token
vocabulario = Set.fromList

-- | Divide os dados em treino e teste. A fracção é a de TREINO
-- (por exemplo, 0.9) e a divisão é feita por posição,
-- sem confundir os dados  os dados.
dividir :: Double -> [a] -> ([a], [a])
dividir fraccao dados =
    splitAt (floor (fraccao * fromIntegral (length dados))) dados

-- | Produz pares (contexto, palavra seguinte) para n-gramas de ordem n.
-- Cada janela é cortada a n elementos antes de se medir o comprimento,
-- para evitar percorrer a cauda inteira da lista em cada posição.
ngramas :: Int -> [Token] -> [([Token], Token)]
ngramas n tokens
    | n < 1 = []
    | otherwise =
        [ (init janela, last janela)
        | janela <- map (take n) (tails tokens)
        , length janela == n
        ]

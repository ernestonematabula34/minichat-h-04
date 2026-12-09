-- | Módulo de geração de texto (Fase 3).
module Geracao
    ( Semente (..)
    , proximo
    , aleatorios
    , amostrar
    , gerar
    ) where

import Data.Map.Strict (Map)
import qualified Data.Map.Strict as Map

import Modelo (Modelo (..))
import Tokenizador (Token)
import Treino (distribuicao)

-- | Semente do gerador pseudoaleatório. O estado é passado de forma
-- explícita (sem mutação), por isso o gerador é puro.
newtype Semente = Semente Int
    deriving (Show, Eq)

-- | Próxima semente, pelo gerador congruencial linear do enunciado.
proximo :: Semente -> Semente
proximo (Semente s) = Semente ((1103515245 * s + 12345) `mod` 2147483648)

-- | Lista infinita de números em [0, 1[ produzida a partir da semente.
-- O primeiro elemento do iterate é a própria semente, por isso é descartado.
-- Graças à avaliação preguiçosa, take 5 (aleatorios (Semente 42)) termina.
aleatorios :: Semente -> [Double]
aleatorios semente =
    map (\(Semente s) -> fromIntegral s / 2147483648)
        (drop 1 (iterate proximo semente))

-- | Escolhe uma palavra pelo método da probabilidade acumulada.
-- Recebe a temperatura, a distribuição e um número u em [0, 1[.
-- Se não for possível amostrar (distribuição vazia, temperatura inválida,
-- etc.), devolve a palavra mais provável, ou "." se não houver palavras,
-- o que faz a geração parar.
amostrar :: Double -> Map Token Double -> Double -> Token
amostrar temperatura distribuicaoPalavras u =
    case amostrarSeguro u temperatura distribuicaoPalavras of
        Just palavra -> palavra
        Nothing      -> maisProvavel distribuicaoPalavras

-- | Versão com validações, que devolve Nothing quando os dados são inválidos.
amostrarSeguro :: Double -> Double -> Map Token Double -> Maybe Token
amostrarSeguro numero temperatura distribuicaoPalavras
    | not (finito numero) = Nothing
    | numero < 0 || numero >= 1 = Nothing
    | not (finito temperatura) || temperatura <= 0 = Nothing
    | Map.null distribuicaoPalavras = Nothing
    | not (all probabilidadeValida probabilidades) = Nothing
    | maximo <= 0 = Nothing
    | otherwise = selecionar (numero * total) pesosPositivos
  where
    probabilidades = Map.toAscList distribuicaoPalavras

    -- Cada probabilidade tem de pertencer ao intervalo [0, 1].
    probabilidadeValida (_, p) = finito p && p >= 0 && p <= 1

    maximo = maximum (map snd probabilidades)

    -- Aplica a temperatura. Divide-se pela probabilidade máxima antes de
    -- elevar, para evitar que temperaturas baixas dêem 0 a todas as palavras.
    pesos =
        [ (palavra, (p / maximo) ** (1 / temperatura))
        | (palavra, p) <- probabilidades
        ]

    total = sum (map snd pesos)

    -- Remove as palavras com peso zero.
    pesosPositivos = filter ((> 0) . snd) pesos

    -- Percorre os pesos até encontrar a fatia onde cai o alvo. O último
    -- caso protege contra erros de arredondamento.
    selecionar _ [] = Nothing
    selecionar _ [(palavra, _)] = Just palavra
    selecionar alvo ((palavra, peso) : restantes)
        | alvo < peso = Just palavra
        | otherwise = selecionar (alvo - peso) restantes

-- | Palavra com maior probabilidade, ou "." se a distribuição estiver vazia.
maisProvavel :: Map Token Double -> Token
maisProvavel distribuicaoPalavras =
    case Map.toAscList distribuicaoPalavras of
        []           -> "."
        (primeiro : restantes) -> fst (foldr melhor primeiro restantes)
  where
    melhor candidato actual
        | snd candidato > snd actual = candidato
        | otherwise = actual

-- | Verifica se um número não é infinito nem NaN.
finito :: Double -> Bool
finito x = not (isNaN x || isInfinite x)

-- | Gera até k palavras a partir de uma frase inicial, consumindo a lista de
-- números aleatórios recebida. Pára quando atinge k palavras, quando produz
-- um ponto final (que é incluído) ou quando os aleatórios acabam.
-- Devolve apenas as palavras novas, sem a frase inicial.
gerar :: Modelo -> Double -> Int -> [Token] -> [Double] -> [Token]
gerar modelo temperatura k frase (u : us)
    | k <= 0 = []
    | ordem modelo <= 0 = []
    | palavra == "." = [palavra]
    | otherwise =
        palavra : gerar modelo temperatura (k - 1) (frase ++ [palavra]) us
  where
    -- Contexto: as últimas (ordem - 1) palavras da frase.
    tamanhoContexto = ordem modelo - 1
    contexto = drop (max 0 (length frase - tamanhoContexto)) frase
    palavra = amostrar temperatura (distribuicao modelo contexto) u
gerar _ _ _ _ [] = []

-- |
-- Módulo   : Geracao
-- Fase 3   : Geração pseudoaleatória de texto.
-- Autor    : Honório Zola

module Geracao
  ( Semente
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

-- | Tipo que representa a semente do gerador pseudoaleatório.
type Semente = Integer

-- | Calcula a próxima semente através de um gerador LCG.
proximo :: Semente -> Semente
proximo semente = (a * semente + c) `mod` m
  where
    a = 6364136223846793005
    c = 1442695040888963407
    m = 2 ^ (64 :: Int)

-- | Produz uma sequência infinita de números pseudoaleatórios
-- no intervalo [0, 1).
aleatorios :: Semente -> [Double]
aleatorios semente = valor : aleatorios novaSemente
  where
    novaSemente = proximo semente
    valor =
      fromIntegral (novaSemente `div` 2048)
        / fromIntegral (2 ^ (53 :: Int))

-- | Selecciona uma palavra de acordo com a distribuição
-- de probabilidades e a temperatura.
amostrar :: Double -> Double -> Map Token Double -> Maybe Token
amostrar numero temperatura distribuicaoPalavras
  | not (finito numero) = Nothing
  | numero < 0 || numero >= 1 = Nothing
  | not (finito temperatura) || temperatura <= 0 = Nothing
  | Map.null distribuicaoPalavras = Nothing
  | not (all probabilidadeValida probabilidades) = Nothing
  | not (finito total) || total <= 0 = Nothing
  | not (all (finito . snd) pesos) = Nothing
  | otherwise = selecionar (numero * total) pesosPositivos
  where
    probabilidades = Map.toAscList distribuicaoPalavras

    -- Verifica se cada probabilidade pertence ao intervalo [0, 1].
    probabilidadeValida (_, p) =
      finito p && p >= 0 && p <= 1

    -- Ajusta os pesos através da temperatura.
    pesos =
      [ (palavra, p ** (1 / temperatura))
      | (palavra, p) <- probabilidades
      ]

    total = sum (map snd pesos)

    -- Remove palavras com peso zero.
    pesosPositivos = filter ((> 0) . snd) pesos

    -- Percorre os pesos acumulados até encontrar a palavra.
    selecionar _ [] = Nothing
    selecionar _ [(palavra, _)] = Just palavra
    selecionar alvo ((palavra, peso) : restantes)
      | alvo < peso = Just palavra
      | otherwise = selecionar (alvo - peso) restantes

-- | Verifica se um número não é infinito nem NaN.
finito :: Double -> Bool
finito x = not (isNaN x || isInfinite x)

-- | Gera uma sequência de palavras utilizando um modelo
-- de n-gramas, uma semente e uma temperatura.
--
-- Recebe:
--   * quantidade máxima de palavras a gerar;
--   * temperatura;
--   * semente inicial;
--   * modelo treinado;
--   * contexto inicial.
--
-- Devolve apenas as palavras geradas, sem incluir
-- o contexto inicial.
gerar :: Int -> Double -> Semente -> Modelo -> [Token] -> [Token]
gerar quantidade temperatura semente modelo contextoInicial
  | quantidade <= 0 = []
  | ordem modelo <= 0 = []
  | otherwise =
      gerarAux quantidade contextoInicial (aleatorios semente)
  where
    -- Mantém apenas as últimas ordem - 1 palavras.
    contextoAtual :: [Token] -> [Token]
    contextoAtual historico =
      drop (max 0 (length historico - tamanhoContexto)) historico

    tamanhoContexto :: Int
    tamanhoContexto = ordem modelo - 1

    -- Gera uma palavra de cada vez.
    gerarAux :: Int -> [Token] -> [Double] -> [Token]
    gerarAux restantes historico (numero : numeros)
      | restantes <= 0 = []
      | otherwise =
          case amostrar numero temperatura
                 (distribuicao modelo (contextoAtual historico)) of
            Nothing -> []
            Just palavra ->
              palavra : gerarAux
                (restantes - 1)
                (historico ++ [palavra])
                numeros

    gerarAux _ _ [] = []

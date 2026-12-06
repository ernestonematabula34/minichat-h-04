
-- |
-- Módulo   : Geracao
-- Fase 3   : Geração pseudoaleatória de texto.
-- Autor    : Honório Zola
--
-- Este módulo implementa a geração de números pseudoaleatórios,
-- a amostragem de palavras e a geração de texto com modelos
-- de n-gramas.

module Geracao
  ( Semente
  , proximo
  ) where

-- | Tipo que representa a semente do gerador pseudoaleatório.
type Semente = Integer

-- | Calcula a próxima semente através de um gerador
-- congruencial linear (LCG).
proximo :: Semente -> Semente
proximo semente = (a * semente + c) `mod` m
  where
    a = 6364136223846793005
    c = 1442695040888963407
    m = 2 ^ (64 :: Int)
-- | Produz uma sequência infinita de números pseudoaleatórios
-- no intervalo [0, 1), a partir de uma semente.
aleatorios :: Semente -> [Double]
aleatorios semente = valor : aleatorios novaSemente
  where
    novaSemente = proximo semente
    valor = fromIntegral novaSemente / fromIntegral (2 ^ (64 :: Int))
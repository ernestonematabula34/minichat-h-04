-- |
-- Módulo   : Treino
-- Fase 2   : Treino do modelo, probabilidades e avaliação (perplexidade).
-- Autor    : Ernesto (elemento A)
--
-- Depende do módulo "Tokenizador" (Fase 1, Honório) para:
--   * 'Token'       - type Token = String
--   * 'vocabulario' - [Token] -> Set Token
--   * 'ngramas'     - Int -> [Token] -> [([Token], Token)]
module Treino
  ( treinar
  , probabilidade
  , distribuicao
  , perplexidade
  ) where

import Data.List (foldl')
import Data.Map.Strict (Map)
import qualified Data.Map.Strict as Map
import qualified Data.Set as Set

import Modelo (Modelo (..))
import Tokenizador (Token, ngramas, vocabulario)

-- ---------------------------------------------------------------------
-- Funções auxiliares (não exportadas)
-- ---------------------------------------------------------------------

-- | Palavras que seguem um contexto, com as respectivas contagens.
-- Se o contexto nunca foi visto no treino devolve um Map vazio.
seguintes :: Modelo -> [Token] -> Map Token Int
seguintes m ctx = Map.findWithDefault Map.empty ctx (contagens m)

-- | Tamanho do vocabulário (V na fórmula de Laplace), como Double.
tamanhoVocab :: Modelo -> Double
tamanhoVocab = fromIntegral . Set.size . vocab

-- ---------------------------------------------------------------------
-- a) Treino
-- ---------------------------------------------------------------------

-- | @treinar n tokens@ constrói um modelo de ordem @n@ a partir dos tokens
-- de treino. Percorre todos os n-gramas com 'foldl'' e acumula as
-- contagens com 'Map.insertWith'.
treinar :: Int -> [Token] -> Modelo
treinar n tokens = Modelo
  { ordem     = n
  , vocab     = vocabulario tokens
  , contagens = foldl' acumula Map.empty (ngramas n tokens)
  }
  where
    -- Junta um par (contexto, palavra) às contagens já acumuladas.
    -- Contexto novo : cria-o com { palavra -> 1 }.
    -- Contexto já visto: 'insertWith' chama (f novo antigo), e 'unionWith (+)'
    --                    soma as contagens das palavras em comum.
    acumula :: Map [Token] (Map Token Int) -> ([Token], Token)
            -> Map [Token] (Map Token Int)
    acumula acc (ctx, w) =
      Map.insertWith (Map.unionWith (+)) ctx (Map.singleton w 1) acc

-- ---------------------------------------------------------------------
-- b) Probabilidade com suavização de Laplace
-- ---------------------------------------------------------------------

-- | @probabilidade m ctx w@ = P(w | ctx), com suavização de Laplace:
--
-- > P(w | c) = (contagem(c, w) + 1) / (contagem(c) + V)
--
-- O "+1" e o "+V" garantem que nenhuma palavra tem probabilidade zero,
-- mesmo que a combinação nunca tenha aparecido no treino.
probabilidade :: Modelo -> [Token] -> Token -> Double
probabilidade m ctx w = (cw + 1) / (total + v)
  where
    palavras = seguintes m ctx
    cw       = fromIntegral (Map.findWithDefault 0 w palavras)  -- contagem(c, w)
    total    = fromIntegral (sum (Map.elems palavras))          -- contagem(c)
    v        = tamanhoVocab m                                   -- V

-- ---------------------------------------------------------------------
-- c) Distribuição de probabilidades
-- ---------------------------------------------------------------------

-- | Probabilidade de CADA palavra do vocabulário aparecer depois de @ctx@.
-- As probabilidades somam 1.
--
-- Acordo com o Honório (Fase 3): se o contexto nunca foi visto, todas as
-- contagens são 0 e o resultado é a distribuição uniforme de Laplace
-- (1/V para cada palavra). Nunca devolve um Map vazio (a menos que o
-- vocabulário seja vazio).
distribuicao :: Modelo -> [Token] -> Map Token Double
distribuicao m ctx = fmap (/ denominador) brutas   -- normalização com fmap
  where
    palavras    = seguintes m ctx
    -- contagem + 1 para cada palavra do vocabulário (numerador de Laplace)
    brutas      = Map.fromSet (\w -> 1 + fromIntegral (Map.findWithDefault 0 w palavras))
                              (vocab m)
    -- soma dos numeradores = contagem(c) + V
    denominador = sum (Map.elems brutas)

-- ---------------------------------------------------------------------
-- d) Perplexidade
-- ---------------------------------------------------------------------

-- | Perplexidade do modelo sobre um texto de teste (já tokenizado):
--
-- > PP = exp ( -(1/N) * soma (log P(w_i | contexto de w_i)) )
--
-- Quanto MENOR, melhor o modelo prevê texto que nunca viu.
--
-- DECISÃO sobre palavras fora do vocabulário (OOV):
-- não são removidas nem substituídas. Entram normalmente na conta e a
-- suavização de Laplace dá-lhes probabilidade 1 / (contagem(c) + V), pequena
-- mas nunca zero, por isso o log nunca é -infinito. Têm assim um custo alto
-- (aumentam a perplexidade), o que é razoável: o modelo está "surpreendido".
-- Se o texto de teste não tiver nenhum n-grama (N = 0), devolve 1.0
-- (perplexidade neutra) em vez de dividir por zero.
perplexidade :: Modelo -> [Token] -> Double
perplexidade m tokens
  | n == 0    = 1.0
  | otherwise = exp (negate somaLogs / n)
  where
    pares :: [([Token], Token)]
    pares = ngramas (ordem m) tokens

    n :: Double
    n = fromIntegral (length pares)

    -- Composição de funções: par -> P(w | ctx) -> log
    logProb :: ([Token], Token) -> Double
    logProb = log . uncurry (probabilidade m)

    -- Dobra estrita: soma dos logaritmos das probabilidades
    somaLogs :: Double
    somaLogs = foldl' (\acc par -> acc + logProb par) 0 pares

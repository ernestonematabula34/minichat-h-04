-- |
-- Módulo   : Modelo
-- Fase 2   : Tipo de dados do modelo de n-gramas.
-- Autor    : Ernesto (elemento A)
--
-- Este módulo só define o TIPO 'Modelo'. As funções que o constroem e
-- consultam (treinar, probabilidade, distribuicao, perplexidade) estão
-- em "Treino".
module Modelo
  ( Modelo (..)
  ) where

import Data.Map (Map)
import Data.Set (Set)

import Tokenizador (Token)

-- | Modelo de linguagem de n-gramas de palavras.
--
-- Exemplo (n = 3): o contexto @["a","faculdade"]@ pode estar associado a
-- @fromList [("de",5),("organiza",2)]@, o que significa que, no texto de
-- treino, depois de "a faculdade" apareceu "de" 5 vezes e "organiza" 2.
--
-- @deriving (Show, Read)@ é necessário: a Fase 4 (Persistencia) guarda o
-- modelo em ficheiro com 'show' e lê-o de volta com 'readMaybe'.
data Modelo = Modelo
  { ordem     :: Int                          -- ^ n do n-grama (2 = bigramas, 3 = trigramas)
  , vocab     :: Set Token                    -- ^ todas as palavras vistas no treino
  , contagens :: Map [Token] (Map Token Int)  -- ^ contexto -> (palavra seguinte -> contagem)
  } deriving (Show, Read)

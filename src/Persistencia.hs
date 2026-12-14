
-- |
-- Módulo   : Persistencia
-- Fase 4   : Guardar e carregar o modelo de n-gramas.
-- Projecto : Mini-Chat-H
--
-- Este módulo é responsável pela persistência do modelo
-- através de ficheiros de texto.

module Persistencia
  ( guardarModelo
  , carregarModelo
  ) where

import Control.Exception (IOException, evaluate, try)
import Text.Read (readMaybe)

import Modelo (Modelo)

-- | Guarda um modelo num ficheiro.
guardarModelo :: FilePath -> Modelo -> IO (Either String ())
guardarModelo caminho modelo = do
  resultado <- try (writeFile caminho (show modelo))
    :: IO (Either IOException ())

  case resultado of
    Left erro ->
      return (Left ("Erro ao guardar o modelo: " ++ show erro))

    Right () ->
      return (Right ())

-- | Carrega um modelo a partir de um ficheiro.
carregarModelo :: FilePath -> IO (Either String Modelo)
carregarModelo caminho = do
  resultado <- (try $ do
    conteudo <- readFile caminho
    _ <- evaluate (length conteudo)
    return conteudo)
    :: IO (Either IOException String)

  case resultado of
    Left erro ->
      return (Left ("Erro ao carregar o modelo: " ++ show erro))

    Right conteudo ->
      case readMaybe conteudo of
        Just modelo ->
          return (Right modelo)

        Nothing ->
          return (Left "Erro: o ficheiro não contém um modelo válido.")

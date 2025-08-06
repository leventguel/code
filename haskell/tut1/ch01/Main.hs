{-# LANGUAGE NamedFieldPuns #-}
{-# LANGUAGE LambdaCase #-}
module Main where

import System.IO
import System.Environment
import System.Exit
import Data.Foldable
import Text.Printf
import Types

import Stupid

printResult (name, Counts{charCount}) = printf "%d %s\n" charCount name

main :: IO ()
main = do
    results <- getArgs >>= \case
        ("stupid": filenames) -> stupid filenames
        _ -> hPutStrLn stderr "usage: <simple|lazy|stupid....> [files...]" >> exitFailure
    traverse_ printResult results

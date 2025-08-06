{-# LANGUAGE NamedFieldPuns #-}
{-# LANGUAGE UnboxedSums #-}

module Types where

import Data.Monoid
import Data.Char

data Counts =
    Counts { charCount :: {-# UNPACK #-} !Int }
    deriving (Show)

data CharType = IsSpace  | NotSpace
    deriving Show

countChar :: Char -> Counts
countChar c =
    Counts { charCount = 1 }
{-# INLINE countChar #-}

fromTuple :: (Int) -> Counts
fromTuple (cs) =
    Counts { charCount = cs }

toTuple :: Counts -> (Int)
toTuple Counts{charCount} = (charCount)

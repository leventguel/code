-- file: ch01/CC.hs
-- Counts characters from a file.
-- lines beginning with "--" are comments.

import System.Environment

count :: String -> Int
count xs = length xs

cntFile :: FilePath -> IO Int
cntFile f = count <$> readFile f

main :: IO ()
main = do
    cnt <- cntFile "quux.txt"
    print cnt
    
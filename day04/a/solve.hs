import qualified Data.IntMap.Strict as IM
import Data.List (find)
import Data.Maybe (fromMaybe)

isValidPeriod :: [(Int, Char)] -> Int -> Bool
isValidPeriod knownChars p = go knownChars IM.empty
  where
    go [] _ = True
    go ((idx, ch) : rest) seen =
      let bucket = idx `mod` p
      in case IM.lookup bucket seen of
           Just prevCh | prevCh /= ch -> False
           Just _                     -> go rest seen
           Nothing                    -> go rest (IM.insert bucket ch seen)

minInstructions :: String -> Int
minInstructions str = fromMaybe n (find (isValidPeriod knownChars) [1 .. n])
  where
    n          = length str
    knownChars = [(i, c) | (i, c) <- zip [0 ..] str, c /= '?']

solve :: [String] -> Int
solve = sum . map minInstructions

main :: IO ()
main = do
  rawInput <- getContents
  let barcodes = filter (not . null) (lines rawInput)
  print (solve barcodes)

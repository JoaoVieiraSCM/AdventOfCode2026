import Data.List (elemIndex, foldl')
import Data.Maybe (fromMaybe)

patternStr :: String
patternStr = "roygbv"

charToIndex :: Char -> Int
charToIndex c = fromMaybe 0 (elemIndex c patternStr)

stepDistance :: Char -> Char -> Int
stepDistance current target =
    1 + ((targetIdx - currentIdx - 1) `mod` 6)
  where
    currentIdx = charToIndex current
    targetIdx  = charToIndex target

totalDistance :: String -> Int
totalDistance moves =
    foldl' (\acc (curr, next) -> acc + stepDistance curr next) 0
        (zip ('r' : moves) moves)

main :: IO ()
main = do
    rawInput <- getContents
    print (totalDistance (concat (words rawInput)))


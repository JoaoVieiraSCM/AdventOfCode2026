import Data.List (elemIndex, foldl', permutations)
import qualified Data.Map.Strict as M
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

buildFrequencyMap :: String -> M.Map Char Int
buildFrequencyMap = foldl' (\acc c -> M.insertWith (+) c 1 acc) M.empty

pathDistance :: M.Map Char Int -> String -> Int
pathDistance freqMap order = transitions + sameColorLoops
  where
    pairs = zip ('r' : order) order
    transitions = foldl' (\acc (curr, next) -> acc + stepDistance curr next) 0 pairs
    sameColorLoops = foldl' (\acc c -> acc + (freqMap M.! c - 1) * length patternStr) 0 order

maxTotalDistance :: String -> Int
maxTotalDistance moves
  | null moves = 0
  | otherwise = maximum (map (pathDistance freqMap) allOrders)
  where
    freqMap = buildFrequencyMap moves
    presentColors = M.keys freqMap
    allOrders = permutations presentColors

main :: IO ()
main = do
    rawInput <- getContents
    let moves = concat (words rawInput)
    print (maxTotalDistance moves)

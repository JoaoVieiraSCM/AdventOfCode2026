import Data.Array.Unboxed (UArray, accumArray, elems)
import Data.Bits (shiftL, (.&.), (.|.))
import Data.List (elemIndex, find)
import Data.Maybe (fromMaybe)

charToMask :: Char -> Int
charToMask c = case elemIndex c "roygbv" of
  Just idx -> 1 `shiftL` idx
  Nothing  -> 0

isValidPeriod :: [(Int, Int)] -> Int -> Bool
isValidPeriod knownMasks p = all isSingleColor (elems buckets)
  where
    buckets :: UArray Int Int
    buckets = accumArray (.|.) 0 (0, p - 1) [(idx `mod` p, mask) | (idx, mask) <- knownMasks]

    isSingleColor :: Int -> Bool
    isSingleColor mask = (mask .&. (mask - 1)) == 0

minInstructions :: String -> Int
minInstructions str = fromMaybe n (find (isValidPeriod knownMasks) [1 .. n])
  where
    n          = length str
    knownMasks = [(i, m) | (i, c) <- zip [0 ..] str, let m = charToMask c, m /= 0]

main :: IO ()
main = do
  rawInput <- getContents
  let singleBarcode = concat (words rawInput)
  print (minInstructions singleBarcode)

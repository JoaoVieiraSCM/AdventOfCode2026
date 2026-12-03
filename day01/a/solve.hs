import Data.List (foldl')
import qualified Data.IntMap.Strict as IM

buildFrequencyMap :: [Int] -> IM.IntMap Int
buildFrequencyMap = 
    foldl' (\acc num -> IM.insertWith (+) num 1 acc) IM.empty

multiplyTopThreeKeys :: [Int] -> Int
multiplyTopThreeKeys numbers =
    let frequencyMap = buildFrequencyMap numbers
        (_, top3) =
            foldl' updateTop3 ([],[]) (IM.toList frequencyMap)
    in product (map fst top3)
  where
    updateTop3 (_, top3) pair =
      let updated = pair : top3
          sorted = take 3 $ sortByFrequency updated
      in ([], sorted)

    sortByFrequency = foldr insertSorted []

    insertSorted x [] = [x]
    insertSorted x ys@(y:rest)
        | snd x >= snd y = x : ys
        | otherwise = y : insertSorted x rest

main :: IO ()
main = do
  rawInput <- getContents
  let numbers = map read (words rawInput) :: [Int]
  print(multiplyTopThreeKeys numbers) 

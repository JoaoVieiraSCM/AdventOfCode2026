import Data.List (foldl')
import qualified Data.IntMap.Strict as IM

buildFrequencyMap :: [Int] -> IM.IntMap Int
buildFrequencyMap = 
    foldl' (\acc num -> IM.insertWith (+) num 1 acc) IM.empty

multiplyBottomThreeKeys :: [Int] -> Int
multiplyBottomThreeKeys numbers =
    product (map fst bottomThree)
  where
    frequencyMap = buildFrequencyMap numbers

    bottomThree =
        foldl' insertBottomThree [] (IM.toList frequencyMap)

    insertBottomThree top3 pair =
        take 3 $ insertSorted pair top3

    insertSorted pair [] = [pair]
    insertSorted pair top3@(first:rest)
        | snd pair < snd first = pair : top3
        | otherwise = first : insertSorted pair rest

main :: IO ()
main = do
  rawInput <- getContents
  let numbers = map read (words rawInput) :: [Int]
  print(multiplyBottomThreeKeys numbers) 

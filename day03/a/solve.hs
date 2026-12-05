import Data.Array.Unboxed

type Grid = UArray (Int,Int) Bool

parseGrid :: [String] -> Grid
parseGrid rows = listArray ((0, 0), (h - 1, w - 1)) [c == '#' | row <- rows, c <- row]
  where
    h = length rows
    w = case rows of
      [] -> 0
      r: _ -> length r 

countSquares :: Grid -> Int
countSquares grid = length
  [ ()
  | r <- [0 .. maxR - 1]
  , c <- [0 .. maxC - 1]
  , grid ! (r, c)
  , let maxSide = min (maxR - r) (maxC - c)
  , s <- [1 .. maxSide]
  , grid ! (r, c + s)
  , grid ! (r + s, c)
  , grid ! (r + s, c + s)
  ]
  where
    (_, (maxR, maxC)) = bounds grid

main :: IO ()
main = do
  rawInput <- getContents
  let rows = lines rawInput
  print (countSquares (parseGrid rows))

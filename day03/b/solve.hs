import Data.Array.Unboxed

type Grid = UArray (Int, Int) Bool

parseGrid :: [String] -> Grid
parseGrid rows = listArray ((0, 0), (h - 1, w - 1)) [c == '#' | row <- rows, c <- row]
  where
    h = length rows
    w = case rows of
      [] -> 0
      r : _ -> length r

countAllSquares :: Grid -> Int
countAllSquares grid = totalDirectedEdges `div` 4
  where
    b@(_, (maxR, maxC)) = bounds grid
    hashes = [(r, c) | r <- [0 .. maxR], c <- [0 .. maxC], grid ! (r, c)]

    totalDirectedEdges = length
      [ ()
      | (r1, c1) <- hashes
      , (r2, c2) <- hashes
      , (r1, c1) /= (r2, c2)
      , let dr = r2 - r1
      , let dc = c2 - c1
      , let p3 = (r2 - dc, c2 + dr)
      , let p4 = (r1 - dc, c1 + dr)
      , inRange b p3 && grid ! p3
      , inRange b p4 && grid ! p4
      ]

main :: IO ()
main = do
  rawInput <- getContents
  let rows = lines rawInput
  print (countAllSquares (parseGrid rows))

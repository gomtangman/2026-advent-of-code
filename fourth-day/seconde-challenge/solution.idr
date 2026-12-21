module Main

import System.File
import Data.String
import Data.SortedSet

record IndexesByColor where
  constructor MkIndexesByColor
  r : List Int
  o : List Int
  y : List Int
  g : List Int
  b : List Int
  v : List Int
  maxColorIndex: Int
  
initialIndexesByColor : IndexesByColor
initialIndexesByColor = MkIndexesByColor [] [] [] [] [] [] 0

insertCharIndex : IndexesByColor -> (Int, Char) -> IndexesByColor
insertCharIndex idxByColor (idx, 'r') = { r $= (idx ::), maxColorIndex := idx } idxByColor
insertCharIndex idxByColor (idx, 'o') = { o $= (idx ::), maxColorIndex := idx } idxByColor
insertCharIndex idxByColor (idx, 'y') = { y $= (idx ::), maxColorIndex := idx } idxByColor
insertCharIndex idxByColor (idx, 'g') = { g $= (idx ::), maxColorIndex := idx } idxByColor
insertCharIndex idxByColor (idx, 'b') = { b $= (idx ::), maxColorIndex := idx } idxByColor
insertCharIndex idxByColor (idx, 'v') = { v $= (idx ::), maxColorIndex := idx } idxByColor
insertCharIndex idxByColor _ = idxByColor

insertIndexByColor : String -> IndexesByColor
insertIndexByColor barcode = 
  let chars = unpack barcode
      indexedChars = zip [0 .. cast (length chars) - 1] chars
  in foldl insertCharIndex initialIndexesByColor indexedChars
  
isPrintableByRepeat : IndexesByColor -> Int -> Bool
isPrintableByRepeat idxByColor modulus =
  let lists = [idxByColor.r, idxByColor.o, idxByColor.y, idxByColor.g, idxByColor.b, idxByColor.v]
      sets = map (fromList . map (`mod` modulus)) lists
      mergedSet = concat sets
      mergedSetLength = length $ SortedSet.toList mergedSet
      setsSizeSum = sum $ map (length . SortedSet.toList) sets
  in mergedSetLength == setsSizeSum

findMinimumInstruction : IndexesByColor -> Int
findMinimumInstruction idxByColor =
  case find (isPrintableByRepeat idxByColor) [1 .. idxByColor.maxColorIndex + 1] of
    Just res => res
    Nothing => 0

main : IO ()
main = do
  Right input <- readFile "input.txt"
  | Left err => putStrLn("failed to read file")
  let inputLines = lines input
  let concatenatedInput = concat inputLines
  let result = sum $ map (findMinimumInstruction . insertIndexByColor) [concatenatedInput]

  putStrLn (show result)

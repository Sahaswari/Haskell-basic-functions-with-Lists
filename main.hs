import Data.Bool (bool)
main :: IO ()
main = do
    putStrLn "-- Q1--"
    let numberList = [1 .. 100] :: [Int]
    putStrLn ("The numbers are: " ++ show numberList)

    putStrLn "-- Q2--"
    let canDivisable3or5 = [x | x <- numberList, x `mod` 3 == 0 || x `mod` 5 == 0]
    putStrLn ("The numbers divisible by 3 or 5 are: " ++ show canDivisable3or5)

    putStrLn "-- Q3--"
    let sumOfDivisable3or5 = sum canDivisable3or5
    putStrLn ("The sum of numbers divisible by 3 or 5 is: " ++ show sumOfDivisable3or5)

    putStrLn "--Q3-2--"
    let sumOfSquareDivisable3or5 = [x * x | x <- canDivisable3or5] :: [Int]
    putStrLn ("The sum of squares of numbers divisible by 3 or 5 is: " ++ show (sum sumOfSquareDivisable3or5))

    putStrLn "-- Q4 --"
    putStrLn (" Final results as Tuple :" ++ show (sumOfDivisable3or5, sum sumOfSquareDivisable3or5))
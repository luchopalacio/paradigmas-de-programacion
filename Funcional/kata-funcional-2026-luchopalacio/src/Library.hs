module Library where
import PdePreludat
import GHC.IO.Encoding (TextEncoding(textEncodingName))

nivelDeCool :: String -> String -> Number
nivelDeCool nombre serie 
    | serie == "Hey Arnold!" || esPalindromo nombre         = 3
    | length serie >= length nombre                         = 2
    | serie == "Gravity Falls"                              = 0
    | otherwise                                             = 1

esPalindromo :: String -> Bool
esPalindromo texto = texto == reverse texto

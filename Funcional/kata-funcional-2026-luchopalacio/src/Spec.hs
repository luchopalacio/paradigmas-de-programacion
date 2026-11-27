module Spec where
import PdePreludat
import Library
import Test.Hspec

correrTests :: IO ()
correrTests = hspec $ do
  describe "Tests para la funcion nivelDeCool" $ do
    -- Nivel 3
    it "Es nivel 3 si su serie favorita es 'Hey Arnold!' aunque no tenga nombre palindromo" $ do
      nivelDeCool "Messi" "Hey Arnold!" `shouldBe` 3
    it "Es nivel 3 si tiene nombre palindromo aunque su serie favorita no sea 'Hey Arnold!'" $ do
      nivelDeCool "otto" "Los Simpsons" `shouldBe` 3
    it "Es nivel 3 si tiene nombre palindromo y su serie favorrita es 'Hey Arnold!'" $ do
      nivelDeCool "hannah" "Hey Arnold!" `shouldBe` 3

    -- Nivel 2
    it "Es nivel 2 si su serie favorita tiene más caracteres que su propio nombre" $ do
      nivelDeCool "Homero" "Matlock" `shouldBe` 2
    it "Es nivel 2 si su serie favorita tiene más caracteres que su propio nombre aunque sea 'Gravity Falls'" $ do
      nivelDeCool "Dipper" "Gravity Falls" `shouldBe` 2
    it "Es nivel 2 si su serie favorita tiene la misma cantidad de caracteres que su nombre" $ do
      nivelDeCool "Bart" "Dark" `shouldBe` 2

    -- Nivel 0
    it "Es nivel 0 si su serie favorita es 'Gravity Falls' (y no cumple las condiciones anteriores)" $ do
      nivelDeCool "Luciano Daniel" "Gravity Falls" `shouldBe` 0

    -- Nivel 1
    it "Es nivel 1 si no cumple ninguna de las condiciones anteriores" $ do 
      nivelDeCool "Walter White" "Los Soprano" `shouldBe` 1
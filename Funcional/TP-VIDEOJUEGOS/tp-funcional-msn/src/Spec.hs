module Spec where
import PdePreludat
import Library
import Test.Hspec

correrTests :: IO ()
correrTests = hspec $ do
  -- Punto 1
  describe "Prueba del punto 1)" $ do
    it "Impacto del juego zelda" $ do
      impactoGenerado zelda `shouldBe` 12000
    it "Impacto del juego pacman" $ do
      impactoGenerado pacman `shouldBe` 2200
    it "Impacto del juego hollowKnight" $ do
      impactoGenerado hollowKnight `shouldBe` 250
    it "Impacto del juego cyberpunk" $ do
      impactoGenerado cyberpunk `shouldBe` 4050

  -- Punto 2a
  describe "Prueba del punto 2.a)" $ do
    it "¿Tiene alguna expansión de culto Alan Wake?" $ do
      algunaExpansionDeCulto alanWake `shouldBe` True
    it "¿Tiene alguna expansión de culto Death Stranding?" $ do
      algunaExpansionDeCulto deathStranding `shouldBe` False
    it "¿Tiene alguna expansión de culto Control?" $ do
      algunaExpansionDeCulto control `shouldBe` False
    it "¿Tiene alguna expansión de culto Hollow Knight?" $ do
      algunaExpansionDeCulto hollowKnight `shouldBe` False

  -- Punto 2b
  describe "Prueba del punto 2.b)" $ do
    it "¿Es nicho Rimworld? (max permitido 2)" $ do
      esJuegoDeNicho 2 rimworld `shouldBe` True
    it "¿Es nicho Stellaris? (max permitido 0)" $ do
      esJuegoDeNicho 0 stellaris `shouldBe` False
    it "¿Es nicho Hades? (max permitido 1)" $ do
      esJuegoDeNicho 1 hades `shouldBe` True
  
  -- Punto 2c
  describe "Prueba del punto 2.c)" $ do
    it "¿Es denso 'Cyberpunk 2077' con la cantidad 3?" $ do
      tieneTituloDenso 3 cyberpunk `shouldBe` True
    it "¿Es denso 'The Legend of Zelda' con la cantidad 3?" $ do
      tieneTituloDenso 3 zelda `shouldBe` False
    it "¿Es denso 'Hollow Knight' con la cantidad 4?" $ do
      tieneTituloDenso 4 hollowKnight `shouldBe` True

 --Punto 3a
  describe "Prueba del punto 3.a)" $ do
    it "Lanzar expansión 'Revenge' sobre 'Hades'" $ do
      lanzarUnaExpansion "revenge" hades `shouldBe` hades {expansiones = ["revenge"],precioBase = 1100}
    it "Lanzar expansión 'Blood and Wine' sobre 'The Witcher 3'" $ do
      lanzarUnaExpansion "Blood and Wine" witcher3 `shouldBe` witcher3  {expansiones = ["Hearts of Stone", "Blood and Wine"], precioBase = 2130}

  --Punto 3b
  describe "Prueba del punto 3.b)" $ do
    it "Parchear 8 sobre 'Skyrim'" $ do
      parchear 8 skyrim `shouldBe` skyrim { expansiones = ["Dragonborn", "Dawnguard"], precioBase = 1200 }
    it "Parchear 10 sobre 'Skyrim'" $ do
      parchear 10 skyrim `shouldBe` skyrim { expansiones = ["Dragonborn"], precioBase = 1100 }    
    it "Parchear 15 sobre 'Skyrim'" $ do
      parchear 15 skyrim `shouldBe` skyrim { expansiones = [], precioBase = 1000 }  
    it "Parchear 5 sobre 'hades'" $ do
      parchear 5 hades `shouldBe` hades { expansiones = [], precioBase = 1000 }

  --Punto 3c
  describe "Prueba del punto 3.c)" $ do
    it "Remasterizar 'Hades'" $ do
      remasterizar hades `shouldBe` hades {titulo = "Hades Remastered", precioBase = 1500}
    it "Remasterizar 'Age of Empires II'" $ do
      remasterizar ageOfEmpires `shouldBe` ageOfEmpires {titulo = "Age of Empires II Remastered", precioBase = 2200}

  --Punto 3d
  describe "Prueba del punto 3.d)" $ do
    it "Relanzar 'Hades'" $ do
      relanzar hades `shouldBe` hades {titulo = "Hades Legacy",expansiones = ["Director's Cut"] ,precioBase = 2000}
    it "Relanzar 'The Witcher 3'" $ do 
      relanzar witcher3 `shouldBe` witcher3 {titulo = "The Witcher 3 Legacy", expansiones= ["Hearts of Stone","Director's Cut"], precioBase = 4000 }

  -- Punto 1.1
  describe "Prueba del punto 1.1) Pasar temporada" $ do
    it "Pasar temporada 2022 sobre The Witcher 3 (parchar 8, remasterizar, relanzar)" $ do
      pasarTemporada temporada2022 witcher3 `shouldBe` witcher3 {titulo = "The Witcher 3 Remastered Legacy", expansiones = ["Hearts of Stone", "Director's Cut"], precioBase = 6800}
    it "Pasar temporada 2021 sobre The Witcher 3" $ do
      pasarTemporada temporada2021 witcher3 `shouldBe` witcher3 {expansiones = ["Hearts of Stone", "Parche"], precioBase = 2330}
    it "Pasar evento parchear 10 sobre Hollow Knight (sin expansiones)" $ do
      pasarTemporada (Temporada 2021 [parchear 10]) hollowKnight `shouldBe` hollowKnight
    it "Pasar evento lanzar DLC1 sobre Hollow Knight (sin expansiones)" $ do
      pasarTemporada (Temporada 2021 [lanzarUnaExpansion "DLC1"]) hollowKnight `shouldBe` hollowKnight {expansiones = ["DLC1"], precioBase = 600}

  -- Punto 1.2
  describe "Prueba del punto 1.2) Solo mejoran precio" $ do
    
    it "Aplicar temporada 2022 (parchear 8, remasterizar, relanzar) sobre 'Hollow Knight'" $ do
      soloMejoranPrecio temporada2022 hollowKnight `shouldBe` hollowKnight {titulo = "Hollow Knight Remastered Legacy", expansiones = ["Director's Cut"], precioBase = 3600}
    let temporadaUnico = Temporada 2023 [lanzarUnaExpansion "X"]
    it "Solo evento que sube precio sobre 'Hades'" $ do
      soloMejoranPrecio temporadaUnico hades `shouldBe` hades {expansiones = ["X"], precioBase = 1100}
    let temporadaNoParchea = Temporada 2024 [parchear 10]
    it "Evento que no sube precio (parchear sin expansiones) sobre 'Hollow Knight'" $ do
      soloMejoranPrecio temporadaNoParchea hollowKnight `shouldBe` hollowKnight

  -- Punto 1.3
  describe "Prueba del punto 1.3) Solo achican catálogo" $ do
    let temporada = Temporada 2022 [parchear 15, lanzarUnaExpansion "DLC1"]
    it "Aplicar (parchear 15, lanzar 'DLC1') sobre 'Skyrim'" $ do
      soloAchicanCatalogo temporada skyrim `shouldBe` skyrim {expansiones = [], precioBase = 1000}
    let temporadaNoAchica = Temporada 2023 [lanzarUnaExpansion "X"]
    it "Evento que sube expansiones no se aplica sobre 'Skyrim'" $ do
      soloAchicanCatalogo temporadaNoAchica skyrim `shouldBe` skyrim

  -- Punto 1.4
  describe "Prueba del punto 1.4) Solo mejoran impacto" $ do
    let temporada = Temporada 2022 [remasterizar, relanzar]
    it "Aplicar (remasterizar, relanzar) sobre 'Hades'" $ do
      soloMejoranImpacto temporada hades `shouldBe` hades {titulo = "Hades Remastered Legacy", expansiones = ["Director's Cut"], precioBase = 3000}

  -- Punto 2.1
  describe "Prueba del punto 2.1) Precios ascendentes" $ do
    it "Un único evento que sube precio sobre 'Hollow Knight'" $ do
      preciosAscendentes [lanzarUnaExpansion "X"] hollowKnight `shouldBe` True
    it "Un único evento que no sube precio (parchear sin expansiones)" $ do
      preciosAscendentes [parchear 10] hollowKnight `shouldBe` False
    it "Lista [lanzar 'DLC1', remasterizar, relanzar] sobre 'Hollow Knight' con precios estrictamente ascendentes" $ do
      preciosAscendentes [lanzarUnaExpansion "DLC1", remasterizar, relanzar] hollowKnight `shouldBe` True
    it "Un paso intermedio no sube: [lanzar 'X', parchear 100, relanzar]" $ do
      preciosAscendentes [lanzarUnaExpansion "X", parchear 100, relanzar] hollowKnight `shouldBe` False

  -- Punto 2.2
  describe "Prueba del punto 2.2) Juegos ordenados por criterio" $ do
    it "Criterio precioBase sobre [hollow, witcher3, cyberpunk]" $ do
      juegosOrdenadosPor precioBase [hollowKnight, witcher3, cyberpunk] `shouldBe` True
    it "Criterio precioBase sobre [hollow, cyberpunk, witcher3]" $ do
      juegosOrdenadosPor precioBase [hollowKnight, cyberpunk, witcher3] `shouldBe` False


  -- Punto 2.3
  describe "Prueba del punto 2.3) Impactos ascendentes" $ do
    it "Una sola temporada que sube el impacto sobre 'Hollow Knight'" $ do
      impactoEnAumento [temporada2022] hollowKnight `shouldBe` True
    it "Una sola temporada vacia sobre cualquier juego" $ do
      impactoEnAumento [] hollowKnight `shouldBe` False
    it "Temporadas 2021, 2022, 2023 aplicadas en cadena sobre 'Hollow Knight'" $ do
      impactoEnAumento [temporada2021, temporada2022, temporada2023] hollowKnight `shouldBe` True
    it "Una temporada intermedia que no sube el impacto sobre 'Hollow Knight'" $ do
      impactoEnAumento [temporada2022, temporadaVacia] hollowKnight `shouldBe` False


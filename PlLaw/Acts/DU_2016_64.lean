import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2016/64: Ustawa z dnia 22 grudnia 2015 r. o Zintegrowanym Systemie Kwalifikacji (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2024-09-30), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2016_64
open PlLaw

def act : Act where
  eli := "DU/2016/64"
  title := "Ustawa z dnia 22 grudnia 2015 r. o Zintegrowanym Systemie Kwalifikacji"
  addrs := #["art. 1", "art. 1 ust. 1", "art. 1 ust. 1 pkt 1", "art. 1 ust. 1 pkt 2", "art. 1 ust. 1 pkt 3", "art. 1 ust. 1 pkt 4", "art. 1 ust. 1 pkt 5", "art. 1 ust. 1 pkt 6", "art. 1 ust. 1 pkt 7", "art. 1 ust. 1 pkt 8", "art. 1 ust. 1 pkt 9", "art. 1 ust. 1 pkt 10", "art. 1 ust. 1 pkt 11", "art. 1 ust. 2", "art. 2", "art. 2 pkt 1", "art. 2 pkt 2", "art. 2 pkt 3", "art. 2 pkt 4", "art. 2 pkt 5", "art. 2 pkt 6", "art. 2 pkt 7", "art. 2 pkt 8", "art. 2 pkt 10", "art. 2 pkt 12", "art. 2 pkt 13", "art. 2 pkt 14", "art. 2 pkt 15", "art. 2 pkt 16", "art. 2 pkt 17", "art. 2 pkt 18", "art. 2 pkt 18a", "art. 2 pkt 19", "art. 2 pkt 20", "art. 2 pkt 21", "art. 2 pkt 22", "art. 2 pkt 23", "art. 2 pkt 24", "art. 2 pkt 25", "art. 3", "art. 4", "art. 4 pkt 1", "art. 4 pkt 2", "art. 4 pkt 3", "art. 4 pkt 4", "art. 4 pkt 5", "art. 5", "art. 5 ust. 1", "art. 5 ust. 2", "art. 5 ust. 2 pkt 1", "art. 5 ust. 2 pkt 2", "art. 5 ust. 2 pkt 2 lit. a", "art. 5 ust. 2 pkt 2 lit. b", "art. 5 ust. 2 pkt 2 lit. c", "art. 5 ust. 2 pkt 2 lit. d", "art. 6", "art. 7", "art. 7 ust. 1", "art. 7 ust. 1 pkt 1", "art. 7 ust. 1 pkt 1 lit. a", "art. 7 ust. 1 pkt 1 lit. b", "art. 7 ust. 1 pkt 1 lit. c", "art. 7 ust. 1 pkt 2", "art. 7 ust. 1 pkt 2 lit. a", "art. 7 ust. 1 pkt 2 lit. b", "art. 7 ust. 1 pkt 2 lit. c", "art. 7 ust. 1 pkt 2 lit. d", "art. 7 ust. 1 pkt 3", "art. 7 ust. 1 pkt 3 lit. a", "art. 7 ust. 1 pkt 3 lit. b", "art. 7 ust. 1 pkt 3 lit. c", "art. 7 ust. 2", "art. 7 ust. 2 pkt 1", "art. 7 ust. 2 pkt 1 lit. a", "art. 7 ust. 2 pkt 1 lit. b", "art. 7 ust. 2 pkt 2", "art. 7 ust. 2 pkt 2 lit. a", "art. 7 ust. 2 pkt 2 lit. b", "art. 7 ust. 2 pkt 2 lit. c", "art. 7 ust. 2 pkt 2 lit. d", "art. 7 ust. 2 pkt 3", "art. 7 ust. 2 pkt 3 lit. a", "art. 7 ust. 2 pkt 3 lit. b", "art. 7 ust. 2 pkt 3 lit. c", "art. 7 ust. 3", "art. 7 ust. 3 pkt 1", "art. 7 ust. 3 pkt 1 lit. a", "art. 7 ust. 3 pkt 1 lit. b", "art. 7 ust. 3 pkt 2", "art. 7 ust. 3 pkt 2 lit. a", "art. 7 ust. 3 pkt 2 lit. b", "art. 7 ust. 3 pkt 2 lit. c", "art. 7 ust. 3 pkt 2 lit. d", "art. 7 ust. 3 pkt 3", "art. 7 ust. 3 pkt 3 lit. a", "art. 7 ust. 3 pkt 3 lit. b", "art. 7 ust. 3 pkt 3 lit. c", "art. 7 ust. 4", "art. 7 ust. 4 pkt 1", "art. 7 ust. 4 pkt 1 lit. a", "art. 7 ust. 4 pkt 1 lit. b", "art. 7 ust. 4 pkt 1 lit. c", "art. 7 ust. 4 pkt 1 lit. d", "art. 7 ust. 4 pkt 2", "art. 7 ust. 4 pkt 2 lit. a", "art. 7 ust. 4 pkt 2 lit. b", "art. 7 ust. 4 pkt 2 lit. c", "art. 7 ust. 4 pkt 2 lit. d", "art. 7 ust. 4 pkt 3", "art. 7 ust. 4 pkt 3 lit. a", "art. 7 ust. 4 pkt 3 lit. b", "art. 7 ust. 4 pkt 3 lit. c", "art. 7 ust. 5", "art. 8", "art. 8 pkt 2", "art. 8 pkt 3", "art. 8 pkt 3 lit. a", "art. 8 pkt 3 lit. b", "art. 8 pkt 3a", "art. 8 pkt 4", "art. 8 pkt 4a", "art. 8 pkt 5", "art. 8 pkt 5 lit. a", "art. 8 pkt 5 lit. b", "art. 8 pkt 5a", "art. 8 pkt 5a lit. a", "art. 8 pkt 5a lit. b", "art. 8 pkt 6", "art. 8 pkt 7", "art. 8 pkt 7a", "art. 8 pkt 8", "art. 8 pkt 9", "art. 8 pkt 10", "art. 8 pkt 11", "art. 9", "art. 9 ust. 1", "art. 9 ust. 1 pkt 1", "art. 9 ust. 1 pkt 1 lit. a", "art. 9 ust. 1 pkt 1 lit. b", "art. 9 ust. 1 pkt 2", "art. 10", "art. 10 ust. 1", "art. 10 ust. 2", "art. 10 ust. 3", "art. 10 ust. 4", "art. 11", "art. 11 ust. 1", "art. 11 ust. 2", "art. 11 ust. 3", "art. 11 ust. 3 pkt 1", "art. 11 ust. 3 pkt 2", "art. 11 ust. 3 pkt 3", "art. 11 ust. 3 pkt 4", "art. 11 ust. 3 pkt 5", "art. 11 ust. 3a", "art. 11 ust. 4", "art. 11 ust. 5", "art. 11 ust. 5 pkt 1", "art. 11 ust. 5 pkt 2", "art. 11 ust. 5 pkt 3", "art. 13", "art. 13 ust. 1", "art. 13 ust. 2", "art. 13 ust. 3", "art. 15", "art. 15 pkt 1", "art. 15 pkt 1 lit. a", "art. 15 pkt 1 lit. b", "art. 15 pkt 1 lit. c", "art. 15 pkt 1 lit. d", "art. 15 pkt 1 lit. e", "art. 15 pkt 1 lit. f", "art. 15 pkt 2", "art. 15 pkt 2 lit. a", "art. 15 pkt 2 lit. b", "art. 15 pkt 2 lit. c", "art. 15 pkt 2 lit. d", "art. 15 pkt 3", "art. 15 pkt 3 lit. a", "art. 15 pkt 3 lit. b", "art. 15 pkt 3 lit. c", "art. 15 pkt 4", "art. 15 pkt 4 lit. a", "art. 15 pkt 4 lit. b", "art. 15 pkt 5", "art. 15 pkt 5 lit. a", "art. 15 pkt 5 lit. b", "art. 15 pkt 5 lit. c", "art. 15 pkt 5 lit. d", "art. 15 pkt 5 lit. e", "art. 15 ust. 2", "art. 15 ust. 2 pkt 1", "art. 15 ust. 2 pkt 3", "art. 15 ust. 3", "art. 15 ust. 4", "art. 15 ust. 1", "art. 15 ust. 1 pkt 1", "art. 15 ust. 1 pkt 1 lit. a", "art. 15 ust. 1 pkt 1 lit. b", "art. 15 ust. 1 pkt 1 lit. c", "art. 15 ust. 1 pkt 1 lit. d", "art. 15 ust. 1 pkt 1 lit. e", "art. 15 ust. 1 pkt 2", "art. 15 ust. 1 pkt 2 lit. a", "art. 15 ust. 1 pkt 2 lit. b", "art. 15 ust. 1 pkt 2 lit. c", "art. 15 ust. 1 pkt 2 lit. d", "art. 15 ust. 1 pkt 3", "art. 15 ust. 1 pkt 3 lit. a", "art. 15 ust. 1 pkt 3 lit. b", "art. 15 ust. 1 pkt 3 lit. c", "art. 15 ust. 1 pkt 4", "art. 15 ust. 1 pkt 4 lit. a", "art. 15 ust. 1 pkt 4 lit. b", "art. 15 ust. 1 pkt 5", "art. 15 ust. 1 pkt 5 lit. a", "art. 15 ust. 1 pkt 5 lit. b", "art. 15 ust. 1 pkt 5 lit. c", "art. 15 ust. 1 pkt 5 lit. d", "art. 15 ust. 1 pkt 5 lit. e", "art. 16", "art. 16 ust. 2", "art. 17", "art. 17 ust. 1", "art. 17 ust. 2", "art. 17 ust. 3", "art. 18", "art. 18 pkt 1", "art. 18 pkt 2", "art. 18 ust. 3", "art. 18 ust. 4", "art. 18 ust. 5", "art. 18 ust. 6", "art. 18 ust. 1", "art. 18 ust. 2", "art. 20", "art. 20 ust. 1", "art. 20 ust. 1 pkt 1", "art. 20 ust. 1 pkt 2", "art. 20 ust. 2", "art. 20 ust. 2 pkt 1", "art. 20 ust. 2 pkt 1 lit. a", "art. 20 ust. 2 pkt 1 lit. b", "art. 20 ust. 2 pkt 2", "art. 20 ust. 3", "art. 20 ust. 3 pkt 1", "art. 20 ust. 3 pkt 2", "art. 20 ust. 4", "art. 20 ust. 5", "art. 20 ust. 6", "art. 20 ust. 7", "art. 20 ust. 8", "art. 20 ust. 8 pkt 1", "art. 20 ust. 8 pkt 2", "art. 20 ust. 8 pkt 3", "art. 20 ust. 8 pkt 4", "art. 23", "art. 23 ust. 2", "art. 23 ust. 1", "art. 23 ust. 1 pkt 1", "art. 23 ust. 1 pkt 2", "art. 23 ust. 1 pkt 3", "art. 23 ust. 1 pkt 4", "art. 23 ust. 1 pkt 5", "art. 23 ust. 1 pkt 6", "art. 23 ust. 1 pkt 7", "art. 23 ust. 1 pkt 8", "art. 23 ust. 1 pkt 8 lit. a", "art. 23 ust. 1 pkt 8 lit. b", "art. 23 ust. 1 pkt 8 lit. c", "art. 23 ust. 1 pkt 9", "art. 23 ust. 1 pkt 10", "art. 23 ust. 3", "art. 23 ust. 3 pkt 1", "art. 23 ust. 3 pkt 2", "art. 23 ust. 4", "art. 23 ust. 4 pkt 1", "art. 23 ust. 4 pkt 2", "art. 23 ust. 4 pkt 3", "art. 23 ust. 5", "art. 28", "art. 28 pkt 1", "art. 28 pkt 2", "art. 29", "art. 30", "art. 31", "art. 32", "art. 33", "art. 34", "art. 35", "art. 36", "art. 36 ust. 1", "art. 37", "art. 38", "art. 38 ust. 1", "art. 38 ust. 1 pkt 3", "art. 38 ust. 1 pkt 4", "art. 38 ust. 1 pkt 6", "art. 38 ust. 1 pkt 8", "art. 38 ust. 2", "art. 38 ust. 3", "art. 38 ust. 3 pkt 1", "art. 38 ust. 3 pkt 2", "art. 38 ust. 3 pkt 3", "art. 38 ust. 3 pkt 4", "art. 38 ust. 3 pkt 5", "art. 38 ust. 3 pkt 6", "art. 38 ust. 3 pkt 7", "art. 38 ust. 3 pkt 8", "art. 38 ust. 5", "art. 39", "art. 40", "art. 41", "art. 41 ust. 1", "art. 41 ust. 1 pkt 1", "art. 41 ust. 2", "art. 41 ust. 2 pkt 4", "art. 41 ust. 2 pkt 1", "art. 41 ust. 2 pkt 2", "art. 41 ust. 2 pkt 3", "art. 42", "art. 42 ust. 1", "art. 42 ust. 1 pkt 1", "art. 42 ust. 1 pkt 1 lit. d", "art. 42 ust. 2", "art. 42 ust. 2 pkt 1", "art. 42 ust. 2 pkt 1 lit. a", "art. 42 ust. 3", "art. 42 ust. 4", "art. 42 ust. 5", "art. 43", "art. 43 ust. 1", "art. 43 ust. 2", "art. 43 ust. 3", "art. 44", "art. 44 ust. 3", "art. 44 ust. 4", "art. 44 ust. 5", "art. 44 ust. 6", "art. 45", "art. 45 ust. 1", "art. 45 ust. 2", "art. 46", "art. 46 ust. 2", "art. 46 ust. 2 pkt 1", "art. 46 ust. 2 pkt 2", "art. 47", "art. 47 ust. 3", "art. 48", "art. 49", "art. 49 ust. 4", "art. 49 ust. 1", "art. 49 ust. 2", "art. 49 ust. 2 pkt 1", "art. 49 ust. 2 pkt 2", "art. 49 ust. 2 pkt 3", "art. 49 ust. 2 pkt 4", "art. 49 ust. 2 pkt 4 lit. a", "art. 49 ust. 2 pkt 4 lit. b", "art. 49 ust. 2 pkt 5", "art. 49 ust. 2 pkt 6", "art. 49 ust. 2 pkt 7", "art. 49 ust. 2 pkt 8", "art. 49 ust. 2 pkt 9", "art. 49 ust. 3", "art. 49 ust. 3 pkt 1", "art. 49 ust. 3 pkt 2", "art. 49 ust. 3 pkt 3", "art. 49 ust. 5", "art. 49 ust. 6", "art. 50", "art. 50 ust. 1", "art. 50 ust. 2", "art. 50 ust. 2 pkt 1", "art. 50 ust. 2 pkt 2", "art. 51", "art. 51 pkt 1", "art. 51 pkt 2", "art. 51 ust. 2", "art. 51 ust. 3", "art. 52", "art. 52 ust. 1", "art. 53", "art. 53 ust. 1", "art. 53 ust. 2", "art. 53 ust. 2 pkt 1", "art. 53 ust. 2 pkt 2", "art. 53 ust. 2 pkt 4", "art. 53 ust. 2 pkt 6", "art. 53 ust. 3", "art. 53 ust. 3 pkt 1", "art. 53 ust. 3 pkt 2", "art. 54", "art. 54 ust. 1", "art. 54 ust. 1 pkt 1", "art. 54 ust. 1 pkt 1 lit. a", "art. 54 ust. 1 pkt 1 lit. b", "art. 54 ust. 1 pkt 1 lit. c", "art. 54 ust. 1 pkt 1 lit. d", "art. 54 ust. 1 pkt 1 lit. e", "art. 54 ust. 1 pkt 1 lit. g", "art. 54 ust. 1 pkt 3", "art. 54 ust. 1 pkt 4", "art. 54 ust. 2", "art. 54 ust. 2 pkt 1", "art. 54 ust. 2 pkt 2", "art. 54 ust. 2 pkt 2 lit. a", "art. 54 ust. 2 pkt 2 lit. b", "art. 54 ust. 2 pkt 3", "art. 54 ust. 3", "art. 54 ust. 4", "art. 54 ust. 5", "art. 55", "art. 55 ust. 1", "art. 55 ust. 2", "art. 55 ust. 3", "art. 56", "art. 56 ust. 1", "art. 56 ust. 2", "art. 56 ust. 3", "art. 56 ust. 4", "art. 56 ust. 5", "art. 56 ust. 6", "art. 57", "art. 57 ust. 1", "art. 57 ust. 2", "art. 57 ust. 2 pkt 1", "art. 57 ust. 2 pkt 2", "art. 57 ust. 3", "art. 58", "art. 58 ust. 1", "art. 58 ust. 2", "art. 58 ust. 3", "art. 59", "art. 59 ust. 3", "art. 59 ust. 3 pkt 1", "art. 59 ust. 3 pkt 2", "art. 60", "art. 60 ust. 3", "art. 60 ust. 4", "art. 60 ust. 5", "art. 60 ust. 5 pkt 1", "art. 60 ust. 5 pkt 2", "art. 60 ust. 5 pkt 3", "art. 60 ust. 6", "art. 63", "art. 63 ust. 1", "art. 63 ust. 2", "art. 63 ust. 3", "art. 63 ust. 3 pkt 1", "art. 63 ust. 3 pkt 2", "art. 63 ust. 3 pkt 3", "art. 63 ust. 4", "art. 64", "art. 64 ust. 2", "art. 64 ust. 2 pkt 1", "art. 64 ust. 2 pkt 3", "art. 64 ust. 2 pkt 4", "art. 64 ust. 3", "art. 65", "art. 65 ust. 1", "art. 65 ust. 1 pkt 2", "art. 65 ust. 1 pkt 3", "art. 65 ust. 1 pkt 4", "art. 65 ust. 3", "art. 66", "art. 66 pkt 1", "art. 66 pkt 3", "art. 67", "art. 67 pkt 1", "art. 67 pkt 2", "art. 67 pkt 3", "art. 67 pkt 4", "art. 68", "art. 68 ust. 1", "art. 68 ust. 2", "art. 68 ust. 2 pkt 2", "art. 68 ust. 2 pkt 3", "art. 68 ust. 2 pkt 4", "art. 68 ust. 2 pkt 5", "art. 68 ust. 3", "art. 69", "art. 69 ust. 1", "art. 69 ust. 1 pkt 1", "art. 69 ust. 1 pkt 2", "art. 69 ust. 1 pkt 2 lit. b", "art. 69 ust. 2", "art. 71", "art. 71 ust. 1", "art. 71 ust. 1 pkt 1", "art. 71 ust. 1 pkt 2", "art. 71 ust. 1 pkt 3", "art. 71 ust. 2", "art. 72", "art. 72 ust. 1", "art. 72 ust. 1 pkt 1", "art. 72 ust. 1 pkt 2", "art. 72 ust. 2", "art. 73", "art. 73 ust. 2", "art. 73 ust. 3", "art. 74", "art. 74 ust. 1", "art. 74 ust. 1 pkt 1", "art. 74 ust. 1 pkt 2", "art. 74 ust. 1 pkt 4", "art. 74 ust. 2", "art. 74 ust. 3", "art. 74 ust. 4", "art. 76", "art. 76 ust. 1", "art. 76 ust. 2", "art. 76 ust. 2 pkt 2", "art. 76 ust. 2 pkt 3", "art. 76 ust. 3", "art. 76 ust. 3 pkt 1", "art. 76 ust. 3 pkt 2", "art. 76 ust. 3 pkt 3", "art. 76 ust. 3 pkt 4", "art. 76 ust. 3 pkt 5", "art. 76 ust. 4", "art. 77", "art. 77 ust. 1", "art. 78", "art. 78 ust. 1", "art. 78 ust. 1 pkt 1", "art. 78 ust. 1 pkt 2", "art. 78 ust. 2", "art. 79", "art. 79 ust. 1", "art. 79 ust. 2", "art. 79 ust. 3", "art. 79 ust. 4", "art. 79 ust. 5", "art. 79 ust. 6", "art. 79 ust. 7", "art. 79 ust. 8", "art. 79 ust. 9", "art. 79 ust. 10", "art. 79 ust. 10 pkt 1", "art. 79 ust. 10 pkt 2", "art. 79 ust. 10 pkt 3", "art. 79 ust. 10 pkt 4", "art. 79 ust. 10 pkt 5", "art. 79 ust. 10 pkt 6", "art. 79 ust. 10 pkt 7", "art. 79 ust. 10 pkt 8", "art. 79 ust. 10 pkt 9", "art. 79 ust. 10 pkt 10", "art. 79 ust. 11", "art. 79 ust. 12", "art. 79 ust. 13", "art. 79 ust. 14", "art. 79 ust. 15", "art. 79 ust. 16", "art. 80", "art. 80 ust. 1", "art. 80 ust. 2", "art. 80 ust. 2 pkt 1", "art. 80 ust. 2 pkt 3", "art. 80 ust. 2 pkt 4", "art. 80 ust. 3", "art. 80 ust. 4", "art. 80 ust. 5", "art. 81", "art. 82", "art. 82 ust. 1", "art. 82 ust. 2", "art. 82 ust. 3", "art. 82a", "art. 82a pkt 1", "art. 82a pkt 2", "art. 82a pkt 2 lit. a", "art. 82a pkt 2 lit. b", "art. 83", "art. 83 pkt 1", "art. 83 pkt 1 lit. a", "art. 83 pkt 1 lit. b", "art. 83 pkt 1 lit. c", "art. 83 pkt 1 lit. d", "art. 83 pkt 1 lit. e", "art. 83 pkt 2", "art. 83 pkt 2 lit. a", "art. 83 pkt 2 lit. b", "art. 83 pkt 2 lit. c", "art. 83 pkt 2 lit. d", "art. 83 pkt 3", "art. 83 pkt 4", "art. 83 pkt 4 lit. a", "art. 83 pkt 4 lit. b", "art. 83 pkt 4 lit. c", "art. 83 pkt 5", "art. 83 pkt 5 lit. a", "art. 83 pkt 5 lit. b", "art. 83 pkt 5 lit. c", "art. 83 pkt 5 lit. d", "art. 83 pkt 5 lit. e", "art. 83 pkt 5 lit. f", "art. 83 pkt 5 lit. g", "art. 83 pkt 5 lit. h", "art. 83 pkt 6", "art. 83 pkt 6 lit. a", "art. 83 pkt 6 lit. b", "art. 83 pkt 6 lit. c", "art. 83 pkt 6 lit. d", "art. 83 pkt 6 lit. e", "art. 83 pkt 7", "art. 83 pkt 7 lit. a", "art. 83 pkt 7 lit. b", "art. 83 pkt 7 lit. c", "art. 83 ust. 3", "art. 83 ust. 3 pkt 1", "art. 83 ust. 3 pkt 2", "art. 83 ust. 3 pkt 3", "art. 83 ust. 4", "art. 84", "art. 84 ust. 2", "art. 84 ust. 3", "art. 84 ust. 3 pkt 1", "art. 84 ust. 3 pkt 2", "art. 84 ust. 4", "art. 85", "art. 86", "art. 87", "art. 87 ust. 1", "art. 87 ust. 1 pkt 1", "art. 87 ust. 1 pkt 6", "art. 87 ust. 1 pkt 7", "art. 87 ust. 1 pkt 8", "art. 87 ust. 1 pkt 9", "art. 87 ust. 1 pkt 10", "art. 88", "art. 88 ust. 1", "art. 88 ust. 2", "art. 89", "art. 89 ust. 1", "art. 89 ust. 1 pkt 1", "art. 89 ust. 1 pkt 3", "art. 89 ust. 1 pkt 4", "art. 89 ust. 1 pkt 6", "art. 89 ust. 1 pkt 7", "art. 89 ust. 2", "art. 91", "art. 91 pkt 1", "art. 91 pkt 2", "art. 91 pkt 3", "art. 91 pkt 4", "art. 92", "art. 92 pkt 1", "art. 92 pkt 2", "art. 92 pkt 3", "art. 92 pkt 4", "art. 92 pkt 5", "art. 92 pkt 6", "art. 92 pkt 7", "art. 92 pkt 8", "art. 92 pkt 9", "art. 93", "art. 93 ust. 1", "art. 93 ust. 2", "art. 93 ust. 3", "art. 93 ust. 4", "art. 93 ust. 5", "art. 94", "art. 94 ust. 1", "art. 94 ust. 2", "art. 94 ust. 3", "art. 94 ust. 4", "art. 95", "art. 95 ust. 1", "art. 95 ust. 2", "art. 95 ust. 3", "art. 95 ust. 4", "art. 96", "art. 96 ust. 1", "art. 96 ust. 2", "art. 96 ust. 2 pkt 1", "art. 96 ust. 2 pkt 2", "art. 96 ust. 2 pkt 3", "art. 104", "art. 104 ust. 1", "art. 104 ust. 2", "art. 104 ust. 3", "art. 104 ust. 3 pkt 1", "art. 104 ust. 3 pkt 2", "art. 104 ust. 4", "art. 104 ust. 5", "art. 104 ust. 6", "art. 105", "art. 106", "art. 106 ust. 1", "art. 106 ust. 2", "art. 107", "art. 108", "art. 108 ust. 1", "art. 108 ust. 2", "art. 108 ust. 3", "art. 108 ust. 4", "art. 108 ust. 5", "art. 109", "art. 110", "art. 110 ust. 1", "art. 110 ust. 1 pkt 1", "art. 110 ust. 1 pkt 2", "art. 110 ust. 1 pkt 3", "art. 110 ust. 1 pkt 4", "art. 110 ust. 1 pkt 5", "art. 110 ust. 1 pkt 6", "art. 110 ust. 1 pkt 7", "art. 110 ust. 1 pkt 8", "art. 110 ust. 2", "art. 110 ust. 3", "art. 111", "art. 111 pkt 1", "art. 111 pkt 2", "art. 111 pkt 3", "art. 111 pkt 4", "art. 112", "art. 112 pkt 1", "art. 112 pkt 2", "art. 12", "art. 21", "art. 14", "art. 15a", "art. 18 ust. 5a", "art. 18a", "art. 15b", "art. 15b pkt 3", "art. 21 pkt 1", "art. 21 pkt 2", "art. 21 ust. 6", "art. 21a ust. 6", "art. 19 ust. 2", "art. 15b pkt 2", "art. 21b", "art. 21 ust. 3 pkt 2", "art. 21 ust. 3 pkt 1", "art. 64 ust. 1", "art. 27", "art. 27 ust. 4 pkt 2", "art. 60 ust. 1", "art. 27 ust. 4 pkt 3", "art. 26", "art. 75", "art. 19", "art. 21a", "art. 60 ust. 2", "art. 59 ust. 1", "art. 70", "art. 15b pkt 5 lit. d", "art. 15b pkt 2 lit. b", "art. 15b pkt 5 lit. e", "art. 21a ust. 3", "art. 38 ust. 4", "art. 14 ust. 2"]
  units := [⟨0, .art⟩, ⟨1, .ust⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .pkt⟩, ⟨13, .ust⟩, ⟨14, .art⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .pkt⟩, ⟨19, .pkt⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .pkt⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .pkt⟩, ⟨34, .pkt⟩, ⟨35, .pkt⟩, ⟨36, .pkt⟩, ⟨37, .pkt⟩, ⟨38, .pkt⟩, ⟨39, .art⟩, ⟨40, .art⟩, ⟨41, .pkt⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .pkt⟩, ⟨45, .pkt⟩, ⟨46, .art⟩, ⟨47, .ust⟩, ⟨48, .ust⟩, ⟨49, .pkt⟩, ⟨50, .pkt⟩, ⟨51, .lit⟩, ⟨52, .lit⟩, ⟨53, .lit⟩, ⟨54, .lit⟩, ⟨55, .art⟩, ⟨56, .art⟩, ⟨57, .ust⟩, ⟨58, .pkt⟩, ⟨59, .lit⟩, ⟨60, .lit⟩, ⟨61, .lit⟩, ⟨62, .pkt⟩, ⟨63, .lit⟩, ⟨64, .lit⟩, ⟨65, .lit⟩, ⟨66, .lit⟩, ⟨67, .pkt⟩, ⟨68, .lit⟩, ⟨69, .lit⟩, ⟨70, .lit⟩, ⟨71, .ust⟩, ⟨72, .pkt⟩, ⟨73, .lit⟩, ⟨74, .lit⟩, ⟨75, .pkt⟩, ⟨76, .lit⟩, ⟨77, .lit⟩, ⟨78, .lit⟩, ⟨79, .lit⟩, ⟨80, .pkt⟩, ⟨81, .lit⟩, ⟨82, .lit⟩, ⟨83, .lit⟩, ⟨84, .ust⟩, ⟨85, .pkt⟩, ⟨86, .lit⟩, ⟨87, .lit⟩, ⟨88, .pkt⟩, ⟨89, .lit⟩, ⟨90, .lit⟩, ⟨91, .lit⟩, ⟨92, .lit⟩, ⟨93, .pkt⟩, ⟨94, .lit⟩, ⟨95, .lit⟩, ⟨96, .lit⟩, ⟨97, .ust⟩, ⟨98, .pkt⟩, ⟨99, .lit⟩, ⟨100, .lit⟩, ⟨101, .lit⟩, ⟨102, .lit⟩, ⟨103, .pkt⟩, ⟨104, .lit⟩, ⟨105, .lit⟩, ⟨106, .lit⟩, ⟨107, .lit⟩, ⟨108, .pkt⟩, ⟨109, .lit⟩, ⟨110, .lit⟩, ⟨111, .lit⟩, ⟨112, .ust⟩, ⟨113, .art⟩, ⟨114, .pkt⟩, ⟨115, .pkt⟩, ⟨116, .lit⟩, ⟨117, .lit⟩, ⟨118, .pkt⟩, ⟨119, .pkt⟩, ⟨120, .pkt⟩, ⟨121, .pkt⟩, ⟨122, .lit⟩, ⟨123, .lit⟩, ⟨124, .pkt⟩, ⟨125, .lit⟩, ⟨126, .lit⟩, ⟨127, .pkt⟩, ⟨128, .pkt⟩, ⟨129, .pkt⟩, ⟨130, .pkt⟩, ⟨131, .pkt⟩, ⟨132, .pkt⟩, ⟨133, .pkt⟩, ⟨134, .art⟩, ⟨135, .ust⟩, ⟨136, .pkt⟩, ⟨137, .lit⟩, ⟨138, .lit⟩, ⟨139, .pkt⟩, ⟨140, .art⟩, ⟨141, .ust⟩, ⟨142, .ust⟩, ⟨143, .ust⟩, ⟨144, .ust⟩, ⟨145, .art⟩, ⟨146, .ust⟩, ⟨147, .ust⟩, ⟨148, .ust⟩, ⟨149, .pkt⟩, ⟨150, .pkt⟩, ⟨151, .pkt⟩, ⟨152, .pkt⟩, ⟨153, .pkt⟩, ⟨154, .ust⟩, ⟨155, .ust⟩, ⟨156, .ust⟩, ⟨157, .pkt⟩, ⟨158, .pkt⟩, ⟨159, .pkt⟩, ⟨160, .art⟩, ⟨161, .ust⟩, ⟨162, .ust⟩, ⟨163, .ust⟩, ⟨164, .art⟩, ⟨165, .pkt⟩, ⟨166, .lit⟩, ⟨167, .lit⟩, ⟨168, .lit⟩, ⟨169, .lit⟩, ⟨170, .lit⟩, ⟨171, .lit⟩, ⟨172, .pkt⟩, ⟨173, .lit⟩, ⟨174, .lit⟩, ⟨175, .lit⟩, ⟨176, .lit⟩, ⟨177, .pkt⟩, ⟨178, .lit⟩, ⟨179, .lit⟩, ⟨180, .lit⟩, ⟨181, .pkt⟩, ⟨182, .lit⟩, ⟨183, .lit⟩, ⟨184, .pkt⟩, ⟨185, .lit⟩, ⟨186, .lit⟩, ⟨187, .lit⟩, ⟨188, .lit⟩, ⟨189, .lit⟩, ⟨190, .ust⟩, ⟨191, .pkt⟩, ⟨192, .pkt⟩, ⟨193, .ust⟩, ⟨194, .ust⟩, ⟨195, .ust⟩, ⟨196, .pkt⟩, ⟨197, .lit⟩, ⟨198, .lit⟩, ⟨199, .lit⟩, ⟨200, .lit⟩, ⟨201, .lit⟩, ⟨202, .pkt⟩, ⟨203, .lit⟩, ⟨204, .lit⟩, ⟨205, .lit⟩, ⟨206, .lit⟩, ⟨207, .pkt⟩, ⟨208, .lit⟩, ⟨209, .lit⟩, ⟨210, .lit⟩, ⟨211, .pkt⟩, ⟨212, .lit⟩, ⟨213, .lit⟩, ⟨214, .pkt⟩, ⟨215, .lit⟩, ⟨216, .lit⟩, ⟨217, .lit⟩, ⟨218, .lit⟩, ⟨219, .lit⟩, ⟨220, .art⟩, ⟨221, .ust⟩, ⟨222, .art⟩, ⟨223, .ust⟩, ⟨224, .ust⟩, ⟨225, .ust⟩, ⟨226, .art⟩, ⟨227, .pkt⟩, ⟨228, .pkt⟩, ⟨229, .ust⟩, ⟨230, .ust⟩, ⟨231, .ust⟩, ⟨232, .ust⟩, ⟨233, .ust⟩, ⟨234, .ust⟩, ⟨235, .art⟩, ⟨236, .ust⟩, ⟨237, .pkt⟩, ⟨238, .pkt⟩, ⟨239, .ust⟩, ⟨240, .pkt⟩, ⟨241, .lit⟩, ⟨242, .lit⟩, ⟨243, .pkt⟩, ⟨244, .ust⟩, ⟨245, .pkt⟩, ⟨246, .pkt⟩, ⟨247, .ust⟩, ⟨248, .ust⟩, ⟨249, .ust⟩, ⟨250, .ust⟩, ⟨251, .ust⟩, ⟨252, .pkt⟩, ⟨253, .pkt⟩, ⟨254, .pkt⟩, ⟨255, .pkt⟩, ⟨256, .art⟩, ⟨257, .ust⟩, ⟨258, .ust⟩, ⟨259, .pkt⟩, ⟨260, .pkt⟩, ⟨261, .pkt⟩, ⟨262, .pkt⟩, ⟨263, .pkt⟩, ⟨264, .pkt⟩, ⟨265, .pkt⟩, ⟨266, .pkt⟩, ⟨267, .lit⟩, ⟨268, .lit⟩, ⟨269, .lit⟩, ⟨270, .pkt⟩, ⟨271, .pkt⟩, ⟨272, .ust⟩, ⟨273, .pkt⟩, ⟨274, .pkt⟩, ⟨275, .ust⟩, ⟨276, .pkt⟩, ⟨277, .pkt⟩, ⟨278, .pkt⟩, ⟨279, .ust⟩, ⟨280, .art⟩, ⟨281, .pkt⟩, ⟨282, .pkt⟩, ⟨283, .art⟩, ⟨284, .art⟩, ⟨285, .art⟩, ⟨286, .art⟩, ⟨287, .art⟩, ⟨288, .art⟩, ⟨289, .art⟩, ⟨290, .art⟩, ⟨291, .ust⟩, ⟨292, .art⟩, ⟨293, .art⟩, ⟨294, .ust⟩, ⟨295, .pkt⟩, ⟨296, .pkt⟩, ⟨297, .pkt⟩, ⟨298, .pkt⟩, ⟨299, .ust⟩, ⟨300, .ust⟩, ⟨301, .pkt⟩, ⟨302, .pkt⟩, ⟨303, .pkt⟩, ⟨304, .pkt⟩, ⟨305, .pkt⟩, ⟨306, .pkt⟩, ⟨307, .pkt⟩, ⟨308, .pkt⟩, ⟨309, .ust⟩, ⟨310, .art⟩, ⟨311, .art⟩, ⟨312, .art⟩, ⟨313, .ust⟩, ⟨314, .pkt⟩, ⟨315, .ust⟩, ⟨316, .pkt⟩, ⟨317, .pkt⟩, ⟨318, .pkt⟩, ⟨319, .pkt⟩, ⟨320, .art⟩, ⟨321, .ust⟩, ⟨322, .pkt⟩, ⟨323, .lit⟩, ⟨324, .ust⟩, ⟨325, .pkt⟩, ⟨326, .lit⟩, ⟨327, .ust⟩, ⟨328, .ust⟩, ⟨329, .ust⟩, ⟨330, .art⟩, ⟨331, .ust⟩, ⟨332, .ust⟩, ⟨333, .ust⟩, ⟨334, .art⟩, ⟨335, .ust⟩, ⟨336, .ust⟩, ⟨337, .ust⟩, ⟨338, .ust⟩, ⟨339, .art⟩, ⟨340, .ust⟩, ⟨341, .ust⟩, ⟨342, .art⟩, ⟨343, .ust⟩, ⟨344, .pkt⟩, ⟨345, .pkt⟩, ⟨346, .art⟩, ⟨347, .ust⟩, ⟨348, .art⟩, ⟨349, .art⟩, ⟨350, .ust⟩, ⟨351, .ust⟩, ⟨352, .ust⟩, ⟨353, .pkt⟩, ⟨354, .pkt⟩, ⟨355, .pkt⟩, ⟨356, .pkt⟩, ⟨357, .lit⟩, ⟨358, .lit⟩, ⟨359, .pkt⟩, ⟨360, .pkt⟩, ⟨361, .pkt⟩, ⟨362, .pkt⟩, ⟨363, .pkt⟩, ⟨364, .ust⟩, ⟨365, .pkt⟩, ⟨366, .pkt⟩, ⟨367, .pkt⟩, ⟨368, .ust⟩, ⟨369, .ust⟩, ⟨370, .art⟩, ⟨371, .ust⟩, ⟨372, .ust⟩, ⟨373, .pkt⟩, ⟨374, .pkt⟩, ⟨375, .art⟩, ⟨376, .pkt⟩, ⟨377, .pkt⟩, ⟨378, .ust⟩, ⟨379, .ust⟩, ⟨380, .art⟩, ⟨381, .ust⟩, ⟨382, .art⟩, ⟨383, .ust⟩, ⟨384, .ust⟩, ⟨385, .pkt⟩, ⟨386, .pkt⟩, ⟨387, .pkt⟩, ⟨388, .pkt⟩, ⟨389, .ust⟩, ⟨390, .pkt⟩, ⟨391, .pkt⟩, ⟨392, .art⟩, ⟨393, .ust⟩, ⟨394, .pkt⟩, ⟨395, .lit⟩, ⟨396, .lit⟩, ⟨397, .lit⟩, ⟨398, .lit⟩, ⟨399, .lit⟩, ⟨400, .lit⟩, ⟨401, .pkt⟩, ⟨402, .pkt⟩, ⟨403, .ust⟩, ⟨404, .pkt⟩, ⟨405, .pkt⟩, ⟨406, .lit⟩, ⟨407, .lit⟩, ⟨408, .pkt⟩, ⟨409, .ust⟩, ⟨410, .ust⟩, ⟨411, .ust⟩, ⟨412, .art⟩, ⟨413, .ust⟩, ⟨414, .ust⟩, ⟨415, .ust⟩, ⟨416, .art⟩, ⟨417, .ust⟩, ⟨418, .ust⟩, ⟨419, .ust⟩, ⟨420, .ust⟩, ⟨421, .ust⟩, ⟨422, .ust⟩, ⟨423, .art⟩, ⟨424, .ust⟩, ⟨425, .ust⟩, ⟨426, .pkt⟩, ⟨427, .pkt⟩, ⟨428, .ust⟩, ⟨429, .art⟩, ⟨430, .ust⟩, ⟨431, .ust⟩, ⟨432, .ust⟩, ⟨433, .art⟩, ⟨434, .ust⟩, ⟨435, .pkt⟩, ⟨436, .pkt⟩, ⟨437, .art⟩, ⟨438, .ust⟩, ⟨439, .ust⟩, ⟨440, .ust⟩, ⟨441, .pkt⟩, ⟨442, .pkt⟩, ⟨443, .pkt⟩, ⟨444, .ust⟩, ⟨445, .art⟩, ⟨446, .ust⟩, ⟨447, .ust⟩, ⟨448, .ust⟩, ⟨449, .pkt⟩, ⟨450, .pkt⟩, ⟨451, .pkt⟩, ⟨452, .ust⟩, ⟨453, .art⟩, ⟨454, .ust⟩, ⟨455, .pkt⟩, ⟨456, .pkt⟩, ⟨457, .pkt⟩, ⟨458, .ust⟩, ⟨459, .art⟩, ⟨460, .ust⟩, ⟨461, .pkt⟩, ⟨462, .pkt⟩, ⟨463, .pkt⟩, ⟨464, .ust⟩, ⟨465, .art⟩, ⟨466, .pkt⟩, ⟨467, .pkt⟩, ⟨468, .art⟩, ⟨469, .pkt⟩, ⟨470, .pkt⟩, ⟨471, .pkt⟩, ⟨472, .pkt⟩, ⟨473, .art⟩, ⟨474, .ust⟩, ⟨475, .ust⟩, ⟨476, .pkt⟩, ⟨477, .pkt⟩, ⟨478, .pkt⟩, ⟨479, .pkt⟩, ⟨480, .ust⟩, ⟨481, .art⟩, ⟨482, .ust⟩, ⟨483, .pkt⟩, ⟨484, .pkt⟩, ⟨485, .lit⟩, ⟨486, .ust⟩, ⟨487, .art⟩, ⟨488, .ust⟩, ⟨489, .pkt⟩, ⟨490, .pkt⟩, ⟨491, .pkt⟩, ⟨492, .ust⟩, ⟨493, .art⟩, ⟨494, .ust⟩, ⟨495, .pkt⟩, ⟨496, .pkt⟩, ⟨497, .ust⟩, ⟨498, .art⟩, ⟨499, .ust⟩, ⟨500, .ust⟩, ⟨501, .art⟩, ⟨502, .ust⟩, ⟨503, .pkt⟩, ⟨504, .pkt⟩, ⟨505, .pkt⟩, ⟨506, .ust⟩, ⟨507, .ust⟩, ⟨508, .ust⟩, ⟨509, .art⟩, ⟨510, .ust⟩, ⟨511, .ust⟩, ⟨512, .pkt⟩, ⟨513, .pkt⟩, ⟨514, .ust⟩, ⟨515, .pkt⟩, ⟨516, .pkt⟩, ⟨517, .pkt⟩, ⟨518, .pkt⟩, ⟨519, .pkt⟩, ⟨520, .ust⟩, ⟨521, .art⟩, ⟨522, .ust⟩, ⟨523, .art⟩, ⟨524, .ust⟩, ⟨525, .pkt⟩, ⟨526, .pkt⟩, ⟨527, .ust⟩, ⟨528, .art⟩, ⟨529, .ust⟩, ⟨530, .ust⟩, ⟨531, .ust⟩, ⟨532, .ust⟩, ⟨533, .ust⟩, ⟨534, .ust⟩, ⟨535, .ust⟩, ⟨536, .ust⟩, ⟨537, .ust⟩, ⟨538, .ust⟩, ⟨539, .pkt⟩, ⟨540, .pkt⟩, ⟨541, .pkt⟩, ⟨542, .pkt⟩, ⟨543, .pkt⟩, ⟨544, .pkt⟩, ⟨545, .pkt⟩, ⟨546, .pkt⟩, ⟨547, .pkt⟩, ⟨548, .pkt⟩, ⟨549, .ust⟩, ⟨550, .ust⟩, ⟨551, .ust⟩, ⟨552, .ust⟩, ⟨553, .ust⟩, ⟨554, .ust⟩, ⟨555, .art⟩, ⟨556, .ust⟩, ⟨557, .ust⟩, ⟨558, .pkt⟩, ⟨559, .pkt⟩, ⟨560, .pkt⟩, ⟨561, .ust⟩, ⟨562, .ust⟩, ⟨563, .ust⟩, ⟨564, .art⟩, ⟨565, .art⟩, ⟨566, .ust⟩, ⟨567, .ust⟩, ⟨568, .ust⟩, ⟨569, .art⟩, ⟨570, .pkt⟩, ⟨571, .pkt⟩, ⟨572, .lit⟩, ⟨573, .lit⟩, ⟨574, .art⟩, ⟨575, .pkt⟩, ⟨576, .lit⟩, ⟨577, .lit⟩, ⟨578, .lit⟩, ⟨579, .lit⟩, ⟨580, .lit⟩, ⟨581, .pkt⟩, ⟨582, .lit⟩, ⟨583, .lit⟩, ⟨584, .lit⟩, ⟨585, .lit⟩, ⟨586, .pkt⟩, ⟨587, .pkt⟩, ⟨588, .lit⟩, ⟨589, .lit⟩, ⟨590, .lit⟩, ⟨591, .pkt⟩, ⟨592, .lit⟩, ⟨593, .lit⟩, ⟨594, .lit⟩, ⟨595, .lit⟩, ⟨596, .lit⟩, ⟨597, .lit⟩, ⟨598, .lit⟩, ⟨599, .lit⟩, ⟨600, .pkt⟩, ⟨601, .lit⟩, ⟨602, .lit⟩, ⟨603, .lit⟩, ⟨604, .lit⟩, ⟨605, .lit⟩, ⟨606, .pkt⟩, ⟨607, .lit⟩, ⟨608, .lit⟩, ⟨609, .lit⟩, ⟨610, .ust⟩, ⟨611, .pkt⟩, ⟨612, .pkt⟩, ⟨613, .pkt⟩, ⟨614, .ust⟩, ⟨615, .art⟩, ⟨616, .ust⟩, ⟨617, .ust⟩, ⟨618, .pkt⟩, ⟨619, .pkt⟩, ⟨620, .ust⟩, ⟨621, .art⟩, ⟨622, .art⟩, ⟨623, .art⟩, ⟨624, .ust⟩, ⟨625, .pkt⟩, ⟨626, .pkt⟩, ⟨627, .pkt⟩, ⟨628, .pkt⟩, ⟨629, .pkt⟩, ⟨630, .pkt⟩, ⟨631, .art⟩, ⟨632, .ust⟩, ⟨633, .ust⟩, ⟨634, .art⟩, ⟨635, .ust⟩, ⟨636, .pkt⟩, ⟨637, .pkt⟩, ⟨638, .pkt⟩, ⟨639, .pkt⟩, ⟨640, .pkt⟩, ⟨641, .ust⟩, ⟨642, .art⟩, ⟨643, .pkt⟩, ⟨644, .pkt⟩, ⟨645, .pkt⟩, ⟨646, .pkt⟩, ⟨647, .art⟩, ⟨648, .pkt⟩, ⟨649, .pkt⟩, ⟨650, .pkt⟩, ⟨651, .pkt⟩, ⟨652, .pkt⟩, ⟨653, .pkt⟩, ⟨654, .pkt⟩, ⟨655, .pkt⟩, ⟨656, .pkt⟩, ⟨657, .art⟩, ⟨658, .ust⟩, ⟨659, .ust⟩, ⟨660, .ust⟩, ⟨661, .ust⟩, ⟨662, .ust⟩, ⟨663, .art⟩, ⟨664, .ust⟩, ⟨665, .ust⟩, ⟨666, .ust⟩, ⟨667, .ust⟩, ⟨668, .art⟩, ⟨669, .ust⟩, ⟨670, .ust⟩, ⟨671, .ust⟩, ⟨672, .ust⟩, ⟨673, .art⟩, ⟨674, .ust⟩, ⟨675, .ust⟩, ⟨676, .pkt⟩, ⟨677, .pkt⟩, ⟨678, .pkt⟩, ⟨679, .art⟩, ⟨680, .ust⟩, ⟨681, .ust⟩, ⟨682, .ust⟩, ⟨683, .pkt⟩, ⟨684, .pkt⟩, ⟨685, .ust⟩, ⟨686, .ust⟩, ⟨687, .ust⟩, ⟨688, .art⟩, ⟨689, .art⟩, ⟨690, .ust⟩, ⟨691, .ust⟩, ⟨692, .art⟩, ⟨693, .art⟩, ⟨694, .ust⟩, ⟨695, .ust⟩, ⟨696, .ust⟩, ⟨697, .ust⟩, ⟨698, .ust⟩, ⟨699, .art⟩, ⟨700, .art⟩, ⟨701, .ust⟩, ⟨702, .pkt⟩, ⟨703, .pkt⟩, ⟨704, .pkt⟩, ⟨705, .pkt⟩, ⟨706, .pkt⟩, ⟨707, .pkt⟩, ⟨708, .pkt⟩, ⟨709, .pkt⟩, ⟨710, .ust⟩, ⟨711, .ust⟩, ⟨712, .art⟩, ⟨713, .pkt⟩, ⟨714, .pkt⟩, ⟨715, .pkt⟩, ⟨716, .pkt⟩, ⟨717, .art⟩, ⟨718, .pkt⟩, ⟨719, .pkt⟩]
  refs := [⟨291, 14⟩, ⟨718, 56⟩, ⟨146, 97⟩, ⟨151, 97⟩, ⟨153, 97⟩, ⟨610, 130⟩, ⟨711, 130⟩, ⟨182, 136⟩, ⟨212, 136⟩, ⟨245, 136⟩, ⟨688, 136⟩, ⟨719, 140⟩, ⟨360, 144⟩, ⟨672, 147⟩, ⟨24, 160⟩, ⟨614, 161⟩, ⟨620, 161⟩, ⟨227, 164⟩, ⟨292, 164⟩, ⟨311, 164⟩, ⟨253, 202⟩, ⟨582, 204⟩, ⟨583, 204⟩, ⟨584, 204⟩, ⟨232, 207⟩, ⟨579, 218⟩, ⟨598, 219⟩, ⟨227, 220⟩, ⟨228, 220⟩, ⟨292, 220⟩, ⟨311, 220⟩, ⟨292, 222⟩, ⟨311, 222⟩, ⟨192, 223⟩, ⟨219, 223⟩, ⟨227, 223⟩, ⟨228, 223⟩, ⟨688, 223⟩, ⟨292, 226⟩, ⟨311, 226⟩, ⟨253, 229⟩, ⟨257, 232⟩, ⟨311, 235⟩, ⟨292, 256⟩, ⟨311, 256⟩, ⟨292, 280⟩, ⟨311, 280⟩, ⟨292, 283⟩, ⟨311, 283⟩, ⟨687, 283⟩, ⟨687, 284⟩, ⟨687, 285⟩, ⟨687, 286⟩, ⟨687, 287⟩, ⟨687, 288⟩, ⟨292, 290⟩, ⟨311, 290⟩, ⟨24, 292⟩, ⟨688, 292⟩, ⟨24, 293⟩, ⟨682, 294⟩, ⟨686, 294⟩, ⟨620, 309⟩, ⟨686, 310⟩, ⟨24, 311⟩, ⟨311, 312⟩, ⟨23, 313⟩, ⟨270, 313⟩, ⟨340, 313⟩, ⟨433, 313⟩, ⟨590, 313⟩, ⟨321, 315⟩, ⟨322, 315⟩, ⟨323, 315⟩, ⟨331, 315⟩, ⟨334, 315⟩, ⟨335, 315⟩, ⟨466, 315⟩, ⟨475, 315⟩, ⟨484, 315⟩, ⟨486, 315⟩, ⟨504, 315⟩, ⟨522, 315⟩, ⟨522, 315⟩, ⟨558, 315⟩, ⟨572, 315⟩, ⟨625, 315⟩, ⟨692, 315⟩, ⟨511, 317⟩, ⟨311, 320⟩, ⟨334, 320⟩, ⟨311, 330⟩, ⟨326, 331⟩, ⟨334, 331⟩, ⟨311, 334⟩, ⟨311, 339⟩, ⟨311, 342⟩, ⟨311, 346⟩, ⟨292, 348⟩, ⟨311, 348⟩, ⟨292, 349⟩, ⟨311, 349⟩, ⟨348, 349⟩, ⟨367, 351⟩, ⟨369, 364⟩, ⟨292, 370⟩, ⟨311, 370⟩, ⟨311, 375⟩, ⟨311, 380⟩, ⟨311, 382⟩, ⟨393, 384⟩, ⟨413, 384⟩, ⟨417, 384⟩, ⟨424, 384⟩, ⟨572, 384⟩, ⟨625, 384⟩, ⟨692, 384⟩, ⟨495, 385⟩, ⟨505, 385⟩, ⟨311, 392⟩, ⟨418, 392⟩, ⟨607, 395⟩, ⟨311, 412⟩, ⟨408, 413⟩, ⟨418, 413⟩, ⟨311, 416⟩, ⟨311, 423⟩, ⟨441, 424⟩, ⟨677, 424⟩, ⟨311, 429⟩, ⟨311, 433⟩, ⟨311, 437⟩, ⟨719, 437⟩, ⟨615, 439⟩, ⟨620, 439⟩, ⟨292, 445⟩, ⟨311, 445⟩, ⟨292, 453⟩, ⟨311, 453⟩, ⟨469, 454⟩, ⟨573, 454⟩, ⟨630, 454⟩, ⟨292, 459⟩, ⟨311, 459⟩, ⟨470, 460⟩, ⟨345, 461⟩, ⟨292, 465⟩, ⟨311, 465⟩, ⟨385, 465⟩, ⟨401, 465⟩, ⟨474, 465⟩, ⟨468, 466⟩, ⟨482, 466⟩, ⟨292, 468⟩, ⟨311, 468⟩, ⟨292, 473⟩, ⟨311, 473⟩, ⟨268, 474⟩, ⟨517, 474⟩, ⟨573, 474⟩, ⟨630, 474⟩, ⟨292, 481⟩, ⟨311, 481⟩, ⟨292, 487⟩, ⟨311, 487⟩, ⟨573, 488⟩, ⟨630, 488⟩, ⟨311, 493⟩, ⟨311, 498⟩, ⟨504, 499⟩, ⟨311, 501⟩, ⟨615, 508⟩, ⟨620, 508⟩, ⟨292, 509⟩, ⟨311, 509⟩, ⟨269, 510⟩, ⟨471, 510⟩, ⟨573, 510⟩, ⟨630, 510⟩, ⟨292, 521⟩, ⟨311, 521⟩, ⟨472, 521⟩, ⟨519, 521⟩, ⟨292, 523⟩, ⟨311, 523⟩, ⟨556, 527⟩, ⟨560, 527⟩, ⟨292, 528⟩, ⟨311, 528⟩, ⟨556, 528⟩, ⟨560, 528⟩, ⟨292, 555⟩, ⟨311, 555⟩, ⟨615, 562⟩, ⟨620, 562⟩, ⟨311, 564⟩, ⟨618, 611⟩, ⟨619, 611⟩, ⟨619, 613⟩, ⟨620, 614⟩, ⟨719, 614⟩, ⟨718, 621⟩, ⟨632, 624⟩, ⟨633, 624⟩, ⟨671, 647⟩, ⟨695, 647⟩, ⟨658, 648⟩, ⟨660, 648⟩, ⟨661, 648⟩, ⟨662, 648⟩, ⟨658, 656⟩, ⟨658, 656⟩, ⟨696, 659⟩, ⟨698, 667⟩, ⟨719, 700⟩]
  repealed := [27, 398]
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 13, 15, 16, 17, 18, 20, 23, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 63, 64, 65, 66, 67, 68, 69, 71, 72, 73, 74, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 91, 92, 93, 94, 95, 96, 104, 105, 106, 107, 108, 109, 110, 111, 112]
  gaps := [(11, 13), (13, 15), (18, 20), (20, 23), (23, 28), (60, 63), (69, 71), (74, 76), (89, 91), (96, 104)]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214, 215, 216, 217, 218, 219, 220, 221, 222, 223, 224, 225, 226, 227, 228, 229, 230, 231, 232, 233, 234, 235, 236, 237, 238, 239, 240, 241, 242, 243, 244, 245, 246, 247, 248, 249, 250, 251, 252, 253, 254, 255, 256, 257, 258, 259, 260, 261, 262, 263, 264, 265, 266, 267, 268, 269, 270, 271, 272, 273, 274, 275, 276, 277, 278, 279, 280, 281, 282, 283, 284, 285, 286, 287, 288, 289, 290, 291, 292, 293, 294, 295, 296, 297, 298, 299, 300, 301, 302, 303, 304, 305, 306, 307, 308, 309, 310, 311, 312, 313, 314, 315, 316, 317, 318, 319, 320, 321, 322, 323, 324, 325, 326, 327, 328, 329, 330, 331, 332, 333, 334, 335, 336, 337, 338, 339, 340, 341, 342, 343, 344, 345, 346, 347, 348, 349, 350, 351, 352, 353, 354, 355, 356, 357, 358, 359, 360, 361, 362, 363, 364, 365, 366, 367, 368, 369, 370, 371, 372, 373, 374, 375, 376, 377, 378, 379, 380, 381, 382, 383, 384, 385, 386, 387, 388, 389, 390, 391, 392, 393, 394, 395, 396, 397, 398, 399, 400, 401, 402, 403, 404, 405, 406, 407, 408, 409, 410, 411, 412, 413, 414, 415, 416, 417, 418, 419, 420, 421, 422, 423, 424, 425, 426, 427, 428, 429, 430, 431, 432, 433, 434, 435, 436, 437, 438, 439, 440, 441, 442, 443, 444, 445, 446, 447, 448, 449, 450, 451, 452, 453, 454, 455, 456, 457, 458, 459, 460, 461, 462, 463, 464, 465, 466, 467, 468, 469, 470, 471, 472, 473, 474, 475, 476, 477, 478, 479, 480, 481, 482, 483, 484, 485, 486, 487, 488, 489, 490, 491, 492, 493, 494, 495, 496, 497, 498, 499, 500, 501, 502, 503, 504, 505, 506, 507, 508, 509, 510, 511, 512, 513, 514, 515, 516, 517, 518, 519, 520, 521, 522, 523, 524, 525, 526, 527, 528, 529, 530, 531, 532, 533, 534, 535, 536, 537, 538, 539, 540, 541, 542, 543, 544, 545, 546, 547, 548, 549, 550, 551, 552, 553, 554, 555, 556, 557, 558, 559, 560, 561, 562, 563, 564, 565, 566, 567, 568, 569, 570, 571, 572, 573, 574, 575, 576, 577, 578, 579, 580, 581, 582, 583, 584, 585, 586, 587, 588, 589, 590, 591, 592, 593, 594, 595, 596, 597, 598, 599, 600, 601, 602, 603, 604, 605, 606, 607, 608, 609, 610, 611, 612, 613, 614, 615, 616, 617, 618, 619, 620, 621, 622, 623, 624, 625, 626, 627, 628, 629, 630, 631, 632, 633, 634, 635, 636, 637, 638, 639, 640, 641, 642, 643, 644, 645, 646, 647, 648, 649, 650, 651, 652, 653, 654, 655, 656, 657, 658, 659, 660, 661, 662, 663, 664, 665, 666, 667, 668, 669, 670, 671, 672, 673, 674, 675, 676, 677, 678, 679, 680, 681, 682, 683, 684, 685, 686, 687, 688, 689, 690, 691, 692, 693, 694, 695, 696, 697, 698, 699, 700, 701, 702, 703, 704, 705, 706, 707, 708, 709, 710, 711, 712, 713, 714, 715, 716, 717, 718, 719]

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := [⟨24, 720⟩, ⟨162, 721⟩, ⟨251, 721⟩, ⟨251, 721⟩, ⟨252, 721⟩, ⟨253, 721⟩, ⟨253, 721⟩, ⟨254, 721⟩, ⟨255, 721⟩, ⟨272, 721⟩, ⟨273, 721⟩, ⟨274, 721⟩, ⟨292, 721⟩, ⟨299, 721⟩, ⟨683, 721⟩, ⟨164, 722⟩, ⟨165, 722⟩, ⟨171, 722⟩, ⟨220, 722⟩, ⟨223, 722⟩, ⟨226, 722⟩, ⟨227, 722⟩, ⟨229, 722⟩, ⟨230, 722⟩, ⟨231, 722⟩, ⟨231, 722⟩, ⟨232, 722⟩, ⟨234, 722⟩, ⟨234, 722⟩, ⟨247, 722⟩, ⟨253, 722⟩, ⟨253, 722⟩, ⟨253, 722⟩, ⟨253, 722⟩, ⟨253, 722⟩, ⟨253, 722⟩, ⟨254, 722⟩, ⟨255, 722⟩, ⟨256, 722⟩, ⟨257, 722⟩, ⟨291, 722⟩, ⟨331, 722⟩, ⟨572, 722⟩, ⟨596, 722⟩, ⟨625, 722⟩, ⟨625, 722⟩, ⟨625, 722⟩, ⟨625, 722⟩, ⟨636, 722⟩, ⟨692, 722⟩, ⟨195, 723⟩, ⟨196, 723⟩, ⟨201, 723⟩, ⟨220, 723⟩, ⟨223, 723⟩, ⟨226, 723⟩, ⟨228, 723⟩, ⟨229, 723⟩, ⟨230, 723⟩, ⟨231, 723⟩, ⟨231, 723⟩, ⟨232, 723⟩, ⟨234, 723⟩, ⟨247, 723⟩, ⟨253, 723⟩, ⟨253, 723⟩, ⟨253, 723⟩, ⟨253, 723⟩, ⟨253, 723⟩, ⟨253, 723⟩, ⟨254, 723⟩, ⟨255, 723⟩, ⟨256, 723⟩, ⟨257, 723⟩, ⟨291, 723⟩, ⟨316, 723⟩, ⟨331, 723⟩, ⟨375, 723⟩, ⟨572, 723⟩, ⟨596, 723⟩, ⟨625, 723⟩, ⟨625, 723⟩, ⟨625, 723⟩, ⟨625, 723⟩, ⟨636, 723⟩, ⟨223, 724⟩, ⟨223, 725⟩, ⟨228, 726⟩, ⟨232, 727⟩, ⟨251, 728⟩, ⟨251, 728⟩, ⟨251, 729⟩, ⟨251, 729⟩, ⟨253, 729⟩, ⟨251, 730⟩, ⟨251, 730⟩, ⟨252, 731⟩, ⟨253, 731⟩, ⟨253, 732⟩, ⟨253, 732⟩, ⟨253, 732⟩, ⟨253, 733⟩, ⟨253, 734⟩, ⟨256, 734⟩, ⟨260, 735⟩, ⟨261, 736⟩, ⟨267, 737⟩, ⟨516, 737⟩, ⟨271, 738⟩, ⟨291, 738⟩, ⟨595, 738⟩, ⟨280, 739⟩, ⟨625, 739⟩, ⟨283, 740⟩, ⟨497, 740⟩, ⟨503, 740⟩, ⟨507, 740⟩, ⟨522, 740⟩, ⟨563, 740⟩, ⟨283, 741⟩, ⟨283, 741⟩, ⟨625, 741⟩, ⟨687, 741⟩, ⟨292, 742⟩, ⟨314, 742⟩, ⟨292, 743⟩, ⟨292, 744⟩, ⟨299, 745⟩, ⟨491, 746⟩, ⟨497, 747⟩, ⟨507, 747⟩, ⟨504, 748⟩, ⟨579, 749⟩, ⟨582, 750⟩, ⟨583, 750⟩, ⟨584, 750⟩, ⟨598, 751⟩, ⟨646, 752⟩, ⟨685, 753⟩, ⟨692, 754⟩]
-- usterka: art. 2 pkt 12 -> art. 12
-- usterka: art. 13 ust. 2 -> art. 21
-- usterka: art. 20 ust. 8 -> art. 21 ust. 1
-- usterka: art. 20 ust. 8 -> art. 21 ust. 1
-- usterka: art. 20 ust. 8 pkt 1 -> art. 21 ust. 1
-- usterka: art. 20 ust. 8 pkt 2 -> art. 21 ust. 1
-- usterka: art. 20 ust. 8 pkt 2 -> art. 21 ust. 1
-- usterka: art. 20 ust. 8 pkt 3 -> art. 21 ust. 1
-- usterka: art. 20 ust. 8 pkt 4 -> art. 21 ust. 1
-- usterka: art. 23 ust. 3 -> art. 21
-- usterka: art. 23 ust. 3 pkt 1 -> art. 21 ust. 1
-- usterka: art. 23 ust. 3 pkt 2 -> art. 21 ust. 1
-- usterka: art. 37 -> art. 21
-- usterka: art. 38 ust. 2 -> art. 21
-- usterka: art. 104 ust. 3 pkt 1 -> art. 21
-- usterka: art. 15 -> art. 14
-- usterka: art. 15 pkt 1 -> art. 14
-- usterka: art. 15 pkt 1 lit. f -> art. 14
-- usterka: art. 16 -> art. 14
-- usterka: art. 17 ust. 1 -> art. 14
-- usterka: art. 18 -> art. 14
-- usterka: art. 18 pkt 1 -> art. 14
-- usterka: art. 18 ust. 3 -> art. 14
-- usterka: art. 18 ust. 4 -> art. 14
-- usterka: art. 18 ust. 5 -> art. 14
-- usterka: art. 18 ust. 5 -> art. 14
-- usterka: art. 18 ust. 6 -> art. 14
-- usterka: art. 18 ust. 2 -> art. 14
-- usterka: art. 18 ust. 2 -> art. 14
-- usterka: art. 20 ust. 4 -> art. 14
-- usterka: art. 20 ust. 8 pkt 2 -> art. 14
-- usterka: art. 20 ust. 8 pkt 2 -> art. 14
-- usterka: art. 20 ust. 8 pkt 2 -> art. 14
-- usterka: art. 20 ust. 8 pkt 2 -> art. 14
-- usterka: art. 20 ust. 8 pkt 2 -> art. 14
-- usterka: art. 20 ust. 8 pkt 2 -> art. 14
-- usterka: art. 20 ust. 8 pkt 3 -> art. 14
-- usterka: art. 20 ust. 8 pkt 4 -> art. 14
-- usterka: art. 23 -> art. 14
-- usterka: art. 23 ust. 2 -> art. 14
-- usterka: art. 36 ust. 1 -> art. 14
-- usterka: art. 43 ust. 1 -> art. 14
-- usterka: art. 82a pkt 2 lit. a -> art. 14
-- usterka: art. 83 pkt 5 lit. e -> art. 14
-- usterka: art. 87 ust. 1 pkt 1 -> art. 14
-- usterka: art. 87 ust. 1 pkt 1 -> art. 14
-- usterka: art. 87 ust. 1 pkt 1 -> art. 14
-- usterka: art. 87 ust. 1 pkt 1 -> art. 14
-- usterka: art. 89 ust. 1 pkt 1 -> art. 14
-- usterka: art. 107 -> art. 14 ust. 1
-- usterka: art. 15 ust. 1 -> art. 15a
-- usterka: art. 15 ust. 1 pkt 1 -> art. 15a
-- usterka: art. 15 ust. 1 pkt 1 lit. e -> art. 15a
-- usterka: art. 16 -> art. 15a
-- usterka: art. 17 ust. 1 -> art. 15a
-- usterka: art. 18 -> art. 15a
-- usterka: art. 18 pkt 2 -> art. 15a
-- usterka: art. 18 ust. 3 -> art. 15a
-- usterka: art. 18 ust. 4 -> art. 15a
-- usterka: art. 18 ust. 5 -> art. 15a
-- usterka: art. 18 ust. 5 -> art. 15a
-- usterka: art. 18 ust. 6 -> art. 15a
-- usterka: art. 18 ust. 2 -> art. 15a
-- usterka: art. 20 ust. 4 -> art. 15a
-- usterka: art. 20 ust. 8 pkt 2 -> art. 15a
-- usterka: art. 20 ust. 8 pkt 2 -> art. 15a
-- usterka: art. 20 ust. 8 pkt 2 -> art. 15a
-- usterka: art. 20 ust. 8 pkt 2 -> art. 15a
-- usterka: art. 20 ust. 8 pkt 2 -> art. 15a
-- usterka: art. 20 ust. 8 pkt 2 -> art. 15a
-- usterka: art. 20 ust. 8 pkt 3 -> art. 15a
-- usterka: art. 20 ust. 8 pkt 4 -> art. 15a
-- usterka: art. 23 -> art. 15a
-- usterka: art. 23 ust. 2 -> art. 15a
-- usterka: art. 36 ust. 1 -> art. 15a
-- usterka: art. 41 ust. 2 pkt 4 -> art. 15a
-- usterka: art. 43 ust. 1 -> art. 15a
-- usterka: art. 51 -> art. 15a
-- usterka: art. 82a pkt 2 lit. a -> art. 15a
-- usterka: art. 83 pkt 5 lit. e -> art. 15a
-- usterka: art. 87 ust. 1 pkt 1 -> art. 15a
-- usterka: art. 87 ust. 1 pkt 1 -> art. 15a
-- usterka: art. 87 ust. 1 pkt 1 -> art. 15a
-- usterka: art. 87 ust. 1 pkt 1 -> art. 15a
-- usterka: art. 89 ust. 1 pkt 1 -> art. 15a
-- usterka: art. 17 ust. 1 -> art. 18 ust. 5a
-- usterka: art. 17 ust. 1 -> art. 18a
-- usterka: art. 18 pkt 2 -> art. 15b
-- usterka: art. 18 ust. 6 -> art. 15b ust. 1 pkt 3
-- usterka: art. 20 ust. 8 -> art. 21 ust. 1 pkt 1
-- usterka: art. 20 ust. 8 -> art. 21 ust. 1 pkt 1
-- usterka: art. 20 ust. 8 -> art. 21 ust. 1 pkt 2
-- usterka: art. 20 ust. 8 -> art. 21 ust. 1 pkt 2
-- usterka: art. 20 ust. 8 pkt 2 -> art. 21 ust. 1 pkt 2
-- usterka: art. 20 ust. 8 -> art. 21 ust. 6
-- usterka: art. 20 ust. 8 -> art. 21 ust. 6
-- usterka: art. 20 ust. 8 pkt 1 -> art. 21a ust. 6
-- usterka: art. 20 ust. 8 pkt 2 -> art. 21a ust. 6
-- usterka: art. 20 ust. 8 pkt 2 -> art. 19 ust. 2
-- usterka: art. 20 ust. 8 pkt 2 -> art. 19 ust. 2
-- usterka: art. 20 ust. 8 pkt 2 -> art. 19 ust. 2
-- usterka: art. 20 ust. 8 pkt 2 -> art. 15b ust. 1 pkt 2
-- usterka: art. 20 ust. 8 pkt 2 -> art. 21b ust. 1
-- usterka: art. 23 -> art. 21b ust. 1
-- usterka: art. 23 ust. 1 pkt 2 -> art. 21 ust. 3 pkt 2
-- usterka: art. 23 ust. 1 pkt 3 -> art. 21 ust. 3 pkt 1
-- usterka: art. 23 ust. 1 pkt 8 lit. a -> art. 64 ust. 1
-- usterka: art. 76 ust. 3 pkt 2 -> art. 64 ust. 1
-- usterka: art. 23 ust. 1 pkt 10 -> art. 27 ust. 1
-- usterka: art. 36 ust. 1 -> art. 27 ust. 1
-- usterka: art. 83 pkt 5 lit. d -> art. 27 ust. 1
-- usterka: art. 28 -> art. 27 ust. 4 pkt 2
-- usterka: art. 87 ust. 1 pkt 1 -> art. 27 ust. 4 pkt 2
-- usterka: art. 29 -> art. 60 ust. 1
-- usterka: art. 72 ust. 2 -> art. 60 ust. 1
-- usterka: art. 74 ust. 1 pkt 1 -> art. 60 ust. 1
-- usterka: art. 74 ust. 3 -> art. 60 ust. 1
-- usterka: art. 77 ust. 1 -> art. 60 ust. 1
-- usterka: art. 80 ust. 5 -> art. 60 ust. 1
-- usterka: art. 29 -> art. 27 ust. 4 pkt 3
-- usterka: art. 29 -> art. 27 ust. 4 pkt 3
-- usterka: art. 87 ust. 1 pkt 1 -> art. 27 ust. 4 pkt 3
-- usterka: art. 104 ust. 6 -> art. 27 ust. 4 pkt 3
-- usterka: art. 37 -> art. 26
-- usterka: art. 41 ust. 1 pkt 1 -> art. 26
-- usterka: art. 37 -> art. 75
-- usterka: art. 37 -> art. 19 (z: art. 17-19)
-- usterka: art. 38 ust. 2 -> art. 21a
-- usterka: art. 71 ust. 1 pkt 3 -> art. 60 ust. 2
-- usterka: art. 72 ust. 2 -> art. 59 ust. 1
-- usterka: art. 74 ust. 3 -> art. 59 ust. 1
-- usterka: art. 74 ust. 1 pkt 2 -> art. 70
-- usterka: art. 83 pkt 1 lit. d -> art. 15b ust. 1 pkt 5 lit. d
-- usterka: art. 83 pkt 2 lit. a -> art. 15b ust. 1 pkt 2 lit. b
-- usterka: art. 83 pkt 2 lit. b -> art. 15b ust. 1 pkt 2 lit. b
-- usterka: art. 83 pkt 2 lit. c -> art. 15b ust. 1 pkt 2 lit. b
-- usterka: art. 83 pkt 5 lit. g -> art. 15b ust. 1 pkt 5 lit. e
-- usterka: art. 91 pkt 4 -> art. 21a ust. 3
-- usterka: art. 104 ust. 4 -> art. 38 ust. 4
-- usterka: art. 107 -> art. 14 ust. 2

theorem faults_broken : ∀ r ∈ faults, act.broken r :=
  Act.broken_of_check act faults (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Odesłania do jednostek, które istnieją, ale są uchylone. -/
def deadFaults : List Ref := []

theorem dead_faults : ∀ r ∈ deadFaults, act.deadRef r :=
  Act.deadRef_of_check act deadFaults (by decide +kernel) (by decide +kernel)

/-- Numery główne artykułów, rosnąco (art. 5a i 152^6 nie wchodzą). -/
theorem art_nums_sorted : sortedB act.artNums = true := by decide +kernel

/-- `act.gaps` to dokładnie luki liczone z `act.artNums` (kolejne numery różne o więcej niż 1). -/
theorem gaps_def : gapList act.artNums = act.gaps := by decide +kernel

/-- Każda luka z `act.gaps` jest prawdziwą luką: oba końce są w akcie, a numeru między nimi nie ma. -/
theorem gaps_real : ∀ g ∈ act.gaps, act.gapAt g :=
  Act.gaps_of_check act art_nums_sorted act.gaps gaps_def
-- luka: art. 11 -> art. 13
-- luka: art. 13 -> art. 15
-- luka: art. 18 -> art. 20
-- luka: art. 20 -> art. 23
-- luka: art. 23 -> art. 28
-- luka: art. 60 -> art. 63
-- luka: art. 69 -> art. 71
-- luka: art. 74 -> art. 76
-- luka: art. 89 -> art. 91
-- luka: art. 96 -> art. 104

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) ∧ (∀ g ∈ act.gaps, act.gapAt g) :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults, gaps_real⟩

end PlLaw.Acts.DU_2016_64

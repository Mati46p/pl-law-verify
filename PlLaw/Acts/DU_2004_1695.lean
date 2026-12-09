import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2004/1695: Ustawa z dnia 2 lipca 2004 r. o zmianie ustawy o obrocie z zagranicą towarami, technologiami i usługami o znaczeniu strategicznym dla bezpieczeństwa państwa, a także dla utrzymania międzynarodowego pokoju i bezpieczeństwa oraz o zmianie niektórych ustaw (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_2004_1695
open PlLaw

def act : Act where
  eli := "DU/2004/1695"
  title := "Ustawa z dnia 2 lipca 2004 r. o zmianie ustawy o obrocie z zagranicą towarami, technologiami i usługami o znaczeniu strategicznym dla bezpieczeństwa państwa, a także dla utrzymania międzynarodowego pokoju i bezpieczeństwa oraz o zmianie niektórych ustaw"
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 2", "art. 1 pkt 3", "art. 1 pkt 4", "art. 1 pkt 5", "art. 1 pkt 6", "art. 1 pkt 6 lit. a", "art. 1 pkt 6 lit. b", "art. 1 pkt 6 lit. c", "art. 1 pkt 6 lit. d", "art. 1 pkt 6 lit. e", "art. 1 pkt 6 lit. f", "art. 1 pkt 6 lit. g", "art. 1 pkt 6 lit. h", "art. 1 pkt 7", "art. 1 pkt 8", "art. 1 pkt 8 lit. a", "art. 1 pkt 8 lit. b", "art. 1 pkt 8 lit. c", "art. 1 pkt 9", "art. 1 pkt 9 lit. a", "art. 1 pkt 9 lit. b", "art. 1 pkt 10", "art. 1 pkt 11", "art. 1 pkt 12", "art. 1 pkt 13", "art. 1 pkt 14", "art. 1 pkt 15", "art. 1 pkt 16", "art. 1 pkt 16 lit. a", "art. 1 pkt 16 lit. b", "art. 1 pkt 17", "art. 1 pkt 17 lit. a", "art. 1 pkt 17 lit. b", "art. 1 pkt 18", "art. 1 pkt 19", "art. 1 pkt 20", "art. 1 pkt 20 lit. a", "art. 1 pkt 20 lit. b", "art. 1 pkt 21", "art. 1 pkt 22", "art. 1 pkt 23", "art. 1 pkt 24", "art. 1 pkt 25", "art. 1 pkt 26", "art. 2", "art. 3", "art. 4", "art. 1a", "art. 6", "art. 8", "art. 9", "art. 10", "art. 12", "art. 14", "art. 15 ust. 1", "art. 16", "art. 18", "art. 19 ust. 1", "art. 21", "art. 22", "art. 24", "art. 25 ust. 1", "art. 26 ust. 1", "art. 29", "art. 30", "art. 31 ust. 2", "art. 35", "art. 35a", "art. 36", "art. 37", "art. 37a", "art. 38", "art. 39", "art. 6 ust. 2", "art. 9 ust. 6", "art. 21 ust. 4", "art. 6 ust. 5", "art. 29 ust. 5"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .pkt⟩, ⟨30, .lit⟩, ⟨31, .lit⟩, ⟨32, .pkt⟩, ⟨33, .lit⟩, ⟨34, .lit⟩, ⟨35, .pkt⟩, ⟨36, .pkt⟩, ⟨2, .pkt⟩, ⟨37, .pkt⟩, ⟨38, .lit⟩, ⟨39, .lit⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .pkt⟩, ⟨45, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .lit⟩, ⟨8, .lit⟩, ⟨9, .lit⟩, ⟨10, .lit⟩, ⟨11, .lit⟩, ⟨12, .lit⟩, ⟨13, .lit⟩, ⟨14, .lit⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .lit⟩, ⟨18, .lit⟩, ⟨19, .lit⟩, ⟨20, .pkt⟩, ⟨21, .lit⟩, ⟨22, .lit⟩, ⟨46, .art⟩, ⟨47, .art⟩, ⟨48, .art⟩]
  refs := [⟨4, 0⟩, ⟨5, 46⟩, ⟨6, 47⟩, ⟨46, 0⟩]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := by decide +kernel

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48]

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := [⟨4, 49⟩, ⟨15, 50⟩, ⟨15, 51⟩, ⟨16, 52⟩, ⟨20, 53⟩, ⟨23, 54⟩, ⟨23, 55⟩, ⟨24, 56⟩, ⟨25, 57⟩, ⟨25, 58⟩, ⟨26, 59⟩, ⟨27, 60⟩, ⟨29, 61⟩, ⟨32, 62⟩, ⟨35, 63⟩, ⟨36, 64⟩, ⟨37, 65⟩, ⟨40, 66⟩, ⟨41, 67⟩, ⟨42, 68⟩, ⟨42, 69⟩, ⟨43, 70⟩, ⟨43, 71⟩, ⟨44, 71⟩, ⟨44, 72⟩, ⟨45, 73⟩, ⟨45, 74⟩, ⟨46, 75⟩, ⟨46, 76⟩, ⟨46, 77⟩, ⟨46, 78⟩, ⟨46, 76⟩, ⟨46, 77⟩, ⟨46, 79⟩]
-- usterka: art. 1 pkt 4 -> art. 1a
-- usterka: art. 1 pkt 7 -> art. 6
-- usterka: art. 1 pkt 7 -> art. 8 (z: art. 6-8)
-- usterka: art. 1 pkt 8 -> art. 9
-- usterka: art. 1 pkt 9 -> art. 10
-- usterka: art. 1 pkt 10 -> art. 12
-- usterka: art. 1 pkt 10 -> art. 14 (z: art. 12-14)
-- usterka: art. 1 pkt 11 -> art. 15 ust. 1
-- usterka: art. 1 pkt 12 -> art. 16
-- usterka: art. 1 pkt 12 -> art. 18 (z: art. 16-18)
-- usterka: art. 1 pkt 13 -> art. 19 ust. 1
-- usterka: art. 1 pkt 14 -> art. 21
-- usterka: art. 1 pkt 16 -> art. 22
-- usterka: art. 1 pkt 17 -> art. 24
-- usterka: art. 1 pkt 18 -> art. 25 ust. 1
-- usterka: art. 1 pkt 19 -> art. 26 ust. 1
-- usterka: art. 1 pkt 20 -> art. 29
-- usterka: art. 1 pkt 21 -> art. 30
-- usterka: art. 1 pkt 22 -> art. 31 ust. 2
-- usterka: art. 1 pkt 23 -> art. 35
-- usterka: art. 1 pkt 23 -> art. 35a
-- usterka: art. 1 pkt 24 -> art. 36
-- usterka: art. 1 pkt 24 -> art. 37 (z: art. 36 i 37)
-- usterka: art. 1 pkt 25 -> art. 37
-- usterka: art. 1 pkt 25 -> art. 37a
-- usterka: art. 1 pkt 26 -> art. 38
-- usterka: art. 1 pkt 26 -> art. 39 (z: art. 38 i 39)
-- usterka: art. 2 -> art. 6 ust. 2
-- usterka: art. 2 -> art. 9 ust. 6
-- usterka: art. 2 -> art. 21 ust. 4
-- usterka: art. 2 -> art. 6 ust. 5
-- usterka: art. 2 -> art. 9 ust. 6
-- usterka: art. 2 -> art. 21 ust. 4
-- usterka: art. 2 -> art. 29 ust. 5

theorem faults_broken : ∀ r ∈ faults, act.broken r := by decide +kernel

end PlLaw.Acts.DU_2004_1695

import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1990/126: Ustawa z dnia 23 marca 1990 r. o zmianie ustawy o postępowaniu egzekucyjnym w administracji. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_1990_126
open PlLaw

def act : Act where
  eli := "DU/1990/126"
  title := "Ustawa z dnia 23 marca 1990 r. o zmianie ustawy o postępowaniu egzekucyjnym w administracji."
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 1 lit. a", "art. 1 pkt 1 lit. b", "art. 1 pkt 2", "art. 1 pkt 3", "art. 1 pkt 3 lit. a", "art. 1 pkt 3 lit. b", "art. 1 pkt 3 lit. c", "art. 1 pkt 3 lit. d", "art. 1 pkt 3 lit. e", "art. 1 pkt 3 lit. f", "art. 1 pkt 4", "art. 1 pkt 4 lit. a", "art. 1 pkt 4 lit. b", "art. 1 pkt 5", "art. 1 pkt 6", "art. 1 pkt 7", "art. 1 pkt 7 lit. a", "art. 1 pkt 7 lit. b", "art. 1 pkt 8", "art. 1 pkt 9", "art. 1 pkt 9 lit. a", "art. 1 pkt 9 lit. b", "art. 1 pkt 10", "art. 1 pkt 11", "art. 1 pkt 12", "art. 1 pkt 13", "art. 1 pkt 13 lit. a", "art. 1 pkt 13 lit. b", "art. 1 pkt 14", "art. 1 pkt 15", "art. 1 pkt 16", "art. 1 pkt 17", "art. 1 pkt 18", "art. 1 pkt 18 lit. a", "art. 1 pkt 18 lit. b", "art. 1 pkt 19", "art. 1 pkt 20", "art. 1 pkt 21", "art. 1 pkt 21 lit. a", "art. 1 pkt 21 lit. b", "art. 1 pkt 22", "art. 1 pkt 23", "art. 1 pkt 23 lit. a", "art. 1 pkt 23 lit. b", "art. 1 pkt 24", "art. 1 pkt 25", "art. 1 pkt 26", "art. 1 pkt 27", "art. 1 pkt 27 lit. a", "art. 1 pkt 27 lit. b", "art. 1 pkt 28", "art. 1 pkt 29", "art. 1 pkt 30", "art. 1 pkt 31", "art. 1 pkt 32", "art. 1 pkt 32 lit. a", "art. 1 pkt 32 lit. b", "art. 1 pkt 32 lit. c", "art. 1 pkt 33", "art. 1 pkt 34", "art. 1 pkt 35", "art. 1 pkt 35 lit. a", "art. 1 pkt 35 lit. b", "art. 1 pkt 36", "art. 1 pkt 37", "art. 1 pkt 37 lit. a", "art. 1 pkt 37 lit. b", "art. 1 pkt 38", "art. 1 pkt 39", "art. 1 pkt 40", "art. 1 pkt 41", "art. 1 pkt 41 lit. a", "art. 1 pkt 41 lit. b", "art. 1 pkt 42", "art. 1 pkt 43", "art. 1 pkt 43 lit. a", "art. 1 pkt 43 lit. b", "art. 1 pkt 44", "art. 1 pkt 45", "art. 1 pkt 46", "art. 1 pkt 47", "art. 1 pkt 48", "art. 1 pkt 48 lit. a", "art. 1 pkt 48 lit. b", "art. 1 pkt 49", "art. 1 pkt 49 lit. a", "art. 1 pkt 49 lit. b", "art. 1 pkt 50", "art. 1 pkt 51", "art. 1 pkt 52", "art. 1 pkt 53", "art. 1 pkt 54", "art. 1 pkt 55", "art. 1 pkt 56", "art. 1 pkt 57", "art. 2", "art. 3", "art. 4", "art. 5", "art. 6", "art. 8", "art. 9", "art. 9a", "art. 14", "art. 15", "art. 19", "art. 22", "art. 23", "art. 25", "art. 26", "art. 31", "art. 32", "art. 34a", "art. 34b", "art. 40", "art. 43", "art. 45 ust. 4", "art. 46", "art. 48", "art. 52", "art. 53", "art. 54", "art. 57", "art. 60", "art. 62", "art. 63", "art. 63a", "art. 64", "art. 67", "art. 73", "art. 75", "art. 75a", "art. 81", "art. 88 ust. 1", "art. 94", "art. 95", "art. 101", "art. 102", "art. 103", "art. 104 ust. 4", "art. 105", "art. 104", "art. 106", "art. 107", "art. 109", "art. 110", "art. 118", "art. 144", "art. 150", "art. 156", "art. 163 ust. 1", "art. 168 ust. 1", "art. 169", "art. 170", "art. 171"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .lit⟩, ⟨3, .lit⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .lit⟩, ⟨29, .lit⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .pkt⟩, ⟨34, .pkt⟩, ⟨35, .lit⟩, ⟨36, .lit⟩, ⟨37, .pkt⟩, ⟨4, .pkt⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .lit⟩, ⟨41, .lit⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .lit⟩, ⟨45, .lit⟩, ⟨46, .pkt⟩, ⟨47, .pkt⟩, ⟨48, .pkt⟩, ⟨49, .pkt⟩, ⟨50, .lit⟩, ⟨51, .lit⟩, ⟨52, .pkt⟩, ⟨53, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .lit⟩, ⟨7, .lit⟩, ⟨8, .lit⟩, ⟨9, .lit⟩, ⟨10, .lit⟩, ⟨11, .lit⟩, ⟨54, .pkt⟩, ⟨55, .pkt⟩, ⟨56, .pkt⟩, ⟨57, .lit⟩, ⟨58, .lit⟩, ⟨59, .lit⟩, ⟨60, .pkt⟩, ⟨61, .pkt⟩, ⟨62, .pkt⟩, ⟨63, .lit⟩, ⟨64, .lit⟩, ⟨65, .pkt⟩, ⟨66, .pkt⟩, ⟨67, .lit⟩, ⟨68, .lit⟩, ⟨69, .pkt⟩, ⟨70, .pkt⟩, ⟨12, .pkt⟩, ⟨13, .lit⟩, ⟨14, .lit⟩, ⟨71, .pkt⟩, ⟨72, .pkt⟩, ⟨73, .lit⟩, ⟨74, .lit⟩, ⟨75, .pkt⟩, ⟨76, .pkt⟩, ⟨77, .lit⟩, ⟨78, .lit⟩, ⟨79, .pkt⟩, ⟨80, .pkt⟩, ⟨81, .pkt⟩, ⟨82, .pkt⟩, ⟨83, .pkt⟩, ⟨84, .lit⟩, ⟨85, .lit⟩, ⟨86, .pkt⟩, ⟨87, .lit⟩, ⟨88, .lit⟩, ⟨15, .pkt⟩, ⟨89, .pkt⟩, ⟨90, .pkt⟩, ⟨91, .pkt⟩, ⟨92, .pkt⟩, ⟨93, .pkt⟩, ⟨94, .pkt⟩, ⟨95, .pkt⟩, ⟨96, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .lit⟩, ⟨19, .lit⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .lit⟩, ⟨23, .lit⟩, ⟨97, .art⟩, ⟨98, .art⟩, ⟨99, .art⟩, ⟨100, .art⟩]
  refs := [⟨1, 97⟩]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := by decide +kernel

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100]

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := [⟨4, 101⟩, ⟨5, 102⟩, ⟨12, 102⟩, ⟨15, 103⟩, ⟨16, 104⟩, ⟨17, 105⟩, ⟨20, 106⟩, ⟨21, 107⟩, ⟨24, 108⟩, ⟨25, 109⟩, ⟨26, 110⟩, ⟨27, 111⟩, ⟨30, 112⟩, ⟨31, 113⟩, ⟨32, 114⟩, ⟨32, 115⟩, ⟨33, 116⟩, ⟨34, 117⟩, ⟨37, 118⟩, ⟨38, 119⟩, ⟨39, 120⟩, ⟨42, 121⟩, ⟨43, 122⟩, ⟨46, 123⟩, ⟨47, 124⟩, ⟨48, 125⟩, ⟨49, 126⟩, ⟨52, 127⟩, ⟨53, 128⟩, ⟨54, 129⟩, ⟨55, 130⟩, ⟨56, 131⟩, ⟨60, 132⟩, ⟨61, 133⟩, ⟨62, 134⟩, ⟨65, 135⟩, ⟨66, 136⟩, ⟨69, 137⟩, ⟨70, 138⟩, ⟨71, 139⟩, ⟨72, 140⟩, ⟨75, 141⟩, ⟨76, 142⟩, ⟨77, 138⟩, ⟨77, 138⟩, ⟨77, 143⟩, ⟨79, 144⟩, ⟨80, 145⟩, ⟨82, 146⟩, ⟨83, 147⟩, ⟨86, 148⟩, ⟨89, 149⟩, ⟨89, 140⟩, ⟨89, 138⟩, ⟨89, 143⟩, ⟨89, 143⟩, ⟨90, 150⟩, ⟨91, 151⟩, ⟨92, 152⟩, ⟨93, 153⟩, ⟨94, 154⟩, ⟨95, 155⟩, ⟨96, 156⟩]
-- usterka: art. 1 pkt 2 -> art. 6
-- usterka: art. 1 pkt 3 -> art. 8
-- usterka: art. 1 pkt 4 -> art. 8
-- usterka: art. 1 pkt 5 -> art. 9
-- usterka: art. 1 pkt 6 -> art. 9a
-- usterka: art. 1 pkt 7 -> art. 14
-- usterka: art. 1 pkt 8 -> art. 15
-- usterka: art. 1 pkt 9 -> art. 19
-- usterka: art. 1 pkt 10 -> art. 22
-- usterka: art. 1 pkt 11 -> art. 23
-- usterka: art. 1 pkt 12 -> art. 25
-- usterka: art. 1 pkt 13 -> art. 26
-- usterka: art. 1 pkt 14 -> art. 31
-- usterka: art. 1 pkt 15 -> art. 32
-- usterka: art. 1 pkt 16 -> art. 34a
-- usterka: art. 1 pkt 16 -> art. 34b (z: art. 34a i 34b)
-- usterka: art. 1 pkt 17 -> art. 40
-- usterka: art. 1 pkt 18 -> art. 43
-- usterka: art. 1 pkt 19 -> art. 45 § 4
-- usterka: art. 1 pkt 20 -> art. 46
-- usterka: art. 1 pkt 21 -> art. 48
-- usterka: art. 1 pkt 22 -> art. 52
-- usterka: art. 1 pkt 23 -> art. 53
-- usterka: art. 1 pkt 24 -> art. 54
-- usterka: art. 1 pkt 25 -> art. 57
-- usterka: art. 1 pkt 26 -> art. 60
-- usterka: art. 1 pkt 27 -> art. 62
-- usterka: art. 1 pkt 28 -> art. 63
-- usterka: art. 1 pkt 29 -> art. 63a
-- usterka: art. 1 pkt 30 -> art. 64
-- usterka: art. 1 pkt 31 -> art. 67
-- usterka: art. 1 pkt 32 -> art. 73
-- usterka: art. 1 pkt 33 -> art. 75
-- usterka: art. 1 pkt 34 -> art. 75a
-- usterka: art. 1 pkt 35 -> art. 81
-- usterka: art. 1 pkt 36 -> art. 88 § 1
-- usterka: art. 1 pkt 37 -> art. 94
-- usterka: art. 1 pkt 38 -> art. 95
-- usterka: art. 1 pkt 39 -> art. 101
-- usterka: art. 1 pkt 40 -> art. 102
-- usterka: art. 1 pkt 41 -> art. 103
-- usterka: art. 1 pkt 42 -> art. 104 § 4
-- usterka: art. 1 pkt 43 -> art. 105
-- usterka: art. 1 pkt 43 lit. a -> art. 101
-- usterka: art. 1 pkt 43 lit. a -> art. 101
-- usterka: art. 1 pkt 43 lit. a -> art. 104 (z: art. 101-104)
-- usterka: art. 1 pkt 44 -> art. 106
-- usterka: art. 1 pkt 45 -> art. 107
-- usterka: art. 1 pkt 47 -> art. 109
-- usterka: art. 1 pkt 48 -> art. 110
-- usterka: art. 1 pkt 49 -> art. 118
-- usterka: art. 1 pkt 50 -> art. 144
-- usterka: art. 1 pkt 50 -> art. 103
-- usterka: art. 1 pkt 50 -> art. 101
-- usterka: art. 1 pkt 50 -> art. 104 (z: art. 103-104)
-- usterka: art. 1 pkt 50 -> art. 104 (z: art. 101-104)
-- usterka: art. 1 pkt 51 -> art. 150
-- usterka: art. 1 pkt 52 -> art. 156
-- usterka: art. 1 pkt 53 -> art. 163 § 1
-- usterka: art. 1 pkt 54 -> art. 168 § 1
-- usterka: art. 1 pkt 55 -> art. 169
-- usterka: art. 1 pkt 56 -> art. 170
-- usterka: art. 1 pkt 57 -> art. 171

theorem faults_broken : ∀ r ∈ faults, act.broken r := by decide +kernel

end PlLaw.Acts.DU_1990_126

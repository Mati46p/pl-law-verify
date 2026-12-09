import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2004/632: Ustawa z dnia 12 marca 2004 r. o zmianie ustawy - Prawo atomowe oraz ustawy o opłacie skarbowej (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_2004_632
open PlLaw

def act : Act where
  eli := "DU/2004/632"
  title := "Ustawa z dnia 12 marca 2004 r. o zmianie ustawy - Prawo atomowe oraz ustawy o opłacie skarbowej"
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 1 lit. a", "art. 1 pkt 1 lit. b", "art. 1 pkt 1 lit. c", "art. 1 pkt 2", "art. 1 pkt 3", "art. 1 pkt 4", "art. 1 pkt 4 lit. a", "art. 1 pkt 4 lit. b", "art. 1 pkt 4 lit. c", "art. 1 pkt 4 lit. d", "art. 1 pkt 4 lit. e", "art. 1 pkt 5", "art. 1 pkt 6", "art. 1 pkt 7", "art. 1 pkt 8", "art. 1 pkt 9", "art. 1 pkt 10", "art. 1 pkt 10 lit. a", "art. 1 pkt 10 lit. b", "art. 1 pkt 10 lit. c", "art. 1 pkt 11", "art. 1 pkt 11 lit. a", "art. 1 pkt 11 lit. b", "art. 1 pkt 12", "art. 1 pkt 13", "art. 1 pkt 14", "art. 1 pkt 14 lit. a", "art. 1 pkt 14 lit. b", "art. 1 pkt 14 lit. c", "art. 1 pkt 15", "art. 1 pkt 16", "art. 1 pkt 17", "art. 1 pkt 18", "art. 1 pkt 18 lit. a", "art. 1 pkt 18 lit. b", "art. 1 pkt 19", "art. 1 pkt 20", "art. 1 pkt 20 lit. a", "art. 1 pkt 20 lit. b", "art. 1 pkt 21", "art. 1 pkt 22", "art. 1 pkt 23", "art. 1 pkt 24", "art. 1 pkt 25", "art. 1 pkt 26", "art. 1 pkt 26 lit. a", "art. 1 pkt 26 lit. b", "art. 1 pkt 27", "art. 1 pkt 28", "art. 1 pkt 29", "art. 1 pkt 30", "art. 1 pkt 31", "art. 1 pkt 32", "art. 1 pkt 33", "art. 1 pkt 34", "art. 1 pkt 35", "art. 1 pkt 36", "art. 1 pkt 37", "art. 1 pkt 38", "art. 1 pkt 39", "art. 1 pkt 39 lit. a", "art. 1 pkt 39 lit. b", "art. 1 pkt 39 lit. c", "art. 1 pkt 39 lit. d", "art. 1 pkt 40", "art. 1 pkt 40 lit. a", "art. 1 pkt 40 lit. b", "art. 1 pkt 41", "art. 1 pkt 41 lit. a", "art. 1 pkt 41 lit. b", "art. 1 pkt 41 lit. c", "art. 1 pkt 42", "art. 1 pkt 43", "art. 1 pkt 44", "art. 1 pkt 45", "art. 1 pkt 46", "art. 1 pkt 47", "art. 1 pkt 48", "art. 1 pkt 49", "art. 1 pkt 50", "art. 1 pkt 51", "art. 1 pkt 52", "art. 1 pkt 53", "art. 1 pkt 54", "art. 1 pkt 55", "art. 1 pkt 56", "art. 1 pkt 56 lit. a", "art. 1 pkt 56 lit. b", "art. 1 pkt 56 lit. c", "art. 1 pkt 57", "art. 1 pkt 58", "art. 1 pkt 59", "art. 1 pkt 59 lit. a", "art. 1 pkt 59 lit. b", "art. 1 pkt 60", "art. 1 pkt 61", "art. 1 pkt 62", "art. 1 pkt 63", "art. 1 pkt 64", "art. 1 pkt 65", "art. 1 pkt 66", "art. 1 pkt 67", "art. 1 pkt 68", "art. 2", "art. 2 pkt 1", "art. 2 pkt 2", "art. 3", "art. 3 pkt 1", "art. 3 pkt 2", "art. 4", "art. 5", "art. 6", "art. 7", "art. 7a", "art. 8 ust. 1", "art. 8", "art. 8a", "art. 9", "art. 9a", "art. 11", "art. 12", "art. 14 ust. 2", "art. 15", "art. 17", "art. 18", "art. 19 ust. 1", "art. 20 ust. 1", "art. 21", "art. 22", "art. 23", "art. 23a", "art. 25 pkt 1", "art. 29", "art. 32", "art. 32a", "art. 33", "art. 34", "art. 35 ust. 1", "art. 36", "art. 43", "art. 44 ust. 2", "art. 46", "art. 47 ust. 1", "art. 57 ust. 1", "art. 59", "art. 60", "art. 61", "art. 61a", "art. 62", "art. 63", "art. 64", "art. 69", "art. 72", "art. 73 ust. 1", "art. 74 pkt 1", "art. 77", "art. 80 pkt 3", "art. 84 ust. 1", "art. 85 ust. 2", "art. 86", "art. 87 pkt 3", "art. 88", "art. 94", "art. 97", "art. 98", "art. 99", "art. 100", "art. 100a", "art. 102 ust. 1", "art. 103", "art. 110 pkt 10", "art. 116", "art. 119 ust. 2", "art. 121 ust. 3", "art. 129", "art. 117 ust. 2", "art. 119", "art. 119a", "art. 123", "art. 124", "art. 127", "art. 12 ust. 2", "art. 15 ust. 3", "art. 63 ust. 3", "art. 33c ust. 9", "art. 33d ust. 5", "art. 33e ust. 6", "art. 33g ust. 15"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .lit⟩, ⟨3, .lit⟩, ⟨4, .lit⟩, ⟨18, .pkt⟩, ⟨19, .lit⟩, ⟨20, .lit⟩, ⟨21, .lit⟩, ⟨22, .pkt⟩, ⟨23, .lit⟩, ⟨24, .lit⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .lit⟩, ⟨29, .lit⟩, ⟨30, .lit⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .pkt⟩, ⟨34, .pkt⟩, ⟨35, .lit⟩, ⟨36, .lit⟩, ⟨37, .pkt⟩, ⟨5, .pkt⟩, ⟨38, .pkt⟩, ⟨39, .lit⟩, ⟨40, .lit⟩, ⟨41, .pkt⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .pkt⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .lit⟩, ⟨48, .lit⟩, ⟨49, .pkt⟩, ⟨50, .pkt⟩, ⟨51, .pkt⟩, ⟨6, .pkt⟩, ⟨52, .pkt⟩, ⟨53, .pkt⟩, ⟨54, .pkt⟩, ⟨55, .pkt⟩, ⟨56, .pkt⟩, ⟨57, .pkt⟩, ⟨58, .pkt⟩, ⟨59, .pkt⟩, ⟨60, .pkt⟩, ⟨61, .pkt⟩, ⟨62, .lit⟩, ⟨63, .lit⟩, ⟨64, .lit⟩, ⟨65, .lit⟩, ⟨7, .pkt⟩, ⟨8, .lit⟩, ⟨9, .lit⟩, ⟨10, .lit⟩, ⟨11, .lit⟩, ⟨12, .lit⟩, ⟨66, .pkt⟩, ⟨67, .lit⟩, ⟨68, .lit⟩, ⟨69, .pkt⟩, ⟨70, .lit⟩, ⟨71, .lit⟩, ⟨72, .lit⟩, ⟨73, .pkt⟩, ⟨74, .pkt⟩, ⟨75, .pkt⟩, ⟨76, .pkt⟩, ⟨77, .pkt⟩, ⟨78, .pkt⟩, ⟨79, .pkt⟩, ⟨80, .pkt⟩, ⟨13, .pkt⟩, ⟨81, .pkt⟩, ⟨82, .pkt⟩, ⟨83, .pkt⟩, ⟨84, .pkt⟩, ⟨85, .pkt⟩, ⟨86, .pkt⟩, ⟨87, .pkt⟩, ⟨88, .lit⟩, ⟨89, .lit⟩, ⟨90, .lit⟩, ⟨91, .pkt⟩, ⟨92, .pkt⟩, ⟨93, .pkt⟩, ⟨94, .lit⟩, ⟨95, .lit⟩, ⟨14, .pkt⟩, ⟨96, .pkt⟩, ⟨97, .pkt⟩, ⟨98, .pkt⟩, ⟨99, .pkt⟩, ⟨100, .pkt⟩, ⟨101, .pkt⟩, ⟨102, .pkt⟩, ⟨103, .pkt⟩, ⟨104, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨105, .art⟩, ⟨106, .pkt⟩, ⟨107, .pkt⟩, ⟨108, .art⟩, ⟨109, .pkt⟩, ⟨110, .pkt⟩, ⟨111, .art⟩, ⟨112, .art⟩, ⟨113, .art⟩]
  refs := [⟨1, 0⟩, ⟨5, 108⟩, ⟨6, 111⟩, ⟨6, 112⟩, ⟨113, 0⟩]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := by decide +kernel

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113]

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := [⟨7, 114⟩, ⟨13, 114⟩, ⟨13, 115⟩, ⟨14, 116⟩, ⟨15, 117⟩, ⟨15, 118⟩, ⟨16, 119⟩, ⟨17, 119⟩, ⟨17, 120⟩, ⟨18, 121⟩, ⟨22, 122⟩, ⟨25, 123⟩, ⟨26, 124⟩, ⟨27, 125⟩, ⟨31, 126⟩, ⟨32, 127⟩, ⟨33, 128⟩, ⟨34, 129⟩, ⟨37, 130⟩, ⟨38, 131⟩, ⟨41, 131⟩, ⟨41, 132⟩, ⟨42, 133⟩, ⟨43, 134⟩, ⟨44, 135⟩, ⟨45, 135⟩, ⟨45, 136⟩, ⟨46, 137⟩, ⟨50, 138⟩, ⟨51, 139⟩, ⟨52, 140⟩, ⟨54, 141⟩, ⟨55, 142⟩, ⟨56, 143⟩, ⟨57, 144⟩, ⟨58, 145⟩, ⟨59, 146⟩, ⟨59, 147⟩, ⟨60, 148⟩, ⟨60, 149⟩, ⟨61, 150⟩, ⟨66, 151⟩, ⟨69, 152⟩, ⟨73, 153⟩, ⟨74, 154⟩, ⟨75, 155⟩, ⟨76, 156⟩, ⟨77, 157⟩, ⟨78, 158⟩, ⟨79, 159⟩, ⟨80, 160⟩, ⟨81, 161⟩, ⟨82, 162⟩, ⟨83, 163⟩, ⟨83, 164⟩, ⟨84, 165⟩, ⟨85, 166⟩, ⟨86, 167⟩, ⟨87, 168⟩, ⟨91, 168⟩, ⟨91, 169⟩, ⟨92, 170⟩, ⟨93, 171⟩, ⟨96, 172⟩, ⟨97, 173⟩, ⟨97, 174⟩, ⟨97, 175⟩, ⟨97, 176⟩, ⟨98, 177⟩, ⟨99, 178⟩, ⟨99, 179⟩, ⟨101, 180⟩, ⟨102, 181⟩, ⟨103, 182⟩, ⟨111, 183⟩, ⟨111, 184⟩, ⟨111, 133⟩, ⟨111, 143⟩, ⟨111, 185⟩, ⟨111, 183⟩, ⟨111, 133⟩, ⟨111, 186⟩, ⟨111, 187⟩, ⟨111, 188⟩, ⟨111, 189⟩, ⟨111, 143⟩, ⟨111, 185⟩, ⟨111, 175⟩]
-- usterka: art. 1 pkt 4 -> art. 7
-- usterka: art. 1 pkt 5 -> art. 7
-- usterka: art. 1 pkt 5 -> art. 7a
-- usterka: art. 1 pkt 6 -> art. 8 ust. 1
-- usterka: art. 1 pkt 7 -> art. 8
-- usterka: art. 1 pkt 7 -> art. 8a
-- usterka: art. 1 pkt 8 -> art. 9
-- usterka: art. 1 pkt 9 -> art. 9
-- usterka: art. 1 pkt 9 -> art. 9a
-- usterka: art. 1 pkt 10 -> art. 11
-- usterka: art. 1 pkt 11 -> art. 12
-- usterka: art. 1 pkt 12 -> art. 14 ust. 2
-- usterka: art. 1 pkt 13 -> art. 15
-- usterka: art. 1 pkt 14 -> art. 17
-- usterka: art. 1 pkt 15 -> art. 18
-- usterka: art. 1 pkt 16 -> art. 19 ust. 1
-- usterka: art. 1 pkt 17 -> art. 20 ust. 1
-- usterka: art. 1 pkt 18 -> art. 21
-- usterka: art. 1 pkt 19 -> art. 22
-- usterka: art. 1 pkt 20 -> art. 23
-- usterka: art. 1 pkt 21 -> art. 23
-- usterka: art. 1 pkt 21 -> art. 23a
-- usterka: art. 1 pkt 22 -> art. 25 pkt 1
-- usterka: art. 1 pkt 23 -> art. 29
-- usterka: art. 1 pkt 24 -> art. 32
-- usterka: art. 1 pkt 25 -> art. 32
-- usterka: art. 1 pkt 25 -> art. 32a
-- usterka: art. 1 pkt 26 -> art. 33
-- usterka: art. 1 pkt 28 -> art. 34
-- usterka: art. 1 pkt 29 -> art. 35 ust. 1
-- usterka: art. 1 pkt 30 -> art. 36
-- usterka: art. 1 pkt 32 -> art. 43
-- usterka: art. 1 pkt 33 -> art. 44 ust. 2
-- usterka: art. 1 pkt 34 -> art. 46
-- usterka: art. 1 pkt 35 -> art. 47 ust. 1
-- usterka: art. 1 pkt 36 -> art. 57 ust. 1
-- usterka: art. 1 pkt 37 -> art. 59
-- usterka: art. 1 pkt 37 -> art. 60 (z: art. 59 i 60)
-- usterka: art. 1 pkt 38 -> art. 61
-- usterka: art. 1 pkt 38 -> art. 61a
-- usterka: art. 1 pkt 39 -> art. 62
-- usterka: art. 1 pkt 40 -> art. 63
-- usterka: art. 1 pkt 41 -> art. 64
-- usterka: art. 1 pkt 42 -> art. 69
-- usterka: art. 1 pkt 43 -> art. 72
-- usterka: art. 1 pkt 44 -> art. 73 ust. 1
-- usterka: art. 1 pkt 45 -> art. 74 pkt 1
-- usterka: art. 1 pkt 46 -> art. 77
-- usterka: art. 1 pkt 47 -> art. 80 pkt 3
-- usterka: art. 1 pkt 48 -> art. 84 ust. 1
-- usterka: art. 1 pkt 49 -> art. 85 ust. 2
-- usterka: art. 1 pkt 50 -> art. 86
-- usterka: art. 1 pkt 51 -> art. 87 pkt 3
-- usterka: art. 1 pkt 52 -> art. 88
-- usterka: art. 1 pkt 52 -> art. 94 (z: art. 88-94)
-- usterka: art. 1 pkt 53 -> art. 97
-- usterka: art. 1 pkt 54 -> art. 98
-- usterka: art. 1 pkt 55 -> art. 99
-- usterka: art. 1 pkt 56 -> art. 100
-- usterka: art. 1 pkt 57 -> art. 100
-- usterka: art. 1 pkt 57 -> art. 100a
-- usterka: art. 1 pkt 58 -> art. 102 ust. 1
-- usterka: art. 1 pkt 59 -> art. 103
-- usterka: art. 1 pkt 60 -> art. 110 pkt 10
-- usterka: art. 1 pkt 61 -> art. 116
-- usterka: art. 1 pkt 61 -> art. 119 ust. 2
-- usterka: art. 1 pkt 61 -> art. 121 ust. 3
-- usterka: art. 1 pkt 61 -> art. 129
-- usterka: art. 1 pkt 62 -> art. 117 ust. 2
-- usterka: art. 1 pkt 63 -> art. 119
-- usterka: art. 1 pkt 63 -> art. 119a
-- usterka: art. 1 pkt 65 -> art. 123
-- usterka: art. 1 pkt 66 -> art. 124
-- usterka: art. 1 pkt 67 -> art. 127
-- usterka: art. 4 -> art. 12 ust. 2
-- usterka: art. 4 -> art. 15 ust. 3
-- usterka: art. 4 -> art. 25 pkt 1
-- usterka: art. 4 -> art. 46
-- usterka: art. 4 -> art. 63 ust. 3
-- usterka: art. 4 -> art. 12 ust. 2
-- usterka: art. 4 -> art. 25 pkt 1
-- usterka: art. 4 -> art. 33c ust. 9
-- usterka: art. 4 -> art. 33d ust. 5
-- usterka: art. 4 -> art. 33e ust. 6
-- usterka: art. 4 -> art. 33g ust. 15
-- usterka: art. 4 -> art. 46
-- usterka: art. 4 -> art. 63 ust. 3
-- usterka: art. 4 -> art. 121 ust. 3

theorem faults_broken : ∀ r ∈ faults, act.broken r := by decide +kernel

end PlLaw.Acts.DU_2004_632

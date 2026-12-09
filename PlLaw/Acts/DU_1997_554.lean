import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1997/554: Ustawa z dnia 6 czerwca 1997 r. - Przepisy wprowadzające Kodeks karny. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_1997_554
open PlLaw

def act : Act where
  eli := "DU/1997/554"
  title := "Ustawa z dnia 6 czerwca 1997 r. - Przepisy wprowadzające Kodeks karny."
  addrs := #["art. 1", "art. 2", "art. 2 pkt 1", "art. 2 pkt 2", "art. 3", "art. 4", "art. 4 pkt 1", "art. 4 pkt 2", "art. 4 pkt 3", "art. 5", "art. 5 ust. 1", "art. 5 ust. 1 pkt 1", "art. 5 ust. 1 pkt 2", "art. 5 ust. 1 pkt 3", "art. 5 ust. 1 pkt 4", "art. 5 ust. 1 pkt 5", "art. 5 ust. 1 pkt 6", "art. 5 ust. 1 pkt 7", "art. 5 ust. 1 pkt 8", "art. 5 ust. 1 pkt 9", "art. 5 ust. 1 pkt 10", "art. 5 ust. 1 pkt 11", "art. 5 ust. 1 pkt 12", "art. 5 ust. 1 pkt 13", "art. 5 ust. 1 pkt 14", "art. 5 ust. 1 pkt 15", "art. 5 ust. 1 pkt 16", "art. 5 ust. 1 pkt 17", "art. 5 ust. 1 pkt 18", "art. 5 ust. 1 pkt 19", "art. 5 ust. 1 pkt 20", "art. 5 ust. 1 pkt 21", "art. 5 ust. 1 pkt 22", "art. 5 ust. 1 pkt 23", "art. 5 ust. 1 pkt 24", "art. 5 ust. 1 pkt 25", "art. 5 ust. 1 pkt 26", "art. 5 ust. 1 pkt 27", "art. 5 ust. 1 pkt 28", "art. 5 ust. 1 pkt 29", "art. 5 ust. 1 pkt 30", "art. 5 ust. 1 pkt 31", "art. 5 ust. 1 pkt 32", "art. 5 ust. 1 pkt 33", "art. 5 ust. 1 pkt 34", "art. 5 ust. 1 pkt 35", "art. 5 ust. 1 pkt 36", "art. 5 ust. 1 pkt 37", "art. 5 ust. 1 pkt 38", "art. 5 ust. 1 pkt 39", "art. 5 ust. 1 pkt 40", "art. 5 ust. 1 pkt 41", "art. 5 ust. 1 pkt 42", "art. 5 ust. 2", "art. 5 ust. 2 pkt 1", "art. 5 ust. 2 pkt 2", "art. 5 ust. 2 pkt 3", "art. 5 ust. 2 pkt 4", "art. 5 ust. 2 pkt 5", "art. 5 ust. 2 pkt 6", "art. 5 ust. 2 pkt 6 lit. a", "art. 5 ust. 2 pkt 6 lit. b", "art. 5 ust. 2 pkt 7", "art. 5 ust. 2 pkt 8", "art. 5 ust. 2 pkt 9", "art. 5 ust. 2 pkt 10", "art. 5 ust. 2 pkt 11", "art. 5 ust. 2 pkt 11 lit. a", "art. 5 ust. 2 pkt 11 lit. b", "art. 5 ust. 2 pkt 12", "art. 5 ust. 2 pkt 13", "art. 5 ust. 2 pkt 14", "art. 5 ust. 2 pkt 15", "art. 5 ust. 2 pkt 16", "art. 5 ust. 2 pkt 17", "art. 5 ust. 2 pkt 18", "art. 5 ust. 2 pkt 18 lit. a", "art. 5 ust. 2 pkt 18 lit. b", "art. 5 ust. 2 pkt 19", "art. 5 ust. 2 pkt 20", "art. 5 ust. 2 pkt 21", "art. 5 ust. 2 pkt 22", "art. 5 ust. 2 pkt 23", "art. 5 ust. 2 pkt 24", "art. 5 ust. 2 pkt 25", "art. 5 ust. 2 pkt 26", "art. 5 ust. 2 pkt 27", "art. 5 ust. 2 pkt 28", "art. 5 ust. 2 pkt 29", "art. 5 ust. 2 pkt 30", "art. 5 ust. 2 pkt 31", "art. 5 ust. 2 pkt 32", "art. 5 ust. 2 pkt 33", "art. 5 ust. 2 pkt 34", "art. 5 ust. 2 pkt 35", "art. 5 ust. 2 pkt 36", "art. 5 ust. 2 pkt 37", "art. 5 ust. 2 pkt 38", "art. 5 ust. 2 pkt 39", "art. 5 ust. 2 pkt 40", "art. 5 ust. 2 pkt 41", "art. 5 ust. 2 pkt 42", "art. 5 ust. 2 pkt 43", "art. 5 ust. 2 pkt 44", "art. 5 ust. 2 pkt 45", "art. 5 ust. 2 pkt 46", "art. 5 ust. 2 pkt 47", "art. 5 ust. 2 pkt 48", "art. 5 ust. 2 pkt 49", "art. 6", "art. 6 ust. 1", "art. 6 ust. 2", "art. 6 ust. 3", "art. 6 ust. 4", "art. 6 ust. 5", "art. 7", "art. 8", "art. 9", "art. 9 ust. 1", "art. 9 ust. 2", "art. 10", "art. 11", "art. 11 ust. 1", "art. 11 ust. 2", "art. 12", "art. 12 ust. 1", "art. 12 ust. 2", "art. 13", "art. 13 pkt 1", "art. 13 pkt 2", "art. 13 pkt 3", "art. 14", "art. 14 pkt 1", "art. 14 pkt 2", "art. 14 pkt 3", "art. 14 pkt 4", "art. 15", "art. 16", "art. 17", "art. 17 ust. 1", "art. 17 ust. 2", "art. 18", "art. 33", "art. 300 ust. 2", "art. 1 pkt 1", "art. 4 ust. 2", "art. 74 ust. 3", "art. 239", "art. 243", "art. 244 ust. 1", "art. 240", "art. 24", "art. 30 ust. 1", "art. 45^2 ust. 2", "art. 45^3 ust. 3", "art. 52 ust. 1", "art. 53 ust. 1", "art. 37a", "art. 37b", "art. 43", "art. 26 ust. 2", "art. 27 ust. 1", "art. 31", "art. 32", "art. 57 ust. 1a", "art. 27a ust. 2", "art. 90f ust. 2", "art. 90g", "art. 90h ust. 2", "art. 90i ust. 2", "art. 75a ust. 2", "art. 117 ust. 2", "art. 118 ust. 2", "art. 119 ust. 2", "art. 119a ust. 3", "art. 122 ust. 2", "art. 66", "art. 42 ust. 2", "art. 23 ust. 2", "art. 18 ust. 1", "art. 22 ust. 2", "art. 24 ust. 2", "art. 115 ust. 2", "art. 116 ust. 2", "art. 120", "art. 54", "art. 38 ust. 2", "art. 39 ust. 2", "art. 40 ust. 2", "art. 53", "art. 300 ust. 1", "art. 301", "art. 303", "art. 482 ust. 1", "art. 483", "art. 485", "art. 302 ust. 1", "art. 484 ust. 1", "art. 302 ust. 2", "art. 484 ust. 2", "art. 304", "art. 30", "art. 48", "art. 486", "art. 487", "art. 488", "art. 4 ust. 1", "art. 3 ust. 1", "art. 3 ust. 2", "art. 74 ust. 1", "art. 75", "art. 74 ust. 2", "art. 76 ust. 1", "art. 224", "art. 228", "art. 236", "art. 241 ust. 1", "art. 242", "art. 121 ust. 1", "art. 123 ust. 2", "art. 123 ust. 1", "art. 123", "art. 124 ust. 1", "art. 125", "art. 124 ust. 2", "art. 45^2 ust. 1", "art. 52 ust. 2", "art. 53 ust. 2", "art. 54 ust. 2", "art. 44 ust. 1", "art. 45", "art. 46 ust. 1", "art. 47", "art. 49", "art. 26 ust. 1", "art. 27 ust. 2", "art. 28", "art. 29 ust. 2", "art. 30 ust. 2", "art. 29 ust. 1", "art. 30 ust. 3", "art. 29 ust. 3", "art. 33 ust. 2", "art. 25e", "art. 25f", "art. 25g", "art. 25", "art. 90f ust. 1", "art. 90h ust. 1", "art. 90i ust. 1", "art. 90j ust. 1", "art. 117 ust. 1", "art. 118 ust. 1", "art. 119 ust. 1", "art. 119a ust. 1", "art. 119b", "art. 119a ust. 2", "art. 119b ust. 1", "art. 119b ust. 2", "art. 122 ust. 1", "art. 42 ust. 1", "art. 23 ust. 1", "art. 158 ust. 1", "art. 20", "art. 20 ust. 1", "art. 22 ust. 1", "art. 20 ust. 2", "art. 22 ust. 3", "art. 21", "art. 24 ust. 1", "art. 115 ust. 1", "art. 116 ust. 1", "art. 115 ust. 3", "art. 116 ust. 4", "art. 119", "art. 90", "art. 91", "art. 77", "art. 77 ust. 1", "art. 78 ust. 1", "art. 78 ust. 2", "art. 79", "art. 56", "art. 56 ust. 1", "art. 56 ust. 2", "art. 57", "art. 38 ust. 1", "art. 39 ust. 1", "art. 40 ust. 1", "art. 41", "art. 142", "art. 141a", "art. 144", "art. 124a", "art. 127", "art. 143a", "art. 146", "art. 58a"]
  units := [⟨0, .art⟩, ⟨120, .art⟩, ⟨121, .art⟩, ⟨122, .ust⟩, ⟨123, .ust⟩, ⟨124, .art⟩, ⟨125, .ust⟩, ⟨126, .ust⟩, ⟨127, .art⟩, ⟨128, .pkt⟩, ⟨129, .pkt⟩, ⟨130, .pkt⟩, ⟨131, .art⟩, ⟨132, .pkt⟩, ⟨133, .pkt⟩, ⟨134, .pkt⟩, ⟨135, .pkt⟩, ⟨136, .art⟩, ⟨137, .art⟩, ⟨138, .art⟩, ⟨139, .ust⟩, ⟨140, .ust⟩, ⟨141, .art⟩, ⟨1, .art⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .art⟩, ⟨5, .art⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .art⟩, ⟨10, .ust⟩, ⟨11, .pkt⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .pkt⟩, ⟨12, .pkt⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .pkt⟩, ⟨34, .pkt⟩, ⟨35, .pkt⟩, ⟨36, .pkt⟩, ⟨37, .pkt⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨13, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .pkt⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .pkt⟩, ⟨48, .pkt⟩, ⟨49, .pkt⟩, ⟨14, .pkt⟩, ⟨50, .pkt⟩, ⟨51, .pkt⟩, ⟨52, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .pkt⟩, ⟨19, .pkt⟩, ⟨53, .ust⟩, ⟨54, .pkt⟩, ⟨65, .pkt⟩, ⟨66, .pkt⟩, ⟨67, .lit⟩, ⟨68, .lit⟩, ⟨69, .pkt⟩, ⟨70, .pkt⟩, ⟨71, .pkt⟩, ⟨72, .pkt⟩, ⟨73, .pkt⟩, ⟨74, .pkt⟩, ⟨75, .pkt⟩, ⟨76, .lit⟩, ⟨77, .lit⟩, ⟨78, .pkt⟩, ⟨55, .pkt⟩, ⟨79, .pkt⟩, ⟨80, .pkt⟩, ⟨81, .pkt⟩, ⟨82, .pkt⟩, ⟨83, .pkt⟩, ⟨84, .pkt⟩, ⟨85, .pkt⟩, ⟨86, .pkt⟩, ⟨87, .pkt⟩, ⟨88, .pkt⟩, ⟨56, .pkt⟩, ⟨89, .pkt⟩, ⟨90, .pkt⟩, ⟨91, .pkt⟩, ⟨92, .pkt⟩, ⟨93, .pkt⟩, ⟨94, .pkt⟩, ⟨95, .pkt⟩, ⟨96, .pkt⟩, ⟨97, .pkt⟩, ⟨98, .pkt⟩, ⟨57, .pkt⟩, ⟨99, .pkt⟩, ⟨100, .pkt⟩, ⟨101, .pkt⟩, ⟨102, .pkt⟩, ⟨103, .pkt⟩, ⟨104, .pkt⟩, ⟨105, .pkt⟩, ⟨106, .pkt⟩, ⟨107, .pkt⟩, ⟨108, .pkt⟩, ⟨58, .pkt⟩, ⟨59, .pkt⟩, ⟨60, .lit⟩, ⟨61, .lit⟩, ⟨62, .pkt⟩, ⟨63, .pkt⟩, ⟨64, .pkt⟩, ⟨109, .art⟩, ⟨110, .ust⟩, ⟨111, .ust⟩, ⟨112, .ust⟩, ⟨113, .ust⟩, ⟨114, .ust⟩, ⟨115, .art⟩, ⟨116, .art⟩, ⟨117, .art⟩, ⟨118, .ust⟩, ⟨119, .ust⟩]
  refs := [⟨14, 111⟩, ⟨14, 116⟩, ⟨15, 116⟩, ⟨26, 5⟩, ⟨27, 4⟩, ⟨38, 109⟩, ⟨43, 124⟩, ⟨46, 9⟩, ⟨48, 9⟩, ⟨51, 131⟩, ⟨51, 0⟩, ⟨58, 9⟩, ⟨58, 110⟩, ⟨58, 9⟩, ⟨58, 110⟩, ⟨60, 4⟩, ⟨60, 110⟩, ⟨60, 115⟩, ⟨60, 10⟩, ⟨60, 110⟩, ⟨60, 115⟩, ⟨60, 5⟩, ⟨61, 53⟩, ⟨71, 124⟩, ⟨85, 124⟩, ⟨94, 1⟩, ⟨94, 1⟩, ⟨97, 117⟩, ⟨99, 115⟩, ⟨101, 9⟩, ⟨125, 2⟩, ⟨129, 122⟩, ⟨137, 131⟩]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := by decide +kernel

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141]

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := [⟨11, 142⟩, ⟨12, 143⟩, ⟨13, 144⟩, ⟨14, 145⟩, ⟨18, 146⟩, ⟨20, 147⟩, ⟨20, 148⟩, ⟨20, 149⟩, ⟨20, 150⟩, ⟨20, 151⟩, ⟨21, 152⟩, ⟨24, 153⟩, ⟨24, 154⟩, ⟨25, 155⟩, ⟨25, 156⟩, ⟨26, 157⟩, ⟨26, 158⟩, ⟨26, 159⟩, ⟨27, 160⟩, ⟨27, 161⟩, ⟨27, 162⟩, ⟨27, 163⟩, ⟨28, 164⟩, ⟨29, 165⟩, ⟨33, 166⟩, ⟨33, 167⟩, ⟨33, 168⟩, ⟨33, 169⟩, ⟨34, 170⟩, ⟨35, 171⟩, ⟨35, 172⟩, ⟨35, 173⟩, ⟨35, 174⟩, ⟨35, 175⟩, ⟨38, 176⟩, ⟨39, 177⟩, ⟨40, 178⟩, ⟨41, 179⟩, ⟨42, 180⟩, ⟨42, 178⟩, ⟨42, 181⟩, ⟨43, 182⟩, ⟨43, 183⟩, ⟨43, 171⟩, ⟨43, 172⟩, ⟨43, 184⟩, ⟨46, 185⟩, ⟨47, 186⟩, ⟨47, 187⟩, ⟨47, 188⟩, ⟨48, 189⟩, ⟨56, 190⟩, ⟨56, 191⟩, ⟨56, 192⟩, ⟨56, 193⟩, ⟨56, 194⟩, ⟨56, 195⟩, ⟨56, 190⟩, ⟨56, 193⟩, ⟨56, 191⟩, ⟨56, 196⟩, ⟨56, 197⟩, ⟨56, 198⟩, ⟨56, 192⟩, ⟨56, 199⟩, ⟨56, 195⟩, ⟨56, 200⟩, ⟨56, 201⟩, ⟨56, 200⟩, ⟨56, 202⟩, ⟨56, 194⟩, ⟨56, 203⟩, ⟨56, 204⟩, ⟨56, 205⟩, ⟨58, 206⟩, ⟨58, 206⟩, ⟨60, 207⟩, ⟨60, 145⟩, ⟨60, 208⟩, ⟨60, 206⟩, ⟨64, 209⟩, ⟨64, 210⟩, ⟨64, 209⟩, ⟨64, 211⟩, ⟨64, 210⟩, ⟨64, 212⟩, ⟨67, 213⟩, ⟨67, 213⟩, ⟨67, 214⟩, ⟨67, 215⟩, ⟨67, 214⟩, ⟨67, 215⟩, ⟨68, 216⟩, ⟨68, 217⟩, ⟨70, 218⟩, ⟨70, 218⟩, ⟨70, 219⟩, ⟨70, 220⟩, ⟨71, 221⟩, ⟨71, 220⟩, ⟨71, 222⟩, ⟨71, 223⟩, ⟨71, 219⟩, ⟨71, 224⟩, ⟨72, 225⟩, ⟨73, 226⟩, ⟨73, 227⟩, ⟨73, 228⟩, ⟨74, 229⟩, ⟨74, 230⟩, ⟨74, 231⟩, ⟨74, 232⟩, ⟨74, 233⟩, ⟨76, 234⟩, ⟨76, 235⟩, ⟨76, 236⟩, ⟨76, 237⟩, ⟨76, 238⟩, ⟨76, 234⟩, ⟨76, 236⟩, ⟨76, 235⟩, ⟨76, 239⟩, ⟨76, 152⟩, ⟨76, 240⟩, ⟨76, 241⟩, ⟨76, 201⟩, ⟨77, 242⟩, ⟨81, 243⟩, ⟨81, 243⟩, ⟨81, 244⟩, ⟨81, 245⟩, ⟨81, 246⟩, ⟨83, 247⟩, ⟨83, 248⟩, ⟨83, 249⟩, ⟨83, 247⟩, ⟨83, 248⟩, ⟨83, 249⟩, ⟨83, 250⟩, ⟨85, 251⟩, ⟨85, 252⟩, ⟨85, 253⟩, ⟨85, 254⟩, ⟨85, 255⟩, ⟨85, 251⟩, ⟨85, 252⟩, ⟨85, 256⟩, ⟨85, 253⟩, ⟨85, 254⟩, ⟨85, 257⟩, ⟨85, 258⟩, ⟨85, 184⟩, ⟨85, 259⟩, ⟨85, 184⟩, ⟨89, 260⟩, ⟨91, 261⟩, ⟨92, 262⟩, ⟨94, 263⟩, ⟨94, 261⟩, ⟨94, 264⟩, ⟨94, 265⟩, ⟨94, 266⟩, ⟨94, 267⟩, ⟨94, 268⟩, ⟨94, 269⟩, ⟨94, 268⟩, ⟨95, 270⟩, ⟨95, 271⟩, ⟨95, 251⟩, ⟨95, 252⟩, ⟨95, 270⟩, ⟨95, 271⟩, ⟨95, 251⟩, ⟨95, 252⟩, ⟨95, 272⟩, ⟨95, 273⟩, ⟨95, 274⟩, ⟨96, 172⟩, ⟨97, 275⟩, ⟨97, 275⟩, ⟨97, 276⟩, ⟨99, 277⟩, ⟨99, 278⟩, ⟨99, 279⟩, ⟨99, 280⟩, ⟨99, 281⟩, ⟨101, 282⟩, ⟨101, 283⟩, ⟨101, 284⟩, ⟨101, 285⟩, ⟨102, 286⟩, ⟨102, 287⟩, ⟨102, 288⟩, ⟨102, 289⟩, ⟨102, 260⟩, ⟨102, 286⟩, ⟨102, 287⟩, ⟨102, 289⟩, ⟨102, 260⟩, ⟨102, 288⟩, ⟨102, 159⟩, ⟨110, 290⟩, ⟨110, 291⟩, ⟨110, 292⟩, ⟨111, 223⟩, ⟨111, 293⟩, ⟨111, 294⟩, ⟨112, 292⟩, ⟨112, 295⟩, ⟨112, 296⟩, ⟨114, 297⟩]
-- usterka: art. 5 ust. 1 pkt 1 -> art. 33
-- usterka: art. 5 ust. 1 pkt 2 -> art. 300 § 2
-- usterka: art. 5 ust. 1 pkt 3 -> art. 1 pkt 1
-- usterka: art. 5 ust. 1 pkt 4 -> art. 4 ust. 2
-- usterka: art. 5 ust. 1 pkt 8 -> art. 74 ust. 3
-- usterka: art. 5 ust. 1 pkt 10 -> art. 239
-- usterka: art. 5 ust. 1 pkt 10 -> art. 243
-- usterka: art. 5 ust. 1 pkt 10 -> art. 244 ust. 1
-- usterka: art. 5 ust. 1 pkt 10 -> art. 240 (z: art. 239, 240, 24)
-- usterka: art. 5 ust. 1 pkt 10 -> art. 24 (z: art. 239, 240, 24)
-- usterka: art. 5 ust. 1 pkt 11 -> art. 30 ust. 1
-- usterka: art. 5 ust. 1 pkt 14 -> art. 45^2 ust. 2
-- usterka: art. 5 ust. 1 pkt 14 -> art. 45^3 ust. 3
-- usterka: art. 5 ust. 1 pkt 15 -> art. 52 ust. 1
-- usterka: art. 5 ust. 1 pkt 15 -> art. 53 ust. 1
-- usterka: art. 5 ust. 1 pkt 16 -> art. 37a
-- usterka: art. 5 ust. 1 pkt 16 -> art. 37b (z: art. 37a, 37b, 43, 4)
-- usterka: art. 5 ust. 1 pkt 16 -> art. 43 (z: art. 37a, 37b, 43, 4)
-- usterka: art. 5 ust. 1 pkt 17 -> art. 26 ust. 2
-- usterka: art. 5 ust. 1 pkt 17 -> art. 27 ust. 1
-- usterka: art. 5 ust. 1 pkt 17 -> art. 31
-- usterka: art. 5 ust. 1 pkt 17 -> art. 32 (z: art. 31, 32, 3)
-- usterka: art. 5 ust. 1 pkt 18 -> art. 57 ust. 1a
-- usterka: art. 5 ust. 1 pkt 19 -> art. 27a ust. 2
-- usterka: art. 5 ust. 1 pkt 23 -> art. 90f ust. 2
-- usterka: art. 5 ust. 1 pkt 23 -> art. 90g
-- usterka: art. 5 ust. 1 pkt 23 -> art. 90h ust. 2
-- usterka: art. 5 ust. 1 pkt 23 -> art. 90i ust. 2
-- usterka: art. 5 ust. 1 pkt 24 -> art. 75a ust. 2
-- usterka: art. 5 ust. 1 pkt 25 -> art. 117 § 2
-- usterka: art. 5 ust. 1 pkt 25 -> art. 118 § 2
-- usterka: art. 5 ust. 1 pkt 25 -> art. 119 § 2
-- usterka: art. 5 ust. 1 pkt 25 -> art. 119a § 3
-- usterka: art. 5 ust. 1 pkt 25 -> art. 122 § 2
-- usterka: art. 5 ust. 1 pkt 28 -> art. 66
-- usterka: art. 5 ust. 1 pkt 29 -> art. 42 ust. 2
-- usterka: art. 5 ust. 1 pkt 30 -> art. 23 ust. 2
-- usterka: art. 5 ust. 1 pkt 31 -> art. 18 ust. 1
-- usterka: art. 5 ust. 1 pkt 32 -> art. 22 ust. 2
-- usterka: art. 5 ust. 1 pkt 32 -> art. 23 ust. 2
-- usterka: art. 5 ust. 1 pkt 32 -> art. 24 ust. 2
-- usterka: art. 5 ust. 1 pkt 33 -> art. 115 ust. 2
-- usterka: art. 5 ust. 1 pkt 33 -> art. 116 ust. 2
-- usterka: art. 5 ust. 1 pkt 33 -> art. 117 ust. 2
-- usterka: art. 5 ust. 1 pkt 33 -> art. 118 ust. 2
-- usterka: art. 5 ust. 1 pkt 33 -> art. 120
-- usterka: art. 5 ust. 1 pkt 36 -> art. 54
-- usterka: art. 5 ust. 1 pkt 37 -> art. 38 ust. 2
-- usterka: art. 5 ust. 1 pkt 37 -> art. 39 ust. 2
-- usterka: art. 5 ust. 1 pkt 37 -> art. 40 ust. 2
-- usterka: art. 5 ust. 1 pkt 38 -> art. 53
-- usterka: art. 5 ust. 2 pkt 3 -> art. 300 § 1
-- usterka: art. 5 ust. 2 pkt 3 -> art. 301
-- usterka: art. 5 ust. 2 pkt 3 -> art. 303
-- usterka: art. 5 ust. 2 pkt 3 -> art. 482 § 1
-- usterka: art. 5 ust. 2 pkt 3 -> art. 483
-- usterka: art. 5 ust. 2 pkt 3 -> art. 485
-- usterka: art. 5 ust. 2 pkt 3 -> art. 300 § 1
-- usterka: art. 5 ust. 2 pkt 3 -> art. 482 § 1
-- usterka: art. 5 ust. 2 pkt 3 -> art. 301
-- usterka: art. 5 ust. 2 pkt 3 -> art. 302 § 1
-- usterka: art. 5 ust. 2 pkt 3 -> art. 484 § 1
-- usterka: art. 5 ust. 2 pkt 3 -> art. 302 § 2
-- usterka: art. 5 ust. 2 pkt 3 -> art. 303
-- usterka: art. 5 ust. 2 pkt 3 -> art. 484 § 2
-- usterka: art. 5 ust. 2 pkt 3 -> art. 485
-- usterka: art. 5 ust. 2 pkt 3 -> art. 304
-- usterka: art. 5 ust. 2 pkt 3 -> art. 30 (z: art. 301, 30)
-- usterka: art. 5 ust. 2 pkt 3 -> art. 304 (z: art. 303, 304)
-- usterka: art. 5 ust. 2 pkt 3 -> art. 48 (z: art. 483, 48)
-- usterka: art. 5 ust. 2 pkt 3 -> art. 483 (z: art. 304, 483, 486, 487 i 488)
-- usterka: art. 5 ust. 2 pkt 3 -> art. 486 (z: art. 304, 483, 486, 487 i 488)
-- usterka: art. 5 ust. 2 pkt 3 -> art. 487 (z: art. 304, 483, 486, 487 i 488)
-- usterka: art. 5 ust. 2 pkt 3 -> art. 488 (z: art. 304, 483, 486, 487 i 488)
-- usterka: art. 5 ust. 2 pkt 5 -> art. 4 ust. 1
-- usterka: art. 5 ust. 2 pkt 5 -> art. 4 ust. 1
-- usterka: art. 5 ust. 2 pkt 6 lit. a -> art. 3 ust. 1
-- usterka: art. 5 ust. 2 pkt 6 lit. a -> art. 4 ust. 2
-- usterka: art. 5 ust. 2 pkt 6 lit. a -> art. 3 ust. 2
-- usterka: art. 5 ust. 2 pkt 6 lit. a -> art. 4 ust. 1
-- usterka: art. 5 ust. 2 pkt 9 -> art. 74 ust. 1
-- usterka: art. 5 ust. 2 pkt 9 -> art. 75
-- usterka: art. 5 ust. 2 pkt 9 -> art. 74 ust. 1
-- usterka: art. 5 ust. 2 pkt 9 -> art. 74 ust. 2
-- usterka: art. 5 ust. 2 pkt 9 -> art. 75
-- usterka: art. 5 ust. 2 pkt 9 -> art. 76 ust. 1
-- usterka: art. 5 ust. 2 pkt 11 lit. a -> art. 224
-- usterka: art. 5 ust. 2 pkt 11 lit. a -> art. 224
-- usterka: art. 5 ust. 2 pkt 11 lit. a -> art. 228
-- usterka: art. 5 ust. 2 pkt 11 lit. a -> art. 236
-- usterka: art. 5 ust. 2 pkt 11 lit. a -> art. 228 (z: art. 224, 228 i 236)
-- usterka: art. 5 ust. 2 pkt 11 lit. a -> art. 236 (z: art. 224, 228 i 236)
-- usterka: art. 5 ust. 2 pkt 11 lit. b -> art. 241 ust. 1
-- usterka: art. 5 ust. 2 pkt 11 lit. b -> art. 242
-- usterka: art. 5 ust. 2 pkt 13 -> art. 121 ust. 1
-- usterka: art. 5 ust. 2 pkt 13 -> art. 121 ust. 1
-- usterka: art. 5 ust. 2 pkt 13 -> art. 123 ust. 2
-- usterka: art. 5 ust. 2 pkt 13 -> art. 123 ust. 1
-- usterka: art. 5 ust. 2 pkt 14 -> art. 123
-- usterka: art. 5 ust. 2 pkt 14 -> art. 123 ust. 1
-- usterka: art. 5 ust. 2 pkt 14 -> art. 124 ust. 1
-- usterka: art. 5 ust. 2 pkt 14 -> art. 125
-- usterka: art. 5 ust. 2 pkt 14 -> art. 123 ust. 2
-- usterka: art. 5 ust. 2 pkt 14 -> art. 124 ust. 2
-- usterka: art. 5 ust. 2 pkt 15 -> art. 45^2 ust. 1
-- usterka: art. 5 ust. 2 pkt 16 -> art. 52 ust. 2
-- usterka: art. 5 ust. 2 pkt 16 -> art. 53 ust. 2
-- usterka: art. 5 ust. 2 pkt 16 -> art. 54 ust. 2
-- usterka: art. 5 ust. 2 pkt 17 -> art. 44 ust. 1
-- usterka: art. 5 ust. 2 pkt 17 -> art. 45
-- usterka: art. 5 ust. 2 pkt 17 -> art. 46 ust. 1
-- usterka: art. 5 ust. 2 pkt 17 -> art. 47
-- usterka: art. 5 ust. 2 pkt 17 -> art. 49 (z: art. 47-49)
-- usterka: art. 5 ust. 2 pkt 18 lit. a -> art. 26 ust. 1
-- usterka: art. 5 ust. 2 pkt 18 lit. a -> art. 27 ust. 2
-- usterka: art. 5 ust. 2 pkt 18 lit. a -> art. 28
-- usterka: art. 5 ust. 2 pkt 18 lit. a -> art. 29 ust. 2
-- usterka: art. 5 ust. 2 pkt 18 lit. a -> art. 30 ust. 2
-- usterka: art. 5 ust. 2 pkt 18 lit. a -> art. 26 ust. 1
-- usterka: art. 5 ust. 2 pkt 18 lit. a -> art. 28
-- usterka: art. 5 ust. 2 pkt 18 lit. a -> art. 27 ust. 2
-- usterka: art. 5 ust. 2 pkt 18 lit. a -> art. 29 ust. 1
-- usterka: art. 5 ust. 2 pkt 18 lit. a -> art. 30 ust. 1
-- usterka: art. 5 ust. 2 pkt 18 lit. a -> art. 30 ust. 3
-- usterka: art. 5 ust. 2 pkt 18 lit. a -> art. 29 ust. 3
-- usterka: art. 5 ust. 2 pkt 18 lit. a -> art. 30 (z: art. 28-30)
-- usterka: art. 5 ust. 2 pkt 18 lit. b -> art. 33 ust. 2
-- usterka: art. 5 ust. 2 pkt 22 -> art. 25e
-- usterka: art. 5 ust. 2 pkt 22 -> art. 25e
-- usterka: art. 5 ust. 2 pkt 22 -> art. 25f
-- usterka: art. 5 ust. 2 pkt 22 -> art. 25g
-- usterka: art. 5 ust. 2 pkt 22 -> art. 25 (z: art. 25e-25)
-- usterka: art. 5 ust. 2 pkt 24 -> art. 90f ust. 1
-- usterka: art. 5 ust. 2 pkt 24 -> art. 90h ust. 1
-- usterka: art. 5 ust. 2 pkt 24 -> art. 90i ust. 1
-- usterka: art. 5 ust. 2 pkt 24 -> art. 90f ust. 1
-- usterka: art. 5 ust. 2 pkt 24 -> art. 90h ust. 1
-- usterka: art. 5 ust. 2 pkt 24 -> art. 90i ust. 1
-- usterka: art. 5 ust. 2 pkt 24 -> art. 90j ust. 1
-- usterka: art. 5 ust. 2 pkt 26 -> art. 117 § 1
-- usterka: art. 5 ust. 2 pkt 26 -> art. 118 § 1
-- usterka: art. 5 ust. 2 pkt 26 -> art. 119 § 1
-- usterka: art. 5 ust. 2 pkt 26 -> art. 119a § 1
-- usterka: art. 5 ust. 2 pkt 26 -> art. 119b
-- usterka: art. 5 ust. 2 pkt 26 -> art. 117 § 1
-- usterka: art. 5 ust. 2 pkt 26 -> art. 118 § 1
-- usterka: art. 5 ust. 2 pkt 26 -> art. 119a § 2
-- usterka: art. 5 ust. 2 pkt 26 -> art. 119 § 1
-- usterka: art. 5 ust. 2 pkt 26 -> art. 119a § 1
-- usterka: art. 5 ust. 2 pkt 26 -> art. 119b § 1
-- usterka: art. 5 ust. 2 pkt 26 -> art. 119b § 2
-- usterka: art. 5 ust. 2 pkt 26 -> art. 120
-- usterka: art. 5 ust. 2 pkt 26 -> art. 122 § 1
-- usterka: art. 5 ust. 2 pkt 26 -> art. 120 (z: art. 119b, 120 i 12)
-- usterka: art. 5 ust. 2 pkt 30 -> art. 42 ust. 1
-- usterka: art. 5 ust. 2 pkt 32 -> art. 23 ust. 1
-- usterka: art. 5 ust. 2 pkt 33 -> art. 158 ust. 1
-- usterka: art. 5 ust. 2 pkt 35 -> art. 20
-- usterka: art. 5 ust. 2 pkt 35 -> art. 23 ust. 1
-- usterka: art. 5 ust. 2 pkt 35 -> art. 20 ust. 1
-- usterka: art. 5 ust. 2 pkt 35 -> art. 22 ust. 1
-- usterka: art. 5 ust. 2 pkt 35 -> art. 20 ust. 2
-- usterka: art. 5 ust. 2 pkt 35 -> art. 22 ust. 3
-- usterka: art. 5 ust. 2 pkt 35 -> art. 21
-- usterka: art. 5 ust. 2 pkt 35 -> art. 24 ust. 1
-- usterka: art. 5 ust. 2 pkt 35 -> art. 21 (z: art. 20, 21, 2)
-- usterka: art. 5 ust. 2 pkt 36 -> art. 115 ust. 1
-- usterka: art. 5 ust. 2 pkt 36 -> art. 116 ust. 1
-- usterka: art. 5 ust. 2 pkt 36 -> art. 117 ust. 1
-- usterka: art. 5 ust. 2 pkt 36 -> art. 118 ust. 1
-- usterka: art. 5 ust. 2 pkt 36 -> art. 115 ust. 1
-- usterka: art. 5 ust. 2 pkt 36 -> art. 116 ust. 1
-- usterka: art. 5 ust. 2 pkt 36 -> art. 117 ust. 1
-- usterka: art. 5 ust. 2 pkt 36 -> art. 118 ust. 1
-- usterka: art. 5 ust. 2 pkt 36 -> art. 115 ust. 3
-- usterka: art. 5 ust. 2 pkt 36 -> art. 116 ust. 4
-- usterka: art. 5 ust. 2 pkt 36 -> art. 119
-- usterka: art. 5 ust. 2 pkt 37 -> art. 118 ust. 2
-- usterka: art. 5 ust. 2 pkt 38 -> art. 90
-- usterka: art. 5 ust. 2 pkt 38 -> art. 90
-- usterka: art. 5 ust. 2 pkt 38 -> art. 91
-- usterka: art. 5 ust. 2 pkt 40 -> art. 77
-- usterka: art. 5 ust. 2 pkt 40 -> art. 77 ust. 1
-- usterka: art. 5 ust. 2 pkt 40 -> art. 78 ust. 1
-- usterka: art. 5 ust. 2 pkt 40 -> art. 78 ust. 2
-- usterka: art. 5 ust. 2 pkt 40 -> art. 79
-- usterka: art. 5 ust. 2 pkt 42 -> art. 56
-- usterka: art. 5 ust. 2 pkt 42 -> art. 56 ust. 1
-- usterka: art. 5 ust. 2 pkt 42 -> art. 56 ust. 2
-- usterka: art. 5 ust. 2 pkt 42 -> art. 57
-- usterka: art. 5 ust. 2 pkt 43 -> art. 38 ust. 1
-- usterka: art. 5 ust. 2 pkt 43 -> art. 39 ust. 1
-- usterka: art. 5 ust. 2 pkt 43 -> art. 40 ust. 1
-- usterka: art. 5 ust. 2 pkt 43 -> art. 41
-- usterka: art. 5 ust. 2 pkt 43 -> art. 42 ust. 1
-- usterka: art. 5 ust. 2 pkt 43 -> art. 38 ust. 1
-- usterka: art. 5 ust. 2 pkt 43 -> art. 39 ust. 1
-- usterka: art. 5 ust. 2 pkt 43 -> art. 41
-- usterka: art. 5 ust. 2 pkt 43 -> art. 42 ust. 1
-- usterka: art. 5 ust. 2 pkt 43 -> art. 40 ust. 1
-- usterka: art. 5 ust. 2 pkt 43 -> art. 43
-- usterka: art. 6 ust. 1 -> art. 142
-- usterka: art. 6 ust. 1 -> art. 141a
-- usterka: art. 6 ust. 1 -> art. 144 (z: art. 142-144)
-- usterka: art. 6 ust. 2 -> art. 125
-- usterka: art. 6 ust. 2 -> art. 124a
-- usterka: art. 6 ust. 2 -> art. 127 (z: art. 125-127)
-- usterka: art. 6 ust. 3 -> art. 144
-- usterka: art. 6 ust. 3 -> art. 143a
-- usterka: art. 6 ust. 3 -> art. 146 (z: art. 144-146)
-- usterka: art. 6 ust. 5 -> art. 58a

theorem faults_broken : ∀ r ∈ faults, act.broken r := by decide +kernel

end PlLaw.Acts.DU_1997_554

import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1989/192: Ustawa z dnia 30 maja 1989 r. o zmianie upoważnień do wydawania aktów wykonawczych. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 1989-05-30), aktualnosc: tj_nieaktualny.

namespace PlLaw.Acts.DU_1989_192
open PlLaw

def act : Act where
  eli := "DU/1989/192"
  title := "Ustawa z dnia 30 maja 1989 r. o zmianie upoważnień do wydawania aktów wykonawczych."
  addrs := #["art. 1", "art. 2", "art. 2 pkt 1", "art. 2 pkt 2", "art. 3", "art. 4", "art. 4 pkt 1", "art. 4 pkt 2", "art. 4 pkt 3", "art. 5", "art. 6", "art. 7", "art. 8", "art. 9", "art. 10", "art. 10 pkt 1", "art. 10 pkt 2", "art. 11", "art. 12", "art. 13", "art. 13 pkt 1", "art. 13 pkt 2", "art. 13 pkt 3", "art. 13 pkt 4", "art. 13 pkt 5", "art. 14", "art. 14 pkt 1", "art. 14 pkt 2", "art. 15", "art. 15 pkt 1", "art. 15 pkt 2", "art. 15 pkt 3", "art. 16", "art. 16 pkt 1", "art. 16 pkt 2", "art. 16 pkt 3", "art. 17", "art. 18", "art. 19", "art. 20", "art. 20 pkt 1", "art. 20 pkt 2", "art. 20 pkt 3", "art. 21", "art. 22", "art. 23", "art. 23 pkt 1", "art. 23 pkt 2", "art. 23 pkt 3", "art. 23 pkt 4", "art. 24", "art. 25", "art. 25 pkt 1", "art. 25 pkt 2", "art. 25 pkt 3", "art. 26", "art. 27", "art. 27 pkt 1", "art. 27 pkt 2", "art. 28", "art. 28 pkt 1", "art. 28 pkt 1 lit. a", "art. 28 pkt 1 lit. b", "art. 28 pkt 2", "art. 29", "art. 29 pkt 1", "art. 29 pkt 2", "art. 29 pkt 3", "art. 29 pkt 4", "art. 29 pkt 5", "art. 29 pkt 5 lit. a", "art. 29 pkt 5 lit. b", "art. 29 pkt 6", "art. 30", "art. 31", "art. 31 pkt 1", "art. 31 pkt 2", "art. 31 pkt 2 lit. a", "art. 31 pkt 2 lit. b", "art. 32", "art. 33", "art. 34", "art. 34 pkt 1", "art. 34 pkt 2", "art. 35", "art. 36", "art. 37", "art. 38", "art. 38 pkt 1", "art. 38 pkt 2", "art. 38 pkt 3", "art. 39", "art. 40", "art. 41", "art. 42", "art. 43", "art. 43 pkt 1", "art. 43 pkt 2", "art. 44", "art. 45", "art. 46", "art. 46 pkt 1", "art. 46 pkt 2", "art. 46 pkt 3", "art. 47", "art. 48", "art. 49", "art. 49 pkt 1", "art. 49 pkt 2", "art. 49 pkt 3", "art. 49 pkt 4", "art. 49 pkt 5", "art. 49 pkt 6", "art. 49 pkt 7", "art. 50", "art. 51", "art. 52", "art. 53", "art. 53 pkt 1", "art. 53 pkt 2", "art. 53 pkt 3", "art. 53 pkt 4", "art. 53 pkt 4 lit. a", "art. 53 pkt 4 lit. b", "art. 53 pkt 5", "art. 54", "art. 55", "art. 55 pkt 1", "art. 55 pkt 2", "art. 56", "art. 57", "art. 58", "art. 59", "art. 60", "art. 61", "art. 61 pkt 1", "art. 61 pkt 2", "art. 62", "art. 62 pkt 1", "art. 62 pkt 2", "art. 62 pkt 3", "art. 63", "art. 63 pkt 1", "art. 63 pkt 2", "art. 63 pkt 3", "art. 63 pkt 3 lit. a", "art. 63 pkt 3 lit. b", "art. 64", "art. 65", "art. 66", "art. 67", "art. 68", "art. 69", "art. 70", "art. 71", "art. 71 pkt 1", "art. 71 pkt 2", "art. 72", "art. 73", "art. 74", "art. 74 pkt 1", "art. 74 pkt 2", "art. 74 pkt 3", "art. 74 pkt 4", "art. 75", "art. 75 pkt 1", "art. 75 pkt 2", "art. 75 pkt 2 lit. a", "art. 75 pkt 2 lit. b", "art. 75 pkt 3", "art. 75 pkt 4", "art. 76", "art. 76 pkt 1", "art. 76 pkt 2", "art. 76 pkt 3", "art. 76 pkt 4", "art. 77", "art. 77 pkt 1", "art. 77 pkt 2", "art. 77 pkt 2 lit. a", "art. 77 pkt 2 lit. b", "art. 77 pkt 2 lit. c", "art. 78", "art. 79", "art. 79 pkt 1", "art. 79 pkt 2", "art. 80", "art. 81"]
  units := [⟨0, .art⟩, ⟨1, .art⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .art⟩, ⟨5, .art⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .art⟩, ⟨10, .art⟩, ⟨11, .art⟩, ⟨12, .art⟩, ⟨13, .art⟩, ⟨14, .art⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .art⟩, ⟨18, .art⟩, ⟨19, .art⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .art⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .art⟩, ⟨29, .pkt⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .art⟩, ⟨33, .pkt⟩, ⟨34, .pkt⟩, ⟨35, .pkt⟩, ⟨36, .art⟩, ⟨37, .art⟩, ⟨38, .art⟩, ⟨39, .art⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .pkt⟩, ⟨43, .art⟩, ⟨44, .art⟩, ⟨45, .art⟩, ⟨46, .pkt⟩, ⟨47, .pkt⟩, ⟨48, .pkt⟩, ⟨49, .pkt⟩, ⟨50, .art⟩, ⟨51, .art⟩, ⟨52, .pkt⟩, ⟨53, .pkt⟩, ⟨54, .pkt⟩, ⟨55, .art⟩, ⟨56, .art⟩, ⟨57, .pkt⟩, ⟨58, .pkt⟩, ⟨59, .art⟩, ⟨60, .pkt⟩, ⟨61, .lit⟩, ⟨62, .lit⟩, ⟨63, .pkt⟩, ⟨64, .art⟩, ⟨65, .pkt⟩, ⟨66, .pkt⟩, ⟨67, .pkt⟩, ⟨68, .pkt⟩, ⟨69, .pkt⟩, ⟨70, .lit⟩, ⟨71, .lit⟩, ⟨72, .pkt⟩, ⟨73, .art⟩, ⟨74, .art⟩, ⟨75, .pkt⟩, ⟨76, .pkt⟩, ⟨77, .lit⟩, ⟨78, .lit⟩, ⟨79, .art⟩, ⟨80, .art⟩, ⟨81, .art⟩, ⟨82, .pkt⟩, ⟨83, .pkt⟩, ⟨84, .art⟩, ⟨85, .art⟩, ⟨86, .art⟩, ⟨87, .art⟩, ⟨88, .pkt⟩, ⟨89, .pkt⟩, ⟨90, .pkt⟩, ⟨91, .art⟩, ⟨92, .art⟩, ⟨93, .art⟩, ⟨94, .art⟩, ⟨95, .art⟩, ⟨96, .pkt⟩, ⟨97, .pkt⟩, ⟨98, .art⟩, ⟨99, .art⟩, ⟨100, .art⟩, ⟨101, .pkt⟩, ⟨102, .pkt⟩, ⟨103, .pkt⟩, ⟨104, .art⟩, ⟨105, .art⟩, ⟨106, .art⟩, ⟨107, .pkt⟩, ⟨108, .pkt⟩, ⟨109, .pkt⟩, ⟨110, .pkt⟩, ⟨111, .pkt⟩, ⟨112, .pkt⟩, ⟨113, .pkt⟩, ⟨114, .art⟩, ⟨115, .art⟩, ⟨116, .art⟩, ⟨117, .art⟩, ⟨118, .pkt⟩, ⟨119, .pkt⟩, ⟨120, .pkt⟩, ⟨121, .pkt⟩, ⟨122, .lit⟩, ⟨123, .lit⟩, ⟨124, .pkt⟩, ⟨125, .art⟩, ⟨126, .art⟩, ⟨127, .pkt⟩, ⟨128, .pkt⟩, ⟨129, .art⟩, ⟨130, .art⟩, ⟨131, .art⟩, ⟨132, .art⟩, ⟨133, .art⟩, ⟨134, .art⟩, ⟨135, .pkt⟩, ⟨136, .pkt⟩, ⟨137, .art⟩, ⟨138, .pkt⟩, ⟨139, .pkt⟩, ⟨140, .pkt⟩, ⟨141, .art⟩, ⟨142, .pkt⟩, ⟨143, .pkt⟩, ⟨144, .pkt⟩, ⟨145, .lit⟩, ⟨146, .lit⟩, ⟨147, .art⟩, ⟨148, .art⟩, ⟨149, .art⟩, ⟨150, .art⟩, ⟨151, .art⟩, ⟨152, .art⟩, ⟨153, .art⟩, ⟨154, .art⟩, ⟨155, .pkt⟩, ⟨156, .pkt⟩, ⟨157, .art⟩, ⟨158, .art⟩, ⟨159, .art⟩, ⟨160, .pkt⟩, ⟨161, .pkt⟩, ⟨162, .pkt⟩, ⟨163, .pkt⟩, ⟨164, .art⟩, ⟨165, .pkt⟩, ⟨166, .pkt⟩, ⟨167, .lit⟩, ⟨168, .lit⟩, ⟨169, .pkt⟩, ⟨170, .pkt⟩, ⟨171, .art⟩, ⟨172, .pkt⟩, ⟨173, .pkt⟩, ⟨174, .pkt⟩, ⟨175, .pkt⟩, ⟨176, .art⟩, ⟨177, .pkt⟩, ⟨178, .pkt⟩, ⟨179, .lit⟩, ⟨180, .lit⟩, ⟨181, .lit⟩, ⟨182, .art⟩, ⟨183, .art⟩, ⟨184, .pkt⟩, ⟨185, .pkt⟩, ⟨186, .art⟩, ⟨187, .art⟩]
  refs := [⟨186, 0⟩, ⟨186, 98⟩, ⟨186, 99⟩, ⟨186, 100⟩, ⟨186, 104⟩, ⟨186, 105⟩, ⟨186, 106⟩, ⟨186, 114⟩, ⟨186, 115⟩, ⟨186, 116⟩, ⟨186, 117⟩, ⟨186, 125⟩, ⟨186, 126⟩, ⟨186, 129⟩, ⟨186, 130⟩, ⟨186, 131⟩, ⟨186, 132⟩, ⟨186, 133⟩, ⟨186, 134⟩, ⟨186, 137⟩, ⟨186, 141⟩, ⟨186, 147⟩, ⟨186, 148⟩, ⟨186, 149⟩, ⟨186, 150⟩, ⟨186, 151⟩, ⟨186, 152⟩, ⟨186, 153⟩, ⟨186, 154⟩, ⟨186, 157⟩, ⟨186, 158⟩, ⟨186, 159⟩, ⟨186, 164⟩, ⟨186, 171⟩, ⟨186, 176⟩, ⟨186, 182⟩, ⟨186, 183⟩]
  repealed := []
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187]

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := []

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

/-- Akt jest poprawny: listy w postaci kanonicznej, odesłania istnieją i są żywe, adresy się nie powtarzają. -/
theorem sound_or_faults : act.sound own faults deadFaults :=
  (Act.sound_iff_ok act own faults deadFaults).2 (by decide +kernel)

end PlLaw.Acts.DU_1989_192

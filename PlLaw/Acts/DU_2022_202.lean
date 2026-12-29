import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2022/202: Ustawa z dnia 26 stycznia 2022 r. o szczególnych rozwiązaniach służących ochronie odbiorców paliw gazowych w związku z sytuacją na rynku gazu (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (pdf_u, wersja 2026-12-19), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2022_202
open PlLaw

def act : Act where
  eli := "DU/2022/202"
  title := "Ustawa z dnia 26 stycznia 2022 r. o szczególnych rozwiązaniach służących ochronie odbiorców paliw gazowych w związku z sytuacją na rynku gazu"
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 2", "art. 1 pkt 3", "art. 2", "art. 3", "art. 3 pkt 1", "art. 3 pkt 2", "art. 3 pkt 3", "art. 3 pkt 4", "art. 3 pkt 4 lit. a", "art. 3 pkt 4 lit. b", "art. 4", "art. 5", "art. 5 pkt 1", "art. 5 pkt 2", "art. 6", "art. 7", "art. 8", "art. 8 ust. 1", "art. 8 ust. 2", "art. 8 ust. 2 pkt 1", "art. 8 ust. 2 pkt 2", "art. 8 ust. 2 pkt 3", "art. 8 ust. 2 pkt 4", "art. 8 ust. 2 pkt 5", "art. 8 ust. 2 pkt 6", "art. 8 ust. 2 pkt 7", "art. 8 ust. 2 pkt 8", "art. 8 ust. 2 pkt 9", "art. 8 ust. 2 pkt 10", "art. 8 ust. 2 pkt 11", "art. 8 ust. 2 pkt 12", "art. 8 ust. 3", "art. 8 ust. 4", "art. 8 ust. 5", "art. 9", "art. 9 ust. 1", "art. 9 ust. 2", "art. 9 ust. 3", "art. 9 ust. 4", "art. 9 ust. 5", "art. 9 ust. 6", "art. 9 ust. 7", "art. 10", "art. 10 ust. 1", "art. 10 ust. 2", "art. 10 ust. 3", "art. 10 ust. 4", "art. 10 ust. 5", "art. 10 ust. 6", "art. 11", "art. 11 ust. 1", "art. 11 ust. 2", "art. 11 ust. 2 pkt 1", "art. 11 ust. 2 pkt 2", "art. 11 ust. 3", "art. 11 ust. 4", "art. 11 ust. 4 pkt 1", "art. 11 ust. 4 pkt 2", "art. 11 ust. 5", "art. 11 ust. 6", "art. 11 ust. 7", "art. 11 ust. 7 pkt 1", "art. 11 ust. 7 pkt 2", "art. 11 ust. 7 pkt 3", "art. 11 ust. 7 pkt 4", "art. 11 ust. 8", "art. 11 ust. 9", "art. 11 ust. 10", "art. 11 ust. 11", "art. 11 ust. 11 pkt 1", "art. 11 ust. 11 pkt 2", "art. 11 ust. 12", "art. 11 ust. 13", "art. 11 ust. 14", "art. 11 ust. 15", "art. 12", "art. 12 ust. 1", "art. 12 ust. 2", "art. 12 ust. 3", "art. 12 ust. 4", "art. 12 ust. 5", "art. 12 ust. 6", "art. 13", "art. 13a", "art. 13a ust. 1", "art. 13a ust. 2", "art. 13a ust. 3", "art. 14", "art. 14 ust. 1", "art. 14 ust. 1 pkt 1", "art. 14 ust. 1 pkt 2", "art. 14 ust. 1 pkt 2 lit. a", "art. 14 ust. 1 pkt 2 lit. b", "art. 14 ust. 1 pkt 2 lit. c", "art. 14 ust. 1 pkt 2 lit. d", "art. 14 ust. 1 pkt 2 lit. e", "art. 14 ust. 1a", "art. 14 ust. 2", "art. 14 ust. 3", "art. 14 ust. 4", "art. 14 ust. 5", "art. 14 ust. 5a", "art. 14 ust. 6", "art. 14 ust. 7", "art. 14 ust. 8", "art. 14 ust. 9", "art. 14 ust. 10", "art. 14a", "art. 14a ust. 1", "art. 14a ust. 1 pkt 1", "art. 14a ust. 1 pkt 2", "art. 14a ust. 1 pkt 3", "art. 14a ust. 2", "art. 14a ust. 3", "art. 14a ust. 4", "art. 14a ust. 5", "art. 14b", "art. 14b ust. 1", "art. 14b ust. 1 pkt 1", "art. 14b ust. 1 pkt 2", "art. 14b ust. 1 pkt 2 lit. a", "art. 14b ust. 1 pkt 2 lit. b", "art. 14b ust. 1 pkt 2 lit. c", "art. 14b ust. 1 pkt 2 lit. d", "art. 14b ust. 1 pkt 2 lit. e", "art. 14b ust. 2", "art. 14b ust. 3", "art. 14b ust. 4", "art. 14b ust. 4 pkt 1", "art. 14b ust. 4 pkt 1 lit. a", "art. 14b ust. 4 pkt 1 lit. b", "art. 14b ust. 4 pkt 1 lit. c", "art. 14b ust. 4 pkt 2", "art. 14b ust. 4 pkt 2 lit. a", "art. 14b ust. 4 pkt 2 lit. b", "art. 14b ust. 4 pkt 2 lit. c", "art. 14b ust. 5", "art. 14b ust. 6", "art. 14b ust. 6 pkt 1", "art. 14b ust. 6 pkt 2", "art. 14b ust. 7", "art. 14b ust. 7 pkt 1", "art. 14b ust. 7 pkt 2", "art. 14b ust. 8", "art. 14b ust. 9", "art. 15", "art. 15 ust. 1", "art. 15 ust. 2", "art. 15 ust. 3", "art. 15 ust. 4", "art. 15 ust. 4 pkt 1", "art. 15 ust. 4 pkt 2", "art. 16", "art. 16 ust. 1", "art. 16 ust. 2", "art. 16 ust. 3", "art. 16 ust. 4", "art. 16 ust. 5", "art. 17", "art. 18", "art. 19", "art. 20", "art. 20 ust. 1", "art. 20 ust. 2", "art. 20 ust. 2 pkt 1", "art. 20 ust. 2 pkt 2", "art. 20 ust. 2 pkt 3", "art. 20 ust. 2 pkt 4", "art. 20 ust. 2a", "art. 20 ust. 3", "art. 20 ust. 4", "art. 20 ust. 5", "art. 21", "art. 21 ust. 1", "art. 21 ust. 1 pkt 1", "art. 21 ust. 1 pkt 2", "art. 21 ust. 2", "art. 21 ust. 3", "art. 21a", "art. 22"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .art⟩, ⟨5, .art⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .lit⟩, ⟨11, .lit⟩, ⟨12, .art⟩, ⟨13, .art⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .art⟩, ⟨17, .art⟩, ⟨18, .art⟩, ⟨19, .ust⟩, ⟨20, .ust⟩, ⟨21, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .pkt⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .ust⟩, ⟨34, .ust⟩, ⟨35, .ust⟩, ⟨36, .art⟩, ⟨37, .ust⟩, ⟨38, .ust⟩, ⟨39, .ust⟩, ⟨40, .ust⟩, ⟨41, .ust⟩, ⟨42, .ust⟩, ⟨43, .ust⟩, ⟨44, .art⟩, ⟨45, .ust⟩, ⟨46, .ust⟩, ⟨47, .ust⟩, ⟨48, .ust⟩, ⟨49, .ust⟩, ⟨50, .ust⟩, ⟨51, .art⟩, ⟨52, .ust⟩, ⟨53, .ust⟩, ⟨54, .pkt⟩, ⟨55, .pkt⟩, ⟨56, .ust⟩, ⟨57, .ust⟩, ⟨58, .pkt⟩, ⟨59, .pkt⟩, ⟨60, .ust⟩, ⟨61, .ust⟩, ⟨62, .ust⟩, ⟨63, .pkt⟩, ⟨64, .pkt⟩, ⟨65, .pkt⟩, ⟨66, .pkt⟩, ⟨67, .ust⟩, ⟨68, .ust⟩, ⟨69, .ust⟩, ⟨70, .ust⟩, ⟨71, .pkt⟩, ⟨72, .pkt⟩, ⟨73, .ust⟩, ⟨74, .ust⟩, ⟨75, .ust⟩, ⟨76, .ust⟩, ⟨77, .art⟩, ⟨78, .ust⟩, ⟨79, .ust⟩, ⟨80, .ust⟩, ⟨81, .ust⟩, ⟨82, .ust⟩, ⟨83, .ust⟩, ⟨84, .art⟩, ⟨85, .art⟩, ⟨86, .ust⟩, ⟨87, .ust⟩, ⟨88, .ust⟩, ⟨89, .art⟩, ⟨90, .ust⟩, ⟨91, .pkt⟩, ⟨92, .pkt⟩, ⟨93, .lit⟩, ⟨94, .lit⟩, ⟨95, .lit⟩, ⟨96, .lit⟩, ⟨97, .lit⟩, ⟨98, .ust⟩, ⟨99, .ust⟩, ⟨100, .ust⟩, ⟨101, .ust⟩, ⟨102, .ust⟩, ⟨103, .ust⟩, ⟨104, .ust⟩, ⟨105, .ust⟩, ⟨106, .ust⟩, ⟨107, .ust⟩, ⟨108, .ust⟩, ⟨109, .art⟩, ⟨110, .ust⟩, ⟨111, .pkt⟩, ⟨112, .pkt⟩, ⟨113, .pkt⟩, ⟨114, .ust⟩, ⟨115, .ust⟩, ⟨116, .ust⟩, ⟨117, .ust⟩, ⟨118, .art⟩, ⟨119, .ust⟩, ⟨120, .pkt⟩, ⟨121, .pkt⟩, ⟨122, .lit⟩, ⟨123, .lit⟩, ⟨124, .lit⟩, ⟨125, .lit⟩, ⟨126, .lit⟩, ⟨127, .ust⟩, ⟨128, .ust⟩, ⟨129, .ust⟩, ⟨130, .pkt⟩, ⟨131, .lit⟩, ⟨132, .lit⟩, ⟨133, .lit⟩, ⟨134, .pkt⟩, ⟨135, .lit⟩, ⟨136, .lit⟩, ⟨137, .lit⟩, ⟨138, .ust⟩, ⟨139, .ust⟩, ⟨140, .pkt⟩, ⟨141, .pkt⟩, ⟨142, .ust⟩, ⟨143, .pkt⟩, ⟨144, .pkt⟩, ⟨145, .ust⟩, ⟨146, .ust⟩, ⟨147, .art⟩, ⟨148, .ust⟩, ⟨149, .ust⟩, ⟨150, .ust⟩, ⟨151, .ust⟩, ⟨152, .pkt⟩, ⟨153, .pkt⟩, ⟨154, .art⟩, ⟨155, .ust⟩, ⟨156, .ust⟩, ⟨157, .ust⟩, ⟨158, .ust⟩, ⟨159, .ust⟩, ⟨160, .art⟩, ⟨161, .art⟩, ⟨162, .art⟩, ⟨163, .art⟩, ⟨164, .ust⟩, ⟨165, .ust⟩, ⟨166, .pkt⟩, ⟨167, .pkt⟩, ⟨168, .pkt⟩, ⟨169, .pkt⟩, ⟨170, .ust⟩, ⟨171, .ust⟩, ⟨172, .ust⟩, ⟨173, .ust⟩, ⟨174, .art⟩, ⟨175, .ust⟩, ⟨176, .pkt⟩, ⟨177, .pkt⟩, ⟨178, .ust⟩, ⟨179, .ust⟩, ⟨180, .art⟩, ⟨181, .art⟩]
  refs := [⟨19, 0⟩, ⟨19, 0⟩, ⟨19, 0⟩, ⟨19, 0⟩, ⟨19, 0⟩, ⟨20, 0⟩, ⟨32, 0⟩, ⟨32, 0⟩, ⟨33, 0⟩, ⟨34, 0⟩, ⟨34, 0⟩, ⟨34, 0⟩, ⟨35, 0⟩, ⟨37, 0⟩, ⟨38, 0⟩, ⟨39, 0⟩, ⟨40, 0⟩, ⟨41, 0⟩, ⟨43, 0⟩, ⟨45, 0⟩, ⟨45, 0⟩, ⟨45, 0⟩, ⟨45, 0⟩, ⟨47, 0⟩, ⟨47, 0⟩, ⟨47, 0⟩, ⟨48, 0⟩, ⟨48, 0⟩, ⟨48, 0⟩, ⟨48, 0⟩, ⟨48, 0⟩, ⟨49, 0⟩, ⟨49, 0⟩, ⟨58, 0⟩, ⟨58, 0⟩, ⟨59, 0⟩, ⟨59, 0⟩, ⟨60, 0⟩, ⟨60, 0⟩, ⟨67, 0⟩, ⟨68, 0⟩, ⟨78, 0⟩, ⟨78, 0⟩, ⟨78, 0⟩, ⟨79, 0⟩, ⟨80, 0⟩, ⟨80, 0⟩, ⟨80, 0⟩, ⟨81, 0⟩, ⟨83, 0⟩, ⟨84, 0⟩, ⟨84, 0⟩, ⟨87, 0⟩, ⟨91, 0⟩, ⟨92, 0⟩, ⟨148, 0⟩, ⟨149, 0⟩, ⟨159, 0⟩, ⟨170, 0⟩, ⟨175, 4⟩, ⟨179, 4⟩, ⟨160, 17⟩, ⟨160, 17⟩, ⟨180, 18⟩, ⟨52, 45⟩, ⟨54, 45⟩, ⟨55, 45⟩, ⟨56, 45⟩, ⟨59, 45⟩, ⟨78, 45⟩, ⟨155, 45⟩, ⟨52, 46⟩, ⟨156, 46⟩, ⟨81, 51⟩, ⟨180, 51⟩, ⟨180, 77⟩, ⟨110, 90⟩, ⟨114, 90⟩, ⟨115, 90⟩, ⟨116, 90⟩, ⟨127, 100⟩, ⟨104, 109⟩, ⟨127, 109⟩, ⟨162, 152⟩]
  repealed := []
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181]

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

/-- Numery główne artykułów, rosnąco (art. 5a i 152^6 nie wchodzą, numery z uchylonych rozdziałów wchodzą). -/
theorem art_nums_sorted : sortedB act.artNums = true := by decide +kernel

/-- `act.gaps` to dokładnie luki liczone z `act.artNums` (kolejne numery różne o więcej niż 1). -/
theorem gaps_def : gapList act.artNums = act.gaps := by decide +kernel

/-- Każda luka z `act.gaps` jest prawdziwą luką: oba końce są w akcie, a numeru między nimi nie ma. -/
theorem gaps_real : ∀ g ∈ act.gaps, act.gapAt g :=
  Act.gaps_of_check act art_nums_sorted act.gaps gaps_def

/-- Akt jest poprawny: listy w postaci kanonicznej, odesłania istnieją i są żywe, adresy się nie powtarzają. -/
theorem sound_or_faults : act.sound own faults deadFaults :=
  (Act.sound_iff_ok act own faults deadFaults).2 (by decide +kernel)

end PlLaw.Acts.DU_2022_202

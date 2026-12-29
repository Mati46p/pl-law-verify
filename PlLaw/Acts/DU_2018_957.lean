import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2018/957: Ustawa z dnia 9 maja 2018 r. o zmianie ustawy - Prawo o ruchu drogowym oraz niektórych innych ustaw (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (pdf_u, wersja 2026-12-19), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2018_957
open PlLaw

def act : Act where
  eli := "DU/2018/957"
  title := "Ustawa z dnia 9 maja 2018 r. o zmianie ustawy - Prawo o ruchu drogowym oraz niektórych innych ustaw"
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 1 lit. a", "art. 1 pkt 1 lit. b", "art. 1 pkt 2", "art. 1 pkt 3", "art. 1 pkt 4", "art. 1 pkt 4 lit. a", "art. 1 pkt 4 lit. b", "art. 1 pkt 5", "art. 1 pkt 6", "art. 1 pkt 7", "art. 1 pkt 7 lit. a", "art. 1 pkt 7 lit. b", "art. 1 pkt 8", "art. 1 pkt 9", "art. 1 pkt 9 lit. a", "art. 1 pkt 9 lit. b", "art. 1 pkt 9 lit. c", "art. 1 pkt 9 lit. d", "art. 1 pkt 9 lit. e", "art. 1 pkt 9 lit. f", "art. 1 pkt 9 lit. g", "art. 1 pkt 9 lit. h", "art. 1 pkt 9 lit. i", "art. 1 pkt 10", "art. 1 pkt 11", "art. 2", "art. 2 pkt 1", "art. 2 pkt 2", "art. 2 pkt 3", "art. 2 pkt 4", "art. 2 pkt 5", "art. 2 pkt 6", "art. 2 pkt 7", "art. 2 pkt 8", "art. 2 pkt 9", "art. 2 pkt 10", "art. 2 pkt 11", "art. 2 pkt 12", "art. 2 pkt 12 lit. a", "art. 2 pkt 12 lit. b", "art. 2 pkt 13", "art. 2 pkt 14", "art. 2 pkt 15", "art. 2 pkt 15 lit. a", "art. 2 pkt 15 lit. b", "art. 3", "art. 4", "art. 4 pkt 1", "art. 4 pkt 1 lit. a", "art. 4 pkt 1 lit. b", "art. 4 pkt 2", "art. 5", "art. 5 pkt 1", "art. 5 pkt 1 lit. a", "art. 5 pkt 1 lit. b", "art. 5 pkt 1 lit. c", "art. 5 pkt 1 lit. d", "art. 5 pkt 1 lit. e", "art. 5 pkt 2", "art. 5 pkt 3", "art. 5 pkt 4", "art. 5 pkt 4 lit. a", "art. 5 pkt 4 lit. b", "art. 5 pkt 5", "art. 5 pkt 5 lit. a", "art. 5 pkt 5 lit. b", "art. 5 pkt 6", "art. 5 pkt 7", "art. 5 pkt 8", "art. 5 pkt 9", "art. 5 pkt 10", "art. 6", "art. 6 pkt 1", "art. 6 pkt 2", "art. 6 pkt 3", "art. 6 pkt 3 lit. a", "art. 6 pkt 3 lit. b", "art. 6 pkt 4", "art. 6 pkt 5", "art. 7", "art. 7 ust. 1", "art. 7 ust. 1 pkt 1", "art. 7 ust. 1 pkt 2", "art. 7 ust. 2", "art. 8", "art. 8 ust. 1", "art. 8 ust. 2", "art. 9", "art. 9 ust. 1", "art. 9 ust. 2", "art. 10", "art. 10 ust. 1", "art. 10 ust. 2", "art. 11", "art. 11 ust. 1", "art. 11 ust. 2", "art. 12", "art. 12 ust. 1", "art. 12 ust. 2", "art. 13", "art. 13 ust. 1", "art. 13 ust. 2", "art. 13 ust. 3", "art. 13 ust. 4", "art. 13a", "art. 13a ust. 1", "art. 13a ust. 1 pkt 1", "art. 13a ust. 1 pkt 1 lit. a", "art. 13a ust. 1 pkt 1 lit. b", "art. 13a ust. 1 pkt 1 lit. c", "art. 13a ust. 1 pkt 1 lit. d", "art. 13a ust. 1 pkt 1 lit. e", "art. 13a ust. 1 pkt 1 lit. f", "art. 13a ust. 1 pkt 1 lit. g", "art. 13a ust. 1 pkt 1 lit. h", "art. 13a ust. 1 pkt 1 lit. i", "art. 13a ust. 1 pkt 1 lit. j", "art. 13a ust. 1 pkt 1 lit. k", "art. 13a ust. 1 pkt 1 lit. l", "art. 13a ust. 1 pkt 1 lit. m", "art. 13a ust. 1 pkt 1 lit. n", "art. 13a ust. 1 pkt 1 lit. o", "art. 13a ust. 1 pkt 1 lit. p", "art. 13a ust. 1 pkt 1 lit. q", "art. 13a ust. 1 pkt 1 lit. r", "art. 13a ust. 1 pkt 1 lit. s", "art. 13a ust. 1 pkt 1 lit. t", "art. 13a ust. 1 pkt 1 lit. u", "art. 13a ust. 1 pkt 1 lit. v", "art. 13a ust. 1 pkt 1 lit. w", "art. 13a ust. 1 pkt 1 lit. x", "art. 13a ust. 1 pkt 1 lit. y", "art. 13a ust. 1 pkt 1 lit. z", "art. 13a ust. 1 pkt 2", "art. 13a ust. 1 pkt 2 lit. a", "art. 13a ust. 1 pkt 2 lit. b", "art. 13a ust. 1 pkt 2 lit. c", "art. 13a ust. 1 pkt 2 lit. d", "art. 13a ust. 1 pkt 2 lit. e", "art. 13a ust. 1 pkt 2 lit. f", "art. 13a ust. 1 pkt 2 lit. g", "art. 13a ust. 1 pkt 2 lit. h", "art. 13a ust. 1 pkt 2 lit. i", "art. 13a ust. 1 pkt 2 lit. j", "art. 13a ust. 1 pkt 2 lit. k", "art. 13a ust. 1 pkt 2 lit. l", "art. 13a ust. 1 pkt 2 lit. m", "art. 13a ust. 1 pkt 2 lit. n", "art. 13a ust. 1 pkt 2 lit. o", "art. 13a ust. 1 pkt 2 lit. p", "art. 13a ust. 1 pkt 2 lit. q", "art. 13a ust. 1 pkt 2 lit. r", "art. 13a ust. 1 pkt 2 lit. s", "art. 13a ust. 1 pkt 2 lit. t", "art. 13a ust. 1 pkt 2 lit. u", "art. 13a ust. 1 pkt 2 lit. v", "art. 13a ust. 1 pkt 2 lit. w", "art. 13a ust. 1 pkt 2 lit. x", "art. 13a ust. 1 pkt 2 lit. y", "art. 13a ust. 1 pkt 2 lit. z", "art. 13a ust. 1 pkt 2 lit. za", "art. 13a ust. 1 pkt 2 lit. zb", "art. 13a ust. 1 pkt 2 lit. zc", "art. 13a ust. 1 pkt 2 lit. zd", "art. 13a ust. 1 pkt 2 lit. ze", "art. 13a ust. 2", "art. 13a ust. 3", "art. 13b", "art. 14", "art. 14 ust. 1", "art. 14 ust. 2", "art. 15", "art. 15 ust. 1", "art. 15 ust. 2", "art. 16", "art. 16a", "art. 17", "art. 17 ust. 1", "art. 17 ust. 1 pkt 1", "art. 17 ust. 1 pkt 2", "art. 17 ust. 2", "art. 18", "art. 19", "art. 19 pkt 1", "art. 19 pkt 2", "art. 19 pkt 3", "art. 19 pkt 4"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .lit⟩, ⟨3, .lit⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .lit⟩, ⟨8, .lit⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .lit⟩, ⟨13, .lit⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .lit⟩, ⟨17, .lit⟩, ⟨18, .lit⟩, ⟨19, .lit⟩, ⟨20, .lit⟩, ⟨21, .lit⟩, ⟨22, .lit⟩, ⟨23, .lit⟩, ⟨24, .lit⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .art⟩, ⟨28, .pkt⟩, ⟨29, .pkt⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .pkt⟩, ⟨34, .pkt⟩, ⟨35, .pkt⟩, ⟨36, .pkt⟩, ⟨37, .pkt⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .lit⟩, ⟨41, .lit⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .pkt⟩, ⟨45, .lit⟩, ⟨46, .lit⟩, ⟨47, .art⟩, ⟨48, .art⟩, ⟨49, .pkt⟩, ⟨50, .lit⟩, ⟨51, .lit⟩, ⟨52, .pkt⟩, ⟨53, .art⟩, ⟨54, .pkt⟩, ⟨55, .lit⟩, ⟨56, .lit⟩, ⟨57, .lit⟩, ⟨58, .lit⟩, ⟨59, .lit⟩, ⟨60, .pkt⟩, ⟨61, .pkt⟩, ⟨62, .pkt⟩, ⟨63, .lit⟩, ⟨64, .lit⟩, ⟨65, .pkt⟩, ⟨66, .lit⟩, ⟨67, .lit⟩, ⟨68, .pkt⟩, ⟨69, .pkt⟩, ⟨70, .pkt⟩, ⟨71, .pkt⟩, ⟨72, .pkt⟩, ⟨73, .art⟩, ⟨74, .pkt⟩, ⟨75, .pkt⟩, ⟨76, .pkt⟩, ⟨77, .lit⟩, ⟨78, .lit⟩, ⟨79, .pkt⟩, ⟨80, .pkt⟩, ⟨81, .art⟩, ⟨82, .ust⟩, ⟨83, .pkt⟩, ⟨84, .pkt⟩, ⟨85, .ust⟩, ⟨86, .art⟩, ⟨87, .ust⟩, ⟨88, .ust⟩, ⟨89, .art⟩, ⟨90, .ust⟩, ⟨91, .ust⟩, ⟨92, .art⟩, ⟨93, .ust⟩, ⟨94, .ust⟩, ⟨95, .art⟩, ⟨96, .ust⟩, ⟨97, .ust⟩, ⟨98, .art⟩, ⟨99, .ust⟩, ⟨100, .ust⟩, ⟨101, .art⟩, ⟨102, .ust⟩, ⟨103, .ust⟩, ⟨104, .ust⟩, ⟨105, .ust⟩, ⟨106, .art⟩, ⟨107, .ust⟩, ⟨108, .pkt⟩, ⟨109, .lit⟩, ⟨110, .lit⟩, ⟨111, .lit⟩, ⟨112, .lit⟩, ⟨113, .lit⟩, ⟨114, .lit⟩, ⟨115, .lit⟩, ⟨116, .lit⟩, ⟨117, .lit⟩, ⟨118, .lit⟩, ⟨119, .lit⟩, ⟨120, .lit⟩, ⟨121, .lit⟩, ⟨122, .lit⟩, ⟨123, .lit⟩, ⟨124, .lit⟩, ⟨125, .lit⟩, ⟨126, .lit⟩, ⟨127, .lit⟩, ⟨128, .lit⟩, ⟨129, .lit⟩, ⟨130, .lit⟩, ⟨131, .lit⟩, ⟨132, .lit⟩, ⟨133, .lit⟩, ⟨134, .lit⟩, ⟨135, .pkt⟩, ⟨136, .lit⟩, ⟨137, .lit⟩, ⟨138, .lit⟩, ⟨139, .lit⟩, ⟨140, .lit⟩, ⟨141, .lit⟩, ⟨142, .lit⟩, ⟨143, .lit⟩, ⟨144, .lit⟩, ⟨145, .lit⟩, ⟨146, .lit⟩, ⟨147, .lit⟩, ⟨148, .lit⟩, ⟨149, .lit⟩, ⟨150, .lit⟩, ⟨151, .lit⟩, ⟨152, .lit⟩, ⟨153, .lit⟩, ⟨154, .lit⟩, ⟨155, .lit⟩, ⟨156, .lit⟩, ⟨157, .lit⟩, ⟨158, .lit⟩, ⟨159, .lit⟩, ⟨160, .lit⟩, ⟨161, .lit⟩, ⟨162, .lit⟩, ⟨163, .lit⟩, ⟨164, .lit⟩, ⟨165, .lit⟩, ⟨166, .lit⟩, ⟨167, .ust⟩, ⟨168, .ust⟩, ⟨169, .art⟩, ⟨170, .art⟩, ⟨171, .ust⟩, ⟨172, .ust⟩, ⟨173, .art⟩, ⟨174, .ust⟩, ⟨175, .ust⟩, ⟨176, .art⟩, ⟨177, .art⟩, ⟨178, .art⟩, ⟨179, .ust⟩, ⟨180, .pkt⟩, ⟨181, .pkt⟩, ⟨182, .ust⟩, ⟨183, .art⟩, ⟨184, .art⟩, ⟨185, .pkt⟩, ⟨186, .pkt⟩, ⟨187, .pkt⟩, ⟨188, .pkt⟩]
  refs := [⟨82, 0⟩, ⟨83, 0⟩, ⟨87, 0⟩, ⟨87, 0⟩, ⟨93, 0⟩, ⟨93, 0⟩, ⟨96, 0⟩, ⟨103, 0⟩, ⟨107, 0⟩, ⟨166, 0⟩, ⟨180, 0⟩, ⟨183, 0⟩, ⟨185, 10⟩, ⟨108, 27⟩, ⟨132, 27⟩, ⟨135, 27⟩, ⟨168, 27⟩, ⟨169, 27⟩, ⟨171, 27⟩, ⟨174, 27⟩, ⟨186, 28⟩, ⟨187, 39⟩, ⟨188, 73⟩, ⟨107, 102⟩, ⟨169, 102⟩, ⟨177, 172⟩]
  repealed := [176]
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188]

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

end PlLaw.Acts.DU_2018_957

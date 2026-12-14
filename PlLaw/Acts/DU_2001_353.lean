import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2001/353: Ustawa z dnia 2 marca 2001 r. o wyrobie alkoholu etylowego oraz wytwarzaniu wyrobów tytoniowych (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2025-12-19), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2001_353
open PlLaw

def act : Act where
  eli := "DU/2001/353"
  title := "Ustawa z dnia 2 marca 2001 r. o wyrobie alkoholu etylowego oraz wytwarzaniu wyrobów tytoniowych"
  addrs := #["art. 1", "art. 2", "art. 2 pkt 1", "art. 2 pkt 2", "art. 2 pkt 2 lit. a", "art. 2 pkt 2 lit. b", "art. 2 pkt 2 lit. c", "art. 2a", "art. 2a ust. 1", "art. 2a ust. 2", "art. 2a ust. 3", "art. 3", "art. 3 ust. 1", "art. 3 ust. 2", "art. 3 ust. 3", "art. 3 ust. 3 pkt 1", "art. 3 ust. 3 pkt 1 lit. a", "art. 3 ust. 3 pkt 1 lit. b", "art. 3 ust. 3 pkt 1 lit. c", "art. 3 ust. 3 pkt 2", "art. 3 ust. 3 pkt 2 lit. a", "art. 3 ust. 3 pkt 2 lit. b", "art. 3 ust. 3 pkt 2 lit. c", "art. 3 ust. 3 pkt 3", "art. 3 ust. 3 pkt 4", "art. 3 ust. 3 pkt 5", "art. 3 ust. 3 pkt 6", "art. 3 ust. 4", "art. 3 ust. 4 pkt 1", "art. 3 ust. 4 pkt 2", "art. 3 ust. 5", "art. 3 ust. 5 pkt 1", "art. 3 ust. 5 pkt 2", "art. 3 ust. 5 pkt 3", "art. 3 ust. 5 pkt 4", "art. 4", "art. 5", "art. 5 ust. 1", "art. 5 ust. 1a", "art. 5 ust. 2", "art. 5 ust. 2 pkt 1", "art. 5 ust. 2 pkt 2", "art. 5 ust. 2 pkt 3", "art. 5 ust. 2 pkt 4", "art. 5 ust. 2 pkt 4 lit. a", "art. 5 ust. 2 pkt 4 lit. b", "art. 5 ust. 2 pkt 4a", "art. 5 ust. 2 pkt 4a lit. a", "art. 5 ust. 2 pkt 4a lit. b", "art. 5 ust. 2 pkt 5", "art. 5 ust. 2 pkt 6", "art. 5 ust. 2 pkt 6 lit. a", "art. 5 ust. 2 pkt 6 lit. b", "art. 5 ust. 2 pkt 7", "art. 5 ust. 2 pkt 8", "art. 5 ust. 3", "art. 5 ust. 4", "art. 5 ust. 5", "art. 5 ust. 6", "art. 5 ust. 7", "art. 6", "art. 6 ust. 1", "art. 6 ust. 1 pkt 1", "art. 6 ust. 1 pkt 2", "art. 6 ust. 1 pkt 3", "art. 6 ust. 1 pkt 4", "art. 6 ust. 2", "art. 6 ust. 3", "art. 6 ust. 4", "art. 6 ust. 5", "art. 6 ust. 6", "art. 6 ust. 7", "art. 6 ust. 7 pkt 1", "art. 6 ust. 7 pkt 1 lit. a", "art. 6 ust. 7 pkt 1 lit. b", "art. 6 ust. 7 pkt 2", "art. 6 ust. 7 pkt 2 lit. a", "art. 6 ust. 7 pkt 2 lit. b", "art. 6 ust. 8", "art. 6 ust. 8 pkt 1", "art. 6 ust. 8 pkt 2", "art. 6 ust. 9", "art. 6 ust. 10", "art. 6a", "art. 6a ust. 1", "art. 6a ust. 2", "art. 6a ust. 3", "art. 7", "art. 7 ust. 1", "art. 7 ust. 1 pkt 1", "art. 7 ust. 1 pkt 2", "art. 7 ust. 1 pkt 3", "art. 7 ust. 1 pkt 4", "art. 7 ust. 1 pkt 4 lit. a", "art. 7 ust. 1 pkt 4 lit. b", "art. 7 ust. 1 pkt 4 lit. c", "art. 7 ust. 1 pkt 4 lit. d", "art. 7 ust. 2", "art. 7 ust. 3", "art. 7a", "art. 7a ust. 1", "art. 7a ust. 2", "art. 7b", "art. 7b ust. 1", "art. 7b ust. 2", "art. 7ba", "art. 7ba ust. 1", "art. 7ba ust. 1 pkt 1", "art. 7ba ust. 1 pkt 2", "art. 7ba ust. 1 pkt 2 lit. a", "art. 7ba ust. 1 pkt 2 lit. b", "art. 7ba ust. 2", "art. 7ba ust. 3", "art. 7ba ust. 4", "art. 7ba ust. 5", "art. 7ba ust. 6", "art. 7ba ust. 7", "art. 7ba ust. 8", "art. 7c", "art. 7c ust. 1", "art. 7c ust. 1 pkt 1", "art. 7c ust. 1 pkt 2", "art. 7c ust. 1 pkt 2 lit. a", "art. 7c ust. 1 pkt 2 lit. b", "art. 7c ust. 1 pkt 2 lit. c", "art. 7d", "art. 8", "art. 8 ust. 1", "art. 8 ust. 2", "art. 9", "art. 9 ust. 1", "art. 9 ust. 2", "art. 10", "art. 10 ust. 1", "art. 10 ust. 2", "art. 10 ust. 3", "art. 10 ust. 4", "art. 10 ust. 5", "art. 11", "art. 11 pkt 1", "art. 11 pkt 2", "art. 11 pkt 3", "art. 11 pkt 4", "art. 11 pkt 5", "art. 11 pkt 6", "art. 11 pkt 7", "art. 12", "art. 12 ust. 1", "art. 12 ust. 1 pkt 1", "art. 12 ust. 1 pkt 1 lit. a", "art. 12 ust. 1 pkt 1 lit. b", "art. 12 ust. 1 pkt 1 lit. c", "art. 12 ust. 1 pkt 2", "art. 12 ust. 1 pkt 3", "art. 12 ust. 2", "art. 12a", "art. 12a ust. 1", "art. 12a ust. 2", "art. 13", "art. 14", "art. 14a", "art. 15", "art. 16", "art. 17", "art. 17 pkt 1", "art. 17 pkt 2", "art. 17 pkt 3", "art. 17 pkt 4", "art. 17 pkt 5"]
  units := [⟨0, .art⟩, ⟨1, .art⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .lit⟩, ⟨5, .lit⟩, ⟨6, .lit⟩, ⟨7, .art⟩, ⟨8, .ust⟩, ⟨9, .ust⟩, ⟨10, .ust⟩, ⟨11, .art⟩, ⟨12, .ust⟩, ⟨13, .ust⟩, ⟨14, .ust⟩, ⟨15, .pkt⟩, ⟨16, .lit⟩, ⟨17, .lit⟩, ⟨18, .lit⟩, ⟨19, .pkt⟩, ⟨20, .lit⟩, ⟨21, .lit⟩, ⟨22, .lit⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .ust⟩, ⟨28, .pkt⟩, ⟨29, .pkt⟩, ⟨30, .ust⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .pkt⟩, ⟨34, .pkt⟩, ⟨35, .art⟩, ⟨36, .art⟩, ⟨37, .ust⟩, ⟨38, .ust⟩, ⟨39, .ust⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .lit⟩, ⟨45, .lit⟩, ⟨46, .pkt⟩, ⟨47, .lit⟩, ⟨48, .lit⟩, ⟨49, .pkt⟩, ⟨50, .pkt⟩, ⟨51, .lit⟩, ⟨52, .lit⟩, ⟨53, .pkt⟩, ⟨54, .pkt⟩, ⟨55, .ust⟩, ⟨56, .ust⟩, ⟨57, .ust⟩, ⟨58, .ust⟩, ⟨59, .ust⟩, ⟨60, .art⟩, ⟨61, .ust⟩, ⟨62, .pkt⟩, ⟨63, .pkt⟩, ⟨64, .pkt⟩, ⟨65, .pkt⟩, ⟨66, .ust⟩, ⟨67, .ust⟩, ⟨68, .ust⟩, ⟨69, .ust⟩, ⟨70, .ust⟩, ⟨71, .ust⟩, ⟨72, .pkt⟩, ⟨73, .lit⟩, ⟨74, .lit⟩, ⟨75, .pkt⟩, ⟨76, .lit⟩, ⟨77, .lit⟩, ⟨78, .ust⟩, ⟨79, .pkt⟩, ⟨80, .pkt⟩, ⟨81, .ust⟩, ⟨82, .ust⟩, ⟨83, .art⟩, ⟨84, .ust⟩, ⟨85, .ust⟩, ⟨86, .ust⟩, ⟨87, .art⟩, ⟨88, .ust⟩, ⟨89, .pkt⟩, ⟨90, .pkt⟩, ⟨91, .pkt⟩, ⟨92, .pkt⟩, ⟨93, .lit⟩, ⟨94, .lit⟩, ⟨95, .lit⟩, ⟨96, .lit⟩, ⟨97, .ust⟩, ⟨98, .ust⟩, ⟨99, .art⟩, ⟨100, .ust⟩, ⟨101, .ust⟩, ⟨102, .art⟩, ⟨103, .ust⟩, ⟨104, .ust⟩, ⟨105, .art⟩, ⟨106, .ust⟩, ⟨107, .pkt⟩, ⟨108, .pkt⟩, ⟨109, .lit⟩, ⟨110, .lit⟩, ⟨111, .ust⟩, ⟨112, .ust⟩, ⟨113, .ust⟩, ⟨114, .ust⟩, ⟨115, .ust⟩, ⟨116, .ust⟩, ⟨117, .ust⟩, ⟨118, .art⟩, ⟨119, .ust⟩, ⟨120, .pkt⟩, ⟨121, .pkt⟩, ⟨122, .lit⟩, ⟨123, .lit⟩, ⟨124, .lit⟩, ⟨125, .art⟩, ⟨126, .art⟩, ⟨127, .ust⟩, ⟨128, .ust⟩, ⟨129, .art⟩, ⟨130, .ust⟩, ⟨131, .ust⟩, ⟨132, .art⟩, ⟨133, .ust⟩, ⟨134, .ust⟩, ⟨135, .ust⟩, ⟨136, .ust⟩, ⟨137, .ust⟩, ⟨138, .art⟩, ⟨139, .pkt⟩, ⟨140, .pkt⟩, ⟨141, .pkt⟩, ⟨142, .pkt⟩, ⟨143, .pkt⟩, ⟨144, .pkt⟩, ⟨145, .pkt⟩, ⟨146, .art⟩, ⟨147, .ust⟩, ⟨148, .pkt⟩, ⟨149, .lit⟩, ⟨150, .lit⟩, ⟨151, .lit⟩, ⟨152, .pkt⟩, ⟨153, .pkt⟩, ⟨154, .ust⟩, ⟨155, .art⟩, ⟨156, .ust⟩, ⟨157, .ust⟩, ⟨158, .art⟩, ⟨159, .art⟩, ⟨160, .art⟩, ⟨161, .art⟩, ⟨162, .art⟩, ⟨163, .art⟩, ⟨164, .pkt⟩, ⟨165, .pkt⟩, ⟨166, .pkt⟩, ⟨167, .pkt⟩, ⟨168, .pkt⟩]
  refs := [⟨78, 11⟩, ⟨35, 12⟩, ⟨37, 12⟩, ⟨38, 12⟩, ⟨39, 12⟩, ⟨45, 12⟩, ⟨53, 12⟩, ⟨59, 12⟩, ⟨59, 12⟩, ⟨61, 12⟩, ⟨71, 12⟩, ⟨72, 12⟩, ⟨82, 12⟩, ⟨84, 12⟩, ⟨86, 12⟩, ⟨106, 12⟩, ⟨107, 12⟩, ⟨109, 12⟩, ⟨113, 12⟩, ⟨114, 12⟩, ⟨119, 12⟩, ⟨147, 12⟩, ⟨156, 12⟩, ⟨37, 13⟩, ⟨38, 13⟩, ⟨39, 13⟩, ⟨48, 13⟩, ⟨54, 13⟩, ⟨59, 13⟩, ⟨59, 13⟩, ⟨71, 13⟩, ⟨75, 13⟩, ⟨82, 13⟩, ⟨110, 13⟩, ⟨148, 14⟩, ⟨51, 19⟩, ⟨82, 37⟩, ⟨114, 39⟩, ⟨71, 40⟩, ⟨74, 50⟩, ⟨77, 50⟩, ⟨89, 50⟩, ⟨108, 50⟩, ⟨115, 50⟩, ⟨80, 53⟩, ⟨152, 70⟩, ⟨89, 71⟩, ⟨104, 85⟩, ⟨100, 88⟩, ⟨103, 88⟩, ⟨123, 88⟩, ⟨124, 107⟩, ⟨124, 112⟩, ⟨153, 128⟩, ⟨159, 155⟩, ⟨160, 155⟩, ⟨159, 158⟩, ⟨160, 158⟩]
  repealed := [55, 56, 57, 66, 101, 127]
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168]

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

end PlLaw.Acts.DU_2001_353

import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2001/353: Ustawa z dnia 2 marca 2001 r. o wyrobie alkoholu etylowego oraz wytwarzaniu wyrobów tytoniowych (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (pdf_u, wersja 2026-12-19), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2001_353
open PlLaw

def act : Act where
  eli := "DU/2001/353"
  title := "Ustawa z dnia 2 marca 2001 r. o wyrobie alkoholu etylowego oraz wytwarzaniu wyrobów tytoniowych"
  addrs := #["art. 1", "art. 2", "art. 2 pkt 1", "art. 2 pkt 2", "art. 2 pkt 2 lit. a", "art. 2 pkt 2 lit. b", "art. 2 pkt 2 lit. c", "art. 2a", "art. 2a ust. 1", "art. 2a ust. 2", "art. 2a ust. 3", "art. 3", "art. 3 ust. 1", "art. 3 ust. 2", "art. 3 ust. 3", "art. 3 ust. 3 pkt 1", "art. 3 ust. 3 pkt 1 lit. a", "art. 3 ust. 3 pkt 1 lit. b", "art. 3 ust. 3 pkt 1 lit. c", "art. 3 ust. 3 pkt 2", "art. 3 ust. 3 pkt 2 lit. a", "art. 3 ust. 3 pkt 2 lit. b", "art. 3 ust. 3 pkt 2 lit. c", "art. 3 ust. 3 pkt 3", "art. 3 ust. 3 pkt 4", "art. 3 ust. 3 pkt 5", "art. 3 ust. 3 pkt 6", "art. 3 ust. 4", "art. 3 ust. 4 pkt 1", "art. 3 ust. 4 pkt 2", "art. 3 ust. 4 pkt 3", "art. 3 ust. 5", "art. 3 ust. 5 pkt 1", "art. 3 ust. 5 pkt 2", "art. 3 ust. 5 pkt 3", "art. 3 ust. 5 pkt 4", "art. 4", "art. 5", "art. 5 ust. 1", "art. 5 ust. 1a", "art. 5 ust. 2", "art. 5 ust. 2 pkt 1", "art. 5 ust. 2 pkt 2", "art. 5 ust. 2 pkt 3", "art. 5 ust. 2 pkt 4", "art. 5 ust. 2 pkt 4 lit. a", "art. 5 ust. 2 pkt 4 lit. b", "art. 5 ust. 2 pkt 4a", "art. 5 ust. 2 pkt 4a lit. a", "art. 5 ust. 2 pkt 4a lit. b", "art. 5 ust. 2 pkt 5", "art. 5 ust. 2 pkt 6", "art. 5 ust. 2 pkt 6 lit. a", "art. 5 ust. 2 pkt 6 lit. b", "art. 5 ust. 2 pkt 7", "art. 5 ust. 2 pkt 8", "art. 5 ust. 3", "art. 5 ust. 4", "art. 5 ust. 5", "art. 5 ust. 6", "art. 5 ust. 7", "art. 6", "art. 6 ust. 1", "art. 6 ust. 1 pkt 1", "art. 6 ust. 1 pkt 2", "art. 6 ust. 1 pkt 3", "art. 6 ust. 1 pkt 4", "art. 6 ust. 2", "art. 6 ust. 3", "art. 6 ust. 4", "art. 6 ust. 5", "art. 6 ust. 6", "art. 6 ust. 7", "art. 6 ust. 7 pkt 1", "art. 6 ust. 7 pkt 1 lit. a", "art. 6 ust. 7 pkt 1 lit. b", "art. 6 ust. 7 pkt 2", "art. 6 ust. 7 pkt 2 lit. a", "art. 6 ust. 7 pkt 2 lit. b", "art. 6 ust. 8", "art. 6 ust. 8 pkt 1", "art. 6 ust. 8 pkt 2", "art. 6 ust. 9", "art. 6 ust. 10", "art. 6a", "art. 6a ust. 1", "art. 6a ust. 2", "art. 6a ust. 3", "art. 7", "art. 7 ust. 1", "art. 7 ust. 1 pkt 1", "art. 7 ust. 1 pkt 2", "art. 7 ust. 1 pkt 3", "art. 7 ust. 1 pkt 4", "art. 7 ust. 1 pkt 4 lit. a", "art. 7 ust. 1 pkt 4 lit. b", "art. 7 ust. 1 pkt 4 lit. c", "art. 7 ust. 1 pkt 4 lit. d", "art. 7 ust. 2", "art. 7 ust. 3", "art. 7a", "art. 7a ust. 1", "art. 7a ust. 2", "art. 7b", "art. 7b ust. 1", "art. 7b ust. 2", "art. 7ba", "art. 7ba ust. 1", "art. 7ba ust. 1 pkt 1", "art. 7ba ust. 1 pkt 2", "art. 7ba ust. 1 pkt 2 lit. a", "art. 7ba ust. 1 pkt 2 lit. b", "art. 7ba ust. 2", "art. 7ba ust. 3", "art. 7ba ust. 4", "art. 7ba ust. 5", "art. 7ba ust. 6", "art. 7ba ust. 7", "art. 7ba ust. 8", "art. 7c", "art. 7c ust. 1", "art. 7c ust. 1 pkt 1", "art. 7c ust. 1 pkt 2", "art. 7c ust. 1 pkt 2 lit. a", "art. 7c ust. 1 pkt 2 lit. b", "art. 7c ust. 1 pkt 2 lit. c", "art. 7c ust. 2", "art. 7d", "art. 8", "art. 8 ust. 1", "art. 8 ust. 2", "art. 9", "art. 9 ust. 1", "art. 9 ust. 2", "art. 10", "art. 10 ust. 1", "art. 10 ust. 2", "art. 10 ust. 3", "art. 10 ust. 4", "art. 10 ust. 5", "art. 11", "art. 11 pkt 1", "art. 11 pkt 2", "art. 11 pkt 3", "art. 11 pkt 4", "art. 11 pkt 5", "art. 11 pkt 6", "art. 11 pkt 7", "art. 12", "art. 12 ust. 1", "art. 12 ust. 1 pkt 1", "art. 12 ust. 1 pkt 1 lit. a", "art. 12 ust. 1 pkt 1 lit. b", "art. 12 ust. 1 pkt 1 lit. c", "art. 12 ust. 1 pkt 2", "art. 12 ust. 1 pkt 3", "art. 12 ust. 2", "art. 12a", "art. 12a ust. 1", "art. 12a ust. 2", "art. 13", "art. 14", "art. 14a", "art. 15", "art. 16", "art. 17"]
  units := [⟨0, .art⟩, ⟨1, .art⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .lit⟩, ⟨5, .lit⟩, ⟨6, .lit⟩, ⟨7, .art⟩, ⟨8, .ust⟩, ⟨9, .ust⟩, ⟨10, .ust⟩, ⟨11, .art⟩, ⟨12, .ust⟩, ⟨13, .ust⟩, ⟨14, .ust⟩, ⟨15, .pkt⟩, ⟨16, .lit⟩, ⟨17, .lit⟩, ⟨18, .lit⟩, ⟨19, .pkt⟩, ⟨20, .lit⟩, ⟨21, .lit⟩, ⟨22, .lit⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .ust⟩, ⟨28, .pkt⟩, ⟨29, .pkt⟩, ⟨30, .pkt⟩, ⟨31, .ust⟩, ⟨32, .pkt⟩, ⟨33, .pkt⟩, ⟨34, .pkt⟩, ⟨35, .pkt⟩, ⟨36, .art⟩, ⟨37, .art⟩, ⟨38, .ust⟩, ⟨39, .ust⟩, ⟨40, .ust⟩, ⟨41, .pkt⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .pkt⟩, ⟨45, .lit⟩, ⟨46, .lit⟩, ⟨47, .pkt⟩, ⟨48, .lit⟩, ⟨49, .lit⟩, ⟨50, .pkt⟩, ⟨51, .pkt⟩, ⟨52, .lit⟩, ⟨53, .lit⟩, ⟨54, .pkt⟩, ⟨55, .pkt⟩, ⟨56, .ust⟩, ⟨57, .ust⟩, ⟨58, .ust⟩, ⟨59, .ust⟩, ⟨60, .ust⟩, ⟨61, .art⟩, ⟨62, .ust⟩, ⟨63, .pkt⟩, ⟨64, .pkt⟩, ⟨65, .pkt⟩, ⟨66, .pkt⟩, ⟨67, .ust⟩, ⟨68, .ust⟩, ⟨69, .ust⟩, ⟨70, .ust⟩, ⟨71, .ust⟩, ⟨72, .ust⟩, ⟨73, .pkt⟩, ⟨74, .lit⟩, ⟨75, .lit⟩, ⟨76, .pkt⟩, ⟨77, .lit⟩, ⟨78, .lit⟩, ⟨79, .ust⟩, ⟨80, .pkt⟩, ⟨81, .pkt⟩, ⟨82, .ust⟩, ⟨83, .ust⟩, ⟨84, .art⟩, ⟨85, .ust⟩, ⟨86, .ust⟩, ⟨87, .ust⟩, ⟨88, .art⟩, ⟨89, .ust⟩, ⟨90, .pkt⟩, ⟨91, .pkt⟩, ⟨92, .pkt⟩, ⟨93, .pkt⟩, ⟨94, .lit⟩, ⟨95, .lit⟩, ⟨96, .lit⟩, ⟨97, .lit⟩, ⟨98, .ust⟩, ⟨99, .ust⟩, ⟨100, .art⟩, ⟨101, .ust⟩, ⟨102, .ust⟩, ⟨103, .art⟩, ⟨104, .ust⟩, ⟨105, .ust⟩, ⟨106, .art⟩, ⟨107, .ust⟩, ⟨108, .pkt⟩, ⟨109, .pkt⟩, ⟨110, .lit⟩, ⟨111, .lit⟩, ⟨112, .ust⟩, ⟨113, .ust⟩, ⟨114, .ust⟩, ⟨115, .ust⟩, ⟨116, .ust⟩, ⟨117, .ust⟩, ⟨118, .ust⟩, ⟨119, .art⟩, ⟨120, .ust⟩, ⟨121, .pkt⟩, ⟨122, .pkt⟩, ⟨123, .lit⟩, ⟨124, .lit⟩, ⟨125, .lit⟩, ⟨126, .ust⟩, ⟨127, .art⟩, ⟨128, .art⟩, ⟨129, .ust⟩, ⟨130, .ust⟩, ⟨131, .art⟩, ⟨132, .ust⟩, ⟨133, .ust⟩, ⟨134, .art⟩, ⟨135, .ust⟩, ⟨136, .ust⟩, ⟨137, .ust⟩, ⟨138, .ust⟩, ⟨139, .ust⟩, ⟨140, .art⟩, ⟨141, .pkt⟩, ⟨142, .pkt⟩, ⟨143, .pkt⟩, ⟨144, .pkt⟩, ⟨145, .pkt⟩, ⟨146, .pkt⟩, ⟨147, .pkt⟩, ⟨148, .art⟩, ⟨149, .ust⟩, ⟨150, .pkt⟩, ⟨151, .lit⟩, ⟨152, .lit⟩, ⟨153, .lit⟩, ⟨154, .pkt⟩, ⟨155, .pkt⟩, ⟨156, .ust⟩, ⟨157, .art⟩, ⟨158, .ust⟩, ⟨159, .ust⟩, ⟨160, .art⟩, ⟨161, .art⟩, ⟨162, .art⟩, ⟨163, .art⟩, ⟨164, .art⟩, ⟨165, .art⟩]
  refs := [⟨79, 11⟩, ⟨36, 12⟩, ⟨38, 12⟩, ⟨39, 12⟩, ⟨40, 12⟩, ⟨46, 12⟩, ⟨54, 12⟩, ⟨60, 12⟩, ⟨60, 12⟩, ⟨62, 12⟩, ⟨72, 12⟩, ⟨73, 12⟩, ⟨83, 12⟩, ⟨85, 12⟩, ⟨87, 12⟩, ⟨107, 12⟩, ⟨108, 12⟩, ⟨110, 12⟩, ⟨114, 12⟩, ⟨115, 12⟩, ⟨120, 12⟩, ⟨149, 12⟩, ⟨158, 12⟩, ⟨38, 13⟩, ⟨39, 13⟩, ⟨40, 13⟩, ⟨49, 13⟩, ⟨55, 13⟩, ⟨60, 13⟩, ⟨60, 13⟩, ⟨72, 13⟩, ⟨76, 13⟩, ⟨83, 13⟩, ⟨111, 13⟩, ⟨150, 14⟩, ⟨52, 19⟩, ⟨83, 38⟩, ⟨115, 40⟩, ⟨72, 41⟩, ⟨75, 51⟩, ⟨78, 51⟩, ⟨90, 51⟩, ⟨109, 51⟩, ⟨116, 51⟩, ⟨81, 54⟩, ⟨154, 71⟩, ⟨90, 72⟩, ⟨105, 86⟩, ⟨101, 89⟩, ⟨104, 89⟩, ⟨124, 89⟩, ⟨125, 108⟩, ⟨125, 113⟩, ⟨155, 130⟩, ⟨161, 157⟩, ⟨162, 157⟩, ⟨161, 160⟩, ⟨162, 160⟩]
  repealed := [56, 57, 58, 67, 102, 129]
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165]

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

end PlLaw.Acts.DU_2001_353

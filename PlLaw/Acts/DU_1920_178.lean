import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1920/178: Ustawa z dnia 24 marca 1920 r. o nabywaniu nieruchomości przez cudzoziemców (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (pdf_u, wersja 2026-12-19), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_1920_178
open PlLaw

def act : Act where
  eli := "DU/1920/178"
  title := "Ustawa z dnia 24 marca 1920 r. o nabywaniu nieruchomości przez cudzoziemców"
  addrs := #["art. 1", "art. 1 ust. 1", "art. 1 ust. 1a", "art. 1 ust. 1b", "art. 1 ust. 2", "art. 1 ust. 2 pkt 1", "art. 1 ust. 2 pkt 2", "art. 1 ust. 2 pkt 3", "art. 1 ust. 2 pkt 4", "art. 1 ust. 3", "art. 1 ust. 4", "art. 1 ust. 5", "art. 1a", "art. 1a ust. 1", "art. 1a ust. 1 pkt 1", "art. 1a ust. 1 pkt 2", "art. 1a ust. 2", "art. 1a ust. 2 pkt 1", "art. 1a ust. 2 pkt 2", "art. 1a ust. 2 pkt 3", "art. 1a ust. 2 pkt 3 lit. a", "art. 1a ust. 2 pkt 3 lit. b", "art. 1a ust. 2 pkt 3 lit. c", "art. 1a ust. 2 pkt 4", "art. 1a ust. 2 pkt 5", "art. 1a ust. 3", "art. 1a ust. 3 pkt 1", "art. 1a ust. 3 pkt 2", "art. 1a ust. 3 pkt 3", "art. 1a ust. 3 pkt 4", "art. 1a ust. 3 pkt 5", "art. 1a ust. 4", "art. 1a ust. 5", "art. 1a ust. 6", "art. 2", "art. 2 ust. 1", "art. 2 ust. 1 pkt 1", "art. 2 ust. 1 pkt 2", "art. 2 ust. 2", "art. 2a", "art. 3", "art. 3 ust. 1", "art. 3 ust. 1 pkt 1", "art. 3 ust. 1 pkt 2", "art. 3 ust. 1 pkt 3", "art. 3 ust. 2", "art. 3a", "art. 3b", "art. 3c", "art. 3d", "art. 3d ust. 1", "art. 3d ust. 2", "art. 3d ust. 3", "art. 3d ust. 4", "art. 3e", "art. 3e ust. 1", "art. 3e ust. 2", "art. 3e ust. 3", "art. 3e ust. 4", "art. 3e ust. 5", "art. 3e ust. 5 pkt 1", "art. 3e ust. 5 pkt 2", "art. 3e ust. 5 pkt 3", "art. 3e ust. 5 pkt 4", "art. 3f", "art. 3f pkt 1", "art. 3f pkt 2", "art. 3f pkt 3", "art. 4", "art. 5", "art. 5a", "art. 6", "art. 6 ust. 1", "art. 6 ust. 2", "art. 6 ust. 3", "art. 7", "art. 7 ust. 1", "art. 7 ust. 2", "art. 7 ust. 3", "art. 7 ust. 3a", "art. 7 ust. 4", "art. 7 ust. 5", "art. 7a", "art. 8", "art. 8 ust. 1", "art. 8 ust. 1 pkt 1", "art. 8 ust. 1 pkt 1a", "art. 8 ust. 1 pkt 2", "art. 8 ust. 1 pkt 3", "art. 8 ust. 1 pkt 4", "art. 8 ust. 1 pkt 5", "art. 8 ust. 1 pkt 6", "art. 8 ust. 1 pkt 7", "art. 8 ust. 2", "art. 8 ust. 2 pkt 1", "art. 8 ust. 2 pkt 2", "art. 8 ust. 2a", "art. 8 ust. 2a pkt 1", "art. 8 ust. 2a pkt 1 lit. a", "art. 8 ust. 2a pkt 1 lit. b", "art. 8 ust. 2a pkt 2", "art. 8 ust. 2a pkt 2 lit. a", "art. 8 ust. 2a pkt 2 lit. b", "art. 8 ust. 2b", "art. 8 ust. 3", "art. 8 ust. 4", "art. 8 ust. 5", "art. 8a", "art. 8a ust. 1", "art. 8a ust. 1 pkt 1", "art. 8a ust. 1 pkt 2", "art. 8a ust. 1 pkt 3", "art. 8a ust. 1a", "art. 8a ust. 1b", "art. 8a ust. 1c", "art. 8a ust. 1d", "art. 8a ust. 1d pkt 1", "art. 8a ust. 1d pkt 2", "art. 8a ust. 2", "art. 8a ust. 2 pkt 1", "art. 8a ust. 2 pkt 2", "art. 8a ust. 3", "art. 9", "art. 10"]
  units := [⟨0, .art⟩, ⟨1, .ust⟩, ⟨2, .ust⟩, ⟨3, .ust⟩, ⟨4, .ust⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .ust⟩, ⟨10, .ust⟩, ⟨11, .ust⟩, ⟨12, .art⟩, ⟨13, .ust⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .ust⟩, ⟨17, .pkt⟩, ⟨18, .pkt⟩, ⟨19, .pkt⟩, ⟨20, .lit⟩, ⟨21, .lit⟩, ⟨22, .lit⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .ust⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .pkt⟩, ⟨30, .pkt⟩, ⟨31, .ust⟩, ⟨32, .ust⟩, ⟨33, .ust⟩, ⟨34, .art⟩, ⟨35, .ust⟩, ⟨36, .pkt⟩, ⟨37, .pkt⟩, ⟨38, .ust⟩, ⟨39, .art⟩, ⟨40, .art⟩, ⟨41, .ust⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .pkt⟩, ⟨45, .ust⟩, ⟨46, .art⟩, ⟨47, .art⟩, ⟨48, .art⟩, ⟨49, .art⟩, ⟨50, .ust⟩, ⟨51, .ust⟩, ⟨52, .ust⟩, ⟨53, .ust⟩, ⟨54, .art⟩, ⟨55, .ust⟩, ⟨56, .ust⟩, ⟨57, .ust⟩, ⟨58, .ust⟩, ⟨59, .ust⟩, ⟨60, .pkt⟩, ⟨61, .pkt⟩, ⟨62, .pkt⟩, ⟨63, .pkt⟩, ⟨64, .art⟩, ⟨65, .pkt⟩, ⟨66, .pkt⟩, ⟨67, .pkt⟩, ⟨68, .art⟩, ⟨69, .art⟩, ⟨70, .art⟩, ⟨71, .art⟩, ⟨72, .ust⟩, ⟨73, .ust⟩, ⟨74, .ust⟩, ⟨75, .art⟩, ⟨76, .ust⟩, ⟨77, .ust⟩, ⟨78, .ust⟩, ⟨79, .ust⟩, ⟨80, .ust⟩, ⟨81, .ust⟩, ⟨82, .art⟩, ⟨83, .art⟩, ⟨84, .ust⟩, ⟨85, .pkt⟩, ⟨86, .pkt⟩, ⟨87, .pkt⟩, ⟨88, .pkt⟩, ⟨89, .pkt⟩, ⟨90, .pkt⟩, ⟨91, .pkt⟩, ⟨92, .pkt⟩, ⟨93, .ust⟩, ⟨94, .pkt⟩, ⟨95, .pkt⟩, ⟨96, .ust⟩, ⟨97, .pkt⟩, ⟨98, .lit⟩, ⟨99, .lit⟩, ⟨100, .pkt⟩, ⟨101, .lit⟩, ⟨102, .lit⟩, ⟨103, .ust⟩, ⟨104, .ust⟩, ⟨105, .ust⟩, ⟨106, .ust⟩, ⟨107, .art⟩, ⟨108, .ust⟩, ⟨109, .pkt⟩, ⟨110, .pkt⟩, ⟨111, .pkt⟩, ⟨112, .ust⟩, ⟨113, .ust⟩, ⟨114, .ust⟩, ⟨115, .ust⟩, ⟨116, .pkt⟩, ⟨117, .pkt⟩, ⟨118, .ust⟩, ⟨119, .pkt⟩, ⟨120, .pkt⟩, ⟨121, .ust⟩, ⟨122, .art⟩, ⟨123, .art⟩]
  refs := [⟨50, 0⟩, ⟨58, 0⟩, ⟨13, 1⟩, ⟨39, 1⟩, ⟨105, 1⟩, ⟨67, 4⟩, ⟨11, 5⟩, ⟨23, 8⟩, ⟨52, 8⟩, ⟨90, 8⟩, ⟨92, 8⟩, ⟨59, 26⟩, ⟨65, 31⟩, ⟨39, 37⟩, ⟨44, 38⟩, ⟨50, 48⟩, ⟨58, 49⟩, ⟨39, 54⟩, ⟨74, 54⟩, ⟨92, 54⟩, ⟨105, 55⟩, ⟨57, 85⟩, ⟨57, 104⟩, ⟨39, 105⟩]
  repealed := [70, 82, 122]
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123]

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

end PlLaw.Acts.DU_1920_178

import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1991/17: Ustawa z dnia 25 października 1990 r. o zwrocie majątku utraconego przez związki zawodowe i organizacje społeczne w wyniku wprowadzenia stanu wojennego. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (pdf_u, wersja 2026-12-19), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_1991_17
open PlLaw

def act : Act where
  eli := "DU/1991/17"
  title := "Ustawa z dnia 25 października 1990 r. o zwrocie majątku utraconego przez związki zawodowe i organizacje społeczne w wyniku wprowadzenia stanu wojennego."
  addrs := #["art. 1", "art. 1 ust. 1", "art. 1 ust. 2", "art. 1 ust. 3", "art. 1 ust. 4", "art. 2", "art. 2 ust. 1", "art. 2 ust. 1 pkt 1", "art. 2 ust. 1 pkt 2", "art. 2 ust. 2", "art. 2 ust. 2a", "art. 2 ust. 3", "art. 2 ust. 3a", "art. 2 ust. 4", "art. 3", "art. 3 ust. 1", "art. 3 ust. 2", "art. 3 ust. 3", "art. 3^1", "art. 3^1 ust. 1", "art. 3^1 ust. 2", "art. 3^1 ust. 3", "art. 3^1 ust. 4", "art. 3^1 ust. 5", "art. 3^1 ust. 6", "art. 3^2", "art. 3^2 ust. 1", "art. 3^2 ust. 1 pkt 1", "art. 3^2 ust. 1 pkt 2", "art. 3^2 ust. 2", "art. 3^2 ust. 3", "art. 3^3", "art. 3^4", "art. 3^4 ust. 1", "art. 3^4 ust. 2", "art. 3^4 ust. 2 pkt 1", "art. 3^4 ust. 2 pkt 2", "art. 3^4 ust. 2 pkt 3", "art. 3^5", "art. 3^5 ust. 1", "art. 3^5 ust. 2", "art. 3^6", "art. 3^6 ust. 1", "art. 3^6 ust. 2", "art. 3^6 ust. 3", "art. 3^6 ust. 4", "art. 3^6 ust. 5", "art. 3^6 ust. 6", "art. 3^6 ust. 7", "art. 3^6 ust. 7 pkt 1", "art. 3^6 ust. 7 pkt 2", "art. 3^6 ust. 8", "art. 3^6 ust. 9", "art. 3^6 ust. 10", "art. 3^7", "art. 3^7 ust. 1", "art. 3^7 ust. 2", "art. 3^7 ust. 3", "art. 3^7 ust. 3 pkt 1", "art. 3^7 ust. 3 pkt 2", "art. 3^7 ust. 3 pkt 3", "art. 3^7 ust. 4", "art. 3^8", "art. 3^8 pkt 1", "art. 3^8 pkt 2", "art. 3^8 pkt 3", "art. 3^9", "art. 3^9 pkt 1", "art. 3^9 pkt 2", "art. 3^10", "art. 3^10 pkt 1", "art. 3^10 pkt 1 lit. a", "art. 3^10 pkt 1 lit. b", "art. 3^10 pkt 1 lit. c", "art. 3^10 pkt 1 lit. d", "art. 3^10 pkt 2", "art. 3^10 pkt 3", "art. 3^11", "art. 3^11 ust. 1", "art. 3^11 ust. 2", "art. 3^11 ust. 2 pkt 1", "art. 3^11 ust. 2 pkt 2", "art. 3^11 ust. 2 pkt 3", "art. 3^11 ust. 3", "art. 4", "art. 4 ust. 1", "art. 4 ust. 2", "art. 5", "art. 5 ust. 1", "art. 5 ust. 2", "art. 5 ust. 3", "art. 5 ust. 4", "art. 6", "art. 6 ust. 1", "art. 6 ust. 2", "art. 7", "art. 7 ust. 1", "art. 7 ust. 2", "art. 7 ust. 3", "art. 7 ust. 4", "art. 7 ust. 5", "art. 7 ust. 6", "art. 7 ust. 7", "art. 7^1", "art. 7^1 ust. 1", "art. 7^1 ust. 1 pkt 1", "art. 7^1 ust. 1 pkt 2", "art. 7^1 ust. 1 pkt 3", "art. 7^1 ust. 2", "art. 7^1 ust. 3", "art. 8", "art. 9", "art. 10", "art. 10 ust. 1", "art. 10 ust. 2", "art. 10 ust. 3", "art. 10^1", "art. 11", "art. 32 pkt 2"]
  units := [⟨0, .art⟩, ⟨1, .ust⟩, ⟨2, .ust⟩, ⟨3, .ust⟩, ⟨4, .ust⟩, ⟨5, .art⟩, ⟨6, .ust⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .ust⟩, ⟨10, .ust⟩, ⟨11, .ust⟩, ⟨12, .ust⟩, ⟨13, .ust⟩, ⟨14, .art⟩, ⟨15, .ust⟩, ⟨16, .ust⟩, ⟨17, .ust⟩, ⟨18, .art⟩, ⟨19, .ust⟩, ⟨20, .ust⟩, ⟨21, .ust⟩, ⟨22, .ust⟩, ⟨23, .ust⟩, ⟨24, .ust⟩, ⟨25, .art⟩, ⟨26, .ust⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .ust⟩, ⟨30, .ust⟩, ⟨31, .art⟩, ⟨32, .art⟩, ⟨33, .ust⟩, ⟨34, .ust⟩, ⟨35, .pkt⟩, ⟨36, .pkt⟩, ⟨37, .pkt⟩, ⟨38, .art⟩, ⟨39, .ust⟩, ⟨40, .ust⟩, ⟨41, .art⟩, ⟨42, .ust⟩, ⟨43, .ust⟩, ⟨44, .ust⟩, ⟨45, .ust⟩, ⟨46, .ust⟩, ⟨47, .ust⟩, ⟨48, .ust⟩, ⟨49, .pkt⟩, ⟨50, .pkt⟩, ⟨51, .ust⟩, ⟨52, .ust⟩, ⟨53, .ust⟩, ⟨54, .art⟩, ⟨55, .ust⟩, ⟨56, .ust⟩, ⟨57, .ust⟩, ⟨58, .pkt⟩, ⟨59, .pkt⟩, ⟨60, .pkt⟩, ⟨61, .ust⟩, ⟨62, .art⟩, ⟨63, .pkt⟩, ⟨64, .pkt⟩, ⟨65, .pkt⟩, ⟨66, .art⟩, ⟨67, .pkt⟩, ⟨68, .pkt⟩, ⟨69, .art⟩, ⟨70, .pkt⟩, ⟨71, .lit⟩, ⟨72, .lit⟩, ⟨73, .lit⟩, ⟨74, .lit⟩, ⟨75, .pkt⟩, ⟨76, .pkt⟩, ⟨77, .art⟩, ⟨78, .ust⟩, ⟨79, .ust⟩, ⟨80, .pkt⟩, ⟨81, .pkt⟩, ⟨82, .pkt⟩, ⟨83, .ust⟩, ⟨84, .art⟩, ⟨85, .ust⟩, ⟨86, .ust⟩, ⟨87, .art⟩, ⟨88, .ust⟩, ⟨89, .ust⟩, ⟨90, .ust⟩, ⟨91, .ust⟩, ⟨92, .art⟩, ⟨93, .ust⟩, ⟨94, .ust⟩, ⟨95, .art⟩, ⟨96, .ust⟩, ⟨97, .ust⟩, ⟨98, .ust⟩, ⟨99, .ust⟩, ⟨100, .ust⟩, ⟨101, .ust⟩, ⟨102, .ust⟩, ⟨103, .art⟩, ⟨104, .ust⟩, ⟨105, .pkt⟩, ⟨106, .pkt⟩, ⟨107, .pkt⟩, ⟨108, .ust⟩, ⟨109, .ust⟩, ⟨110, .art⟩, ⟨111, .art⟩, ⟨112, .art⟩, ⟨113, .ust⟩, ⟨114, .ust⟩, ⟨115, .ust⟩, ⟨116, .art⟩, ⟨117, .art⟩]
  refs := [⟨19, 1⟩, ⟨86, 2⟩, ⟨24, 4⟩, ⟨78, 4⟩, ⟨15, 6⟩, ⟨16, 6⟩, ⟨85, 6⟩, ⟨20, 11⟩, ⟨22, 11⟩, ⟨17, 12⟩, ⟨29, 13⟩, ⟨22, 14⟩, ⟨116, 14⟩, ⟨12, 15⟩, ⟨20, 15⟩, ⟨21, 16⟩, ⟨26, 22⟩, ⟨31, 22⟩, ⟨33, 22⟩, ⟨76, 22⟩, ⟨78, 22⟩, ⟨33, 26⟩, ⟨34, 26⟩, ⟨70, 26⟩, ⟨81, 26⟩, ⟨42, 27⟩, ⟨52, 27⟩, ⟨72, 27⟩, ⟨62, 28⟩, ⟨44, 33⟩, ⟨62, 34⟩, ⟨63, 35⟩, ⟨64, 36⟩, ⟨65, 37⟩, ⟨62, 40⟩, ⟨71, 42⟩, ⟨62, 44⟩, ⟨74, 57⟩, ⟨57, 62⟩, ⟨62, 66⟩, ⟨33, 116⟩, ⟨40, 116⟩]
  repealed := []
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117]

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := [⟨61, 118⟩]
-- usterka: art. 3^7 ust. 4 -> art. 32 ust. 1 pkt 2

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

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults⟩

end PlLaw.Acts.DU_1991_17

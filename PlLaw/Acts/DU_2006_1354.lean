import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2006/1354: Ustawa z dnia 8 września 2006 r. o finansowym wsparciu rodzin i innych osób w nabywaniu własnego mieszkania (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2021-02-23), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2006_1354
open PlLaw

def act : Act where
  eli := "DU/2006/1354"
  title := "Ustawa z dnia 8 września 2006 r. o finansowym wsparciu rodzin i innych osób w nabywaniu własnego mieszkania"
  addrs := #["art. 1", "art. 2", "art. 2 pkt 1", "art. 2 pkt 2", "art. 2 pkt 3", "art. 2 pkt 4", "art. 2 pkt 5", "art. 2 pkt 6", "art. 2 pkt 7", "art. 2 pkt 7 lit. a", "art. 2 pkt 7 lit. b", "art. 2 pkt 8", "art. 2 pkt 9", "art. 2 pkt 10", "art. 3", "art. 3 ust. 1", "art. 3 ust. 1 pkt 1", "art. 3 ust. 1 pkt 2", "art. 3 ust. 1 pkt 2 lit. a", "art. 3 ust. 1 pkt 2 lit. b", "art. 3 ust. 1 pkt 2 lit. c", "art. 3 ust. 1 pkt 3", "art. 3 ust. 1a", "art. 3 ust. 2", "art. 4", "art. 4 ust. 1", "art. 4 ust. 1 pkt 1", "art. 4 ust. 1 pkt 2", "art. 4 ust. 1 pkt 3", "art. 4 ust. 1 pkt 4", "art. 4 ust. 1a", "art. 4 ust. 1b", "art. 4 ust. 2", "art. 4 ust. 2a", "art. 4 ust. 3", "art. 4 ust. 3 pkt 1", "art. 4 ust. 3 pkt 2", "art. 4 ust. 4", "art. 4 ust. 5", "art. 4 ust. 6", "art. 5", "art. 5 ust. 1", "art. 5 ust. 1 pkt 1", "art. 5 ust. 1 pkt 1 lit. a", "art. 5 ust. 1 pkt 1 lit. b", "art. 5 ust. 1 pkt 1 lit. c", "art. 5 ust. 1 pkt 1 lit. d", "art. 5 ust. 1 pkt 1 lit. e", "art. 5 ust. 1 pkt 2", "art. 5 ust. 1 pkt 2 lit. a", "art. 5 ust. 1 pkt 2 lit. b", "art. 5 ust. 1 pkt 2 lit. c", "art. 5 ust. 1 pkt 2 lit. d", "art. 5 ust. 1 pkt 3", "art. 5 ust. 1 pkt 3 lit. a", "art. 5 ust. 1 pkt 3 lit. b", "art. 5 ust. 1 pkt 4", "art. 5 ust. 1 pkt 5", "art. 5 ust. 2", "art. 5 ust. 3", "art. 5 ust. 4", "art. 5 ust. 5", "art. 6", "art. 6 ust. 1", "art. 6 ust. 2", "art. 6 ust. 2 pkt 1", "art. 6 ust. 2 pkt 2", "art. 6 ust. 3", "art. 6 ust. 4", "art. 6 ust. 5", "art. 7", "art. 7 ust. 1", "art. 7 ust. 1a", "art. 7 ust. 2", "art. 8", "art. 8 ust. 1", "art. 8 ust. 1 pkt 1", "art. 8 ust. 1 pkt 1 lit. a", "art. 8 ust. 1 pkt 1 lit. b", "art. 8 ust. 1 pkt 1 lit. c", "art. 8 ust. 1 pkt 2", "art. 8 ust. 1 pkt 3", "art. 8 ust. 1 pkt 4", "art. 8 ust. 2", "art. 8 ust. 3", "art. 8 ust. 4", "art. 9", "art. 9 ust. 1", "art. 9 ust. 2", "art. 9 ust. 3", "art. 9 ust. 3 pkt 1", "art. 9 ust. 3 pkt 2", "art. 9 ust. 3 pkt 3", "art. 9 ust. 3a", "art. 9 ust. 3b", "art. 9 ust. 4", "art. 9 ust. 4 pkt 1", "art. 9 ust. 4 pkt 2", "art. 9 ust. 4 pkt 3", "art. 9 ust. 4 pkt 4", "art. 9 ust. 5", "art. 9 ust. 6", "art. 10", "art. 10 ust. 1", "art. 10 ust. 2", "art. 10 ust. 3", "art. 10 ust. 4", "art. 10 ust. 5", "art. 11", "art. 11 ust. 1", "art. 11 ust. 2", "art. 12", "art. 12a", "art. 13", "art. 14", "art. 15", "art. 16", "art. 17"]
  units := [⟨0, .art⟩, ⟨1, .art⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .lit⟩, ⟨10, .lit⟩, ⟨11, .pkt⟩, ⟨12, .pkt⟩, ⟨13, .pkt⟩, ⟨14, .art⟩, ⟨15, .ust⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .lit⟩, ⟨19, .lit⟩, ⟨20, .lit⟩, ⟨21, .pkt⟩, ⟨22, .ust⟩, ⟨23, .ust⟩, ⟨24, .art⟩, ⟨25, .ust⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .pkt⟩, ⟨30, .ust⟩, ⟨31, .ust⟩, ⟨32, .ust⟩, ⟨33, .ust⟩, ⟨34, .ust⟩, ⟨35, .pkt⟩, ⟨36, .pkt⟩, ⟨37, .ust⟩, ⟨38, .ust⟩, ⟨39, .ust⟩, ⟨40, .art⟩, ⟨41, .ust⟩, ⟨42, .pkt⟩, ⟨43, .lit⟩, ⟨44, .lit⟩, ⟨45, .lit⟩, ⟨46, .lit⟩, ⟨47, .lit⟩, ⟨48, .pkt⟩, ⟨49, .lit⟩, ⟨50, .lit⟩, ⟨51, .lit⟩, ⟨52, .lit⟩, ⟨53, .pkt⟩, ⟨54, .lit⟩, ⟨55, .lit⟩, ⟨56, .pkt⟩, ⟨57, .pkt⟩, ⟨58, .ust⟩, ⟨59, .ust⟩, ⟨60, .ust⟩, ⟨61, .ust⟩, ⟨62, .art⟩, ⟨63, .ust⟩, ⟨64, .ust⟩, ⟨65, .pkt⟩, ⟨66, .pkt⟩, ⟨67, .ust⟩, ⟨68, .ust⟩, ⟨69, .ust⟩, ⟨70, .art⟩, ⟨71, .ust⟩, ⟨72, .ust⟩, ⟨73, .ust⟩, ⟨74, .art⟩, ⟨75, .ust⟩, ⟨76, .pkt⟩, ⟨77, .lit⟩, ⟨78, .lit⟩, ⟨79, .lit⟩, ⟨80, .pkt⟩, ⟨81, .pkt⟩, ⟨82, .pkt⟩, ⟨83, .ust⟩, ⟨84, .ust⟩, ⟨85, .ust⟩, ⟨86, .art⟩, ⟨87, .ust⟩, ⟨88, .ust⟩, ⟨89, .ust⟩, ⟨90, .pkt⟩, ⟨91, .pkt⟩, ⟨92, .pkt⟩, ⟨93, .ust⟩, ⟨94, .ust⟩, ⟨95, .ust⟩, ⟨96, .pkt⟩, ⟨97, .pkt⟩, ⟨98, .pkt⟩, ⟨99, .pkt⟩, ⟨100, .ust⟩, ⟨101, .ust⟩, ⟨102, .art⟩, ⟨103, .ust⟩, ⟨104, .ust⟩, ⟨105, .ust⟩, ⟨106, .ust⟩, ⟨107, .ust⟩, ⟨108, .art⟩, ⟨109, .ust⟩, ⟨110, .ust⟩, ⟨111, .art⟩, ⟨112, .art⟩, ⟨113, .art⟩, ⟨114, .art⟩, ⟨115, .art⟩, ⟨116, .art⟩, ⟨117, .art⟩]
  refs := [⟨43, 15⟩, ⟨49, 15⟩, ⟨42, 16⟩, ⟨31, 17⟩, ⟨30, 21⟩, ⟨33, 21⟩, ⟨48, 21⟩, ⟨97, 34⟩, ⟨98, 39⟩, ⟨77, 42⟩, ⟨80, 42⟩, ⟨78, 48⟩, ⟨81, 48⟩, ⟨87, 71⟩, ⟨88, 71⟩, ⟨3, 103⟩, ⟨111, 104⟩, ⟨112, 104⟩, ⟨111, 109⟩]
  repealed := []
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17]
  gaps := []
  held := [115]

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

/-- Jednostki uznane przez TK za niezgodne z Konstytucją (nadal w tekście, nieuchylone). -/
def heldUnits : List Nat := [115]

/-- Odesłania do takich jednostek. -/
def heldRefs : List Ref := []
-- wyrok TK: art. 15 (K 53/07)

/-- Wyroki TK: każda jednostka z `heldUnits` istnieje, nie jest uchylona i jest w `act.held`;
każde odesłanie z `heldRefs` wskazuje taką jednostkę. Poza `Act.sound` (fakt zewnętrzny). -/
theorem held_faults : (∀ n ∈ heldUnits, act.heldFault n) ∧ (∀ r ∈ heldRefs, act.heldRef r) :=
  ⟨by decide +kernel, by decide +kernel⟩

end PlLaw.Acts.DU_2006_1354

import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2013/1660: Rozporządzenie Ministra Obrony Narodowej z dnia 19 grudnia 2013 r. w sprawie szczegółowych zadań pełnomocników ochrony w zakresie ochrony informacji niejawnych w jednostkach organizacyjnych podległych Ministrowi Obrony Narodowej lub przez niego nadzorowanych (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_2013_1660
open PlLaw

def act : Act where
  eli := "DU/2013/1660"
  title := "Rozporządzenie Ministra Obrony Narodowej z dnia 19 grudnia 2013 r. w sprawie szczegółowych zadań pełnomocników ochrony w zakresie ochrony informacji niejawnych w jednostkach organizacyjnych podległych Ministrowi Obrony Narodowej lub przez niego nadzorowanych"
  addrs := #["ust. 1", "ust. 1 pkt 1", "ust. 1 pkt 2", "ust. 1 pkt 3", "ust. 1 pkt 4", "ust. 1 pkt 5", "ust. 1 pkt 6", "ust. 10", "ust. 10 pkt 1", "ust. 10 pkt 2", "ust. 10 pkt 3", "ust. 10 pkt 4", "ust. 11", "ust. 12", "ust. 12 pkt 1", "ust. 12 pkt 1 lit. a", "ust. 12 pkt 1 lit. b", "ust. 12 pkt 2", "ust. 13", "ust. 14", "ust. 14 pkt 1", "ust. 14 pkt 2", "ust. 14 pkt 3", "ust. 14 pkt 4", "ust. 14 pkt 5", "ust. 14 pkt 6", "ust. 14 pkt 7", "ust. 15", "ust. 15 pkt 1", "ust. 15 pkt 1 lit. a", "ust. 15 pkt 1 lit. b", "ust. 15 pkt 1 lit. c", "ust. 15 pkt 1 lit. d", "ust. 15 pkt 1 lit. e", "ust. 15 pkt 2", "ust. 15 pkt 2 lit. a", "ust. 15 pkt 2 lit. b", "ust. 15 pkt 2 lit. c", "ust. 15 pkt 2 lit. d", "ust. 15 pkt 3", "ust. 15 pkt 3 lit. a", "ust. 15 pkt 3 lit. b", "ust. 15 pkt 3 lit. c", "ust. 15 pkt 4", "ust. 15 pkt 5", "ust. 16", "ust. 16 pkt 1", "ust. 16 pkt 2", "ust. 16 pkt 3", "ust. 17", "ust. 18", "ust. 19", "ust. 19 pkt 1", "ust. 19 pkt 2", "ust. 19 pkt 3", "ust. 19 pkt 4", "ust. 2", "ust. 2 pkt 1", "ust. 2 pkt 2", "ust. 2 pkt 3", "ust. 20", "ust. 20 pkt 1", "ust. 20 pkt 2", "ust. 20 pkt 3", "ust. 21", "ust. 22", "ust. 23", "ust. 3", "ust. 3 pkt 1", "ust. 3 pkt 10", "ust. 3 pkt 11", "ust. 3 pkt 12", "ust. 3 pkt 13", "ust. 3 pkt 14", "ust. 3 pkt 2", "ust. 3 pkt 3", "ust. 3 pkt 4", "ust. 3 pkt 5", "ust. 3 pkt 6", "ust. 3 pkt 7", "ust. 3 pkt 7 lit. a", "ust. 3 pkt 7 lit. b", "ust. 3 pkt 7 lit. c", "ust. 3 pkt 7 lit. d", "ust. 3 pkt 8", "ust. 3 pkt 9", "ust. 4", "ust. 4 pkt 1", "ust. 4 pkt 2", "ust. 4 pkt 3", "ust. 4 pkt 4", "ust. 4 pkt 5", "ust. 4 pkt 6", "ust. 4 pkt 7", "ust. 5", "ust. 5 pkt 1", "ust. 5 pkt 1 lit. a", "ust. 5 pkt 1 lit. b", "ust. 5 pkt 1 lit. c", "ust. 5 pkt 1 lit. d", "ust. 5 pkt 1 lit. e", "ust. 5 pkt 10", "ust. 5 pkt 11", "ust. 5 pkt 12", "ust. 5 pkt 13", "ust. 5 pkt 14", "ust. 5 pkt 15", "ust. 5 pkt 15 lit. a", "ust. 5 pkt 15 lit. b", "ust. 5 pkt 15 lit. c", "ust. 5 pkt 16", "ust. 5 pkt 17", "ust. 5 pkt 18", "ust. 5 pkt 19", "ust. 5 pkt 2", "ust. 5 pkt 20", "ust. 5 pkt 21", "ust. 5 pkt 3", "ust. 5 pkt 4", "ust. 5 pkt 5", "ust. 5 pkt 6", "ust. 5 pkt 7", "ust. 5 pkt 8", "ust. 5 pkt 8 lit. a", "ust. 5 pkt 8 lit. b", "ust. 5 pkt 9", "ust. 6", "ust. 6 pkt 1", "ust. 6 pkt 1 lit. a", "ust. 6 pkt 1 lit. b", "ust. 6 pkt 1 lit. c", "ust. 6 pkt 2", "ust. 6 pkt 2 lit. a", "ust. 6 pkt 2 lit. b", "ust. 6 pkt 3", "ust. 6 pkt 4", "ust. 6 pkt 5", "ust. 6 pkt 6", "ust. 6 pkt 7", "ust. 6 pkt 7 lit. a", "ust. 6 pkt 7 lit. b", "ust. 6 pkt 8", "ust. 6 pkt 8 lit. a", "ust. 6 pkt 8 lit. b", "ust. 6 pkt 8 lit. c", "ust. 7", "ust. 7 pkt 1", "ust. 7 pkt 2", "ust. 7 pkt 3", "ust. 7 pkt 4", "ust. 8", "ust. 8 pkt 1", "ust. 8 pkt 2", "ust. 8 pkt 3", "ust. 8 pkt 4", "ust. 9"]
  units := [⟨0, .ust⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .ust⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .ust⟩, ⟨13, .ust⟩, ⟨14, .pkt⟩, ⟨15, .lit⟩, ⟨16, .lit⟩, ⟨17, .pkt⟩, ⟨18, .ust⟩, ⟨19, .ust⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .ust⟩, ⟨28, .pkt⟩, ⟨29, .lit⟩, ⟨30, .lit⟩, ⟨31, .lit⟩, ⟨32, .lit⟩, ⟨33, .lit⟩, ⟨34, .pkt⟩, ⟨35, .lit⟩, ⟨36, .lit⟩, ⟨37, .lit⟩, ⟨38, .lit⟩, ⟨39, .pkt⟩, ⟨40, .lit⟩, ⟨41, .lit⟩, ⟨42, .lit⟩, ⟨43, .pkt⟩, ⟨44, .pkt⟩, ⟨45, .ust⟩, ⟨46, .pkt⟩, ⟨47, .pkt⟩, ⟨48, .pkt⟩, ⟨49, .ust⟩, ⟨50, .ust⟩, ⟨51, .ust⟩, ⟨52, .pkt⟩, ⟨53, .pkt⟩, ⟨54, .pkt⟩, ⟨55, .pkt⟩, ⟨56, .ust⟩, ⟨57, .pkt⟩, ⟨58, .pkt⟩, ⟨59, .pkt⟩, ⟨60, .ust⟩, ⟨61, .pkt⟩, ⟨62, .pkt⟩, ⟨63, .pkt⟩, ⟨64, .ust⟩, ⟨65, .ust⟩, ⟨66, .ust⟩, ⟨67, .ust⟩, ⟨68, .pkt⟩, ⟨69, .pkt⟩, ⟨70, .pkt⟩, ⟨71, .pkt⟩, ⟨72, .pkt⟩, ⟨73, .pkt⟩, ⟨74, .pkt⟩, ⟨75, .pkt⟩, ⟨76, .pkt⟩, ⟨77, .pkt⟩, ⟨78, .pkt⟩, ⟨79, .pkt⟩, ⟨80, .lit⟩, ⟨81, .lit⟩, ⟨82, .lit⟩, ⟨83, .lit⟩, ⟨84, .pkt⟩, ⟨85, .pkt⟩, ⟨86, .ust⟩, ⟨87, .pkt⟩, ⟨88, .pkt⟩, ⟨89, .pkt⟩, ⟨90, .pkt⟩, ⟨91, .pkt⟩, ⟨92, .pkt⟩, ⟨93, .pkt⟩, ⟨94, .ust⟩, ⟨95, .pkt⟩, ⟨96, .lit⟩, ⟨97, .lit⟩, ⟨98, .lit⟩, ⟨99, .lit⟩, ⟨100, .lit⟩, ⟨101, .pkt⟩, ⟨102, .pkt⟩, ⟨103, .pkt⟩, ⟨104, .pkt⟩, ⟨105, .pkt⟩, ⟨106, .pkt⟩, ⟨107, .lit⟩, ⟨108, .lit⟩, ⟨109, .lit⟩, ⟨110, .pkt⟩, ⟨111, .pkt⟩, ⟨112, .pkt⟩, ⟨113, .pkt⟩, ⟨114, .pkt⟩, ⟨115, .pkt⟩, ⟨116, .pkt⟩, ⟨117, .pkt⟩, ⟨118, .pkt⟩, ⟨119, .pkt⟩, ⟨120, .pkt⟩, ⟨121, .pkt⟩, ⟨122, .pkt⟩, ⟨123, .lit⟩, ⟨124, .lit⟩, ⟨125, .pkt⟩, ⟨126, .ust⟩, ⟨127, .pkt⟩, ⟨128, .lit⟩, ⟨129, .lit⟩, ⟨130, .lit⟩, ⟨131, .pkt⟩, ⟨132, .lit⟩, ⟨133, .lit⟩, ⟨134, .pkt⟩, ⟨135, .pkt⟩, ⟨136, .pkt⟩, ⟨137, .pkt⟩, ⟨138, .pkt⟩, ⟨139, .lit⟩, ⟨140, .lit⟩, ⟨141, .pkt⟩, ⟨142, .lit⟩, ⟨143, .lit⟩, ⟨144, .lit⟩, ⟨145, .ust⟩, ⟨146, .pkt⟩, ⟨147, .pkt⟩, ⟨148, .pkt⟩, ⟨149, .pkt⟩, ⟨150, .ust⟩, ⟨151, .pkt⟩, ⟨152, .pkt⟩, ⟨153, .pkt⟩, ⟨154, .pkt⟩, ⟨155, .ust⟩]
  refs := []
  repealed := []
  artNums := []
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := []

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

end PlLaw.Acts.DU_2013_1660

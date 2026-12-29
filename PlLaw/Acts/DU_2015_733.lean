import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2015/733: Rozporządzenie Ministra Infrastruktury i Rozwoju z dnia 7 maja 2015 r. w sprawie określenia obiektów, urządzeń i instalacji wchodzących w skład infrastruktury zapewniającej dostęp do portu o podstawowym znaczeniu dla gospodarki narodowej (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_2015_733
open PlLaw

def act : Act where
  eli := "DU/2015/733"
  title := "Rozporządzenie Ministra Infrastruktury i Rozwoju z dnia 7 maja 2015 r. w sprawie określenia obiektów, urządzeń i instalacji wchodzących w skład infrastruktury zapewniającej dostęp do portu o podstawowym znaczeniu dla gospodarki narodowej"
  addrs := #["ust. 1", "ust. 1 pkt 1", "ust. 1 pkt 1 lit. a", "ust. 1 pkt 1 lit. b", "ust. 1 pkt 1 lit. c", "ust. 1 pkt 10", "ust. 1 pkt 11", "ust. 1 pkt 12", "ust. 1 pkt 2", "ust. 1 pkt 2 lit. a", "ust. 1 pkt 2 lit. b", "ust. 1 pkt 2 lit. c", "ust. 1 pkt 2 lit. d", "ust. 1 pkt 2 lit. e", "ust. 1 pkt 3", "ust. 1 pkt 3 lit. a", "ust. 1 pkt 3 lit. b", "ust. 1 pkt 3 lit. c", "ust. 1 pkt 4", "ust. 1 pkt 4 lit. a", "ust. 1 pkt 4 lit. b", "ust. 1 pkt 4 lit. c", "ust. 1 pkt 4 lit. d", "ust. 1 pkt 4 lit. e", "ust. 1 pkt 5", "ust. 1 pkt 6", "ust. 1 pkt 6 lit. a", "ust. 1 pkt 6 lit. b", "ust. 1 pkt 6 lit. c", "ust. 1 pkt 6 lit. d", "ust. 1 pkt 6 lit. e", "ust. 1 pkt 7", "ust. 1 pkt 8", "ust. 1 pkt 8 lit. a", "ust. 1 pkt 8 lit. b", "ust. 1 pkt 8 lit. c", "ust. 1 pkt 8 lit. d", "ust. 1 pkt 8 lit. e", "ust. 1 pkt 8 lit. f", "ust. 1 pkt 9", "ust. 2", "ust. 2 pkt 1", "ust. 2 pkt 1 lit. a", "ust. 2 pkt 1 lit. b", "ust. 2 pkt 10", "ust. 2 pkt 11", "ust. 2 pkt 12", "ust. 2 pkt 2", "ust. 2 pkt 2 lit. a", "ust. 2 pkt 2 lit. b", "ust. 2 pkt 3", "ust. 2 pkt 3 lit. a", "ust. 2 pkt 3 lit. b", "ust. 2 pkt 4", "ust. 2 pkt 4 lit. a", "ust. 2 pkt 4 lit. b", "ust. 2 pkt 5", "ust. 2 pkt 6", "ust. 2 pkt 6 lit. a", "ust. 2 pkt 6 lit. b", "ust. 2 pkt 6 lit. c", "ust. 2 pkt 7", "ust. 2 pkt 8", "ust. 2 pkt 9", "ust. 3", "ust. 3 pkt 1", "ust. 3 pkt 1 lit. a", "ust. 3 pkt 1 lit. b", "ust. 3 pkt 1 lit. c", "ust. 3 pkt 1 lit. d", "ust. 3 pkt 1 lit. e", "ust. 3 pkt 1 lit. f", "ust. 3 pkt 1 lit. g", "ust. 3 pkt 1 lit. h", "ust. 3 pkt 10", "ust. 3 pkt 11", "ust. 3 pkt 12", "ust. 3 pkt 13", "ust. 3 pkt 13 lit. a", "ust. 3 pkt 13 lit. b", "ust. 3 pkt 13 lit. c", "ust. 3 pkt 13 lit. d", "ust. 3 pkt 13 lit. e", "ust. 3 pkt 14", "ust. 3 pkt 14 lit. a", "ust. 3 pkt 14 lit. b", "ust. 3 pkt 14 lit. c", "ust. 3 pkt 14 lit. d", "ust. 3 pkt 15", "ust. 3 pkt 15 lit. a", "ust. 3 pkt 15 lit. b", "ust. 3 pkt 15 lit. c", "ust. 3 pkt 15 lit. d", "ust. 3 pkt 16", "ust. 3 pkt 16 lit. a", "ust. 3 pkt 16 lit. b", "ust. 3 pkt 16 lit. c", "ust. 3 pkt 16 lit. d", "ust. 3 pkt 16 lit. e", "ust. 3 pkt 16 lit. f", "ust. 3 pkt 16 lit. g", "ust. 3 pkt 17", "ust. 3 pkt 18", "ust. 3 pkt 19", "ust. 3 pkt 2", "ust. 3 pkt 2 lit. a", "ust. 3 pkt 2 lit. b", "ust. 3 pkt 2 lit. c", "ust. 3 pkt 2 lit. d", "ust. 3 pkt 20", "ust. 3 pkt 21", "ust. 3 pkt 22", "ust. 3 pkt 23", "ust. 3 pkt 24", "ust. 3 pkt 25", "ust. 3 pkt 26", "ust. 3 pkt 27", "ust. 3 pkt 3", "ust. 3 pkt 3 lit. a", "ust. 3 pkt 3 lit. b", "ust. 3 pkt 4", "ust. 3 pkt 4 lit. a", "ust. 3 pkt 4 lit. b", "ust. 3 pkt 4 lit. c", "ust. 3 pkt 4 lit. d", "ust. 3 pkt 5", "ust. 3 pkt 6", "ust. 3 pkt 7", "ust. 3 pkt 7 lit. a", "ust. 3 pkt 7 lit. b", "ust. 3 pkt 7 lit. c", "ust. 3 pkt 7 lit. d", "ust. 3 pkt 7 lit. e", "ust. 3 pkt 7 lit. f", "ust. 3 pkt 7 lit. g", "ust. 3 pkt 8", "ust. 3 pkt 8 lit. a", "ust. 3 pkt 8 lit. b", "ust. 3 pkt 8 lit. c", "ust. 3 pkt 8 lit. d", "ust. 3 pkt 8 lit. e", "ust. 3 pkt 8 lit. f", "ust. 3 pkt 9", "ust. 3 pkt 9 lit. a", "ust. 3 pkt 9 lit. b", "ust. 3 pkt 9 lit. c", "ust. 3 pkt 9 lit. d", "ust. 4", "ust. 5"]
  units := [⟨0, .ust⟩, ⟨1, .pkt⟩, ⟨2, .lit⟩, ⟨3, .lit⟩, ⟨4, .lit⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .lit⟩, ⟨10, .lit⟩, ⟨11, .lit⟩, ⟨12, .lit⟩, ⟨13, .lit⟩, ⟨14, .pkt⟩, ⟨15, .lit⟩, ⟨16, .lit⟩, ⟨17, .lit⟩, ⟨18, .pkt⟩, ⟨19, .lit⟩, ⟨20, .lit⟩, ⟨21, .lit⟩, ⟨22, .lit⟩, ⟨23, .lit⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .lit⟩, ⟨27, .lit⟩, ⟨28, .lit⟩, ⟨29, .lit⟩, ⟨30, .lit⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .lit⟩, ⟨34, .lit⟩, ⟨35, .lit⟩, ⟨36, .lit⟩, ⟨37, .lit⟩, ⟨38, .lit⟩, ⟨39, .pkt⟩, ⟨40, .ust⟩, ⟨41, .pkt⟩, ⟨42, .lit⟩, ⟨43, .lit⟩, ⟨44, .pkt⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .pkt⟩, ⟨48, .lit⟩, ⟨49, .lit⟩, ⟨50, .pkt⟩, ⟨51, .lit⟩, ⟨52, .lit⟩, ⟨53, .pkt⟩, ⟨54, .lit⟩, ⟨55, .lit⟩, ⟨56, .pkt⟩, ⟨57, .pkt⟩, ⟨58, .lit⟩, ⟨59, .lit⟩, ⟨60, .lit⟩, ⟨61, .pkt⟩, ⟨62, .pkt⟩, ⟨63, .pkt⟩, ⟨64, .ust⟩, ⟨65, .pkt⟩, ⟨66, .lit⟩, ⟨67, .lit⟩, ⟨68, .lit⟩, ⟨69, .lit⟩, ⟨70, .lit⟩, ⟨71, .lit⟩, ⟨72, .lit⟩, ⟨73, .lit⟩, ⟨74, .pkt⟩, ⟨75, .pkt⟩, ⟨76, .pkt⟩, ⟨77, .pkt⟩, ⟨78, .lit⟩, ⟨79, .lit⟩, ⟨80, .lit⟩, ⟨81, .lit⟩, ⟨82, .lit⟩, ⟨83, .pkt⟩, ⟨84, .lit⟩, ⟨85, .lit⟩, ⟨86, .lit⟩, ⟨87, .lit⟩, ⟨88, .pkt⟩, ⟨89, .lit⟩, ⟨90, .lit⟩, ⟨91, .lit⟩, ⟨92, .lit⟩, ⟨93, .pkt⟩, ⟨94, .lit⟩, ⟨95, .lit⟩, ⟨96, .lit⟩, ⟨97, .lit⟩, ⟨98, .lit⟩, ⟨99, .lit⟩, ⟨100, .lit⟩, ⟨101, .pkt⟩, ⟨102, .pkt⟩, ⟨103, .pkt⟩, ⟨104, .pkt⟩, ⟨105, .lit⟩, ⟨106, .lit⟩, ⟨107, .lit⟩, ⟨108, .lit⟩, ⟨109, .pkt⟩, ⟨110, .pkt⟩, ⟨111, .pkt⟩, ⟨112, .pkt⟩, ⟨113, .pkt⟩, ⟨114, .pkt⟩, ⟨115, .pkt⟩, ⟨116, .pkt⟩, ⟨117, .pkt⟩, ⟨118, .lit⟩, ⟨119, .lit⟩, ⟨120, .pkt⟩, ⟨121, .lit⟩, ⟨122, .lit⟩, ⟨123, .lit⟩, ⟨124, .lit⟩, ⟨125, .pkt⟩, ⟨126, .pkt⟩, ⟨127, .pkt⟩, ⟨128, .lit⟩, ⟨129, .lit⟩, ⟨130, .lit⟩, ⟨131, .lit⟩, ⟨132, .lit⟩, ⟨133, .lit⟩, ⟨134, .lit⟩, ⟨135, .pkt⟩, ⟨136, .lit⟩, ⟨137, .lit⟩, ⟨138, .lit⟩, ⟨139, .lit⟩, ⟨140, .lit⟩, ⟨141, .lit⟩, ⟨142, .pkt⟩, ⟨143, .lit⟩, ⟨144, .lit⟩, ⟨145, .lit⟩, ⟨146, .lit⟩, ⟨147, .ust⟩, ⟨148, .ust⟩]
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

end PlLaw.Acts.DU_2015_733

import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2026/872: Rozporządzenie Ministra Spraw Wewnętrznych i Administracji z dnia 24 czerwca 2026 r. w sprawie szczegółowej organizacji krajowego systemu ratowniczo-gaśniczego (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_2026_872
open PlLaw

def act : Act where
  eli := "DU/2026/872"
  title := "Rozporządzenie Ministra Spraw Wewnętrznych i Administracji z dnia 24 czerwca 2026 r. w sprawie szczegółowej organizacji krajowego systemu ratowniczo-gaśniczego"
  addrs := #["ust. 1", "ust. 1 pkt 1", "ust. 1 pkt 10", "ust. 1 pkt 11", "ust. 1 pkt 12", "ust. 1 pkt 13", "ust. 1 pkt 14", "ust. 1 pkt 15", "ust. 1 pkt 16", "ust. 1 pkt 17", "ust. 1 pkt 2", "ust. 1 pkt 3", "ust. 1 pkt 4", "ust. 1 pkt 4 lit. a", "ust. 1 pkt 4 lit. b", "ust. 1 pkt 4 lit. c", "ust. 1 pkt 4 lit. d", "ust. 1 pkt 4 lit. e", "ust. 1 pkt 5", "ust. 1 pkt 5 lit. a", "ust. 1 pkt 5 lit. b", "ust. 1 pkt 5 lit. c", "ust. 1 pkt 5 lit. d", "ust. 1 pkt 6", "ust. 1 pkt 7", "ust. 1 pkt 8", "ust. 1 pkt 9", "ust. 10", "ust. 10 pkt 1", "ust. 10 pkt 2", "ust. 11", "ust. 12", "ust. 13", "ust. 14", "ust. 15", "ust. 16", "ust. 17", "ust. 18", "ust. 19", "ust. 2", "ust. 2 pkt 1", "ust. 2 pkt 1 lit. a", "ust. 2 pkt 1 lit. b", "ust. 2 pkt 1 lit. c", "ust. 2 pkt 1 lit. d", "ust. 2 pkt 10", "ust. 2 pkt 10 lit. a", "ust. 2 pkt 10 lit. b", "ust. 2 pkt 10 lit. c", "ust. 2 pkt 11", "ust. 2 pkt 12", "ust. 2 pkt 13", "ust. 2 pkt 14", "ust. 2 pkt 15", "ust. 2 pkt 16", "ust. 2 pkt 17", "ust. 2 pkt 18", "ust. 2 pkt 19", "ust. 2 pkt 2", "ust. 2 pkt 2 lit. a", "ust. 2 pkt 2 lit. b", "ust. 2 pkt 20", "ust. 2 pkt 21", "ust. 2 pkt 22", "ust. 2 pkt 23", "ust. 2 pkt 24", "ust. 2 pkt 25", "ust. 2 pkt 3", "ust. 2 pkt 3 lit. a", "ust. 2 pkt 3 lit. b", "ust. 2 pkt 4", "ust. 2 pkt 4 lit. a", "ust. 2 pkt 4 lit. b", "ust. 2 pkt 4 lit. c", "ust. 2 pkt 4 lit. d", "ust. 2 pkt 5", "ust. 2 pkt 5 lit. a", "ust. 2 pkt 5 lit. b", "ust. 2 pkt 5 lit. c", "ust. 2 pkt 5 lit. d", "ust. 2 pkt 5 lit. e", "ust. 2 pkt 6", "ust. 2 pkt 7", "ust. 2 pkt 8", "ust. 2 pkt 9", "ust. 20", "ust. 20 pkt 1", "ust. 20 pkt 2", "ust. 20 pkt 3", "ust. 20 pkt 4", "ust. 20 pkt 5", "ust. 20 pkt 6", "ust. 20 pkt 7", "ust. 20 pkt 8", "ust. 20 pkt 9", "ust. 21", "ust. 22", "ust. 23", "ust. 23 pkt 1", "ust. 23 pkt 2", "ust. 23 pkt 3", "ust. 24", "ust. 25", "ust. 26", "ust. 27", "ust. 28", "ust. 29", "ust. 3", "ust. 3 pkt 1", "ust. 3 pkt 10", "ust. 3 pkt 11", "ust. 3 pkt 12", "ust. 3 pkt 13", "ust. 3 pkt 14", "ust. 3 pkt 15", "ust. 3 pkt 16", "ust. 3 pkt 17", "ust. 3 pkt 18", "ust. 3 pkt 19", "ust. 3 pkt 2", "ust. 3 pkt 20", "ust. 3 pkt 21", "ust. 3 pkt 3", "ust. 3 pkt 4", "ust. 3 pkt 5", "ust. 3 pkt 6", "ust. 3 pkt 7", "ust. 3 pkt 8", "ust. 3 pkt 9", "ust. 30", "ust. 31", "ust. 32", "ust. 33", "ust. 34", "ust. 35", "ust. 36", "ust. 36 pkt 1", "ust. 36 pkt 2", "ust. 36 pkt 3", "ust. 36 pkt 4", "ust. 36 pkt 5", "ust. 37", "ust. 38", "ust. 39", "ust. 4", "ust. 4 pkt 1", "ust. 4 pkt 2", "ust. 4 pkt 3", "ust. 4 pkt 4", "ust. 40", "ust. 41", "ust. 41 pkt 1", "ust. 41 pkt 10", "ust. 41 pkt 11", "ust. 41 pkt 12", "ust. 41 pkt 13", "ust. 41 pkt 14", "ust. 41 pkt 15", "ust. 41 pkt 2", "ust. 41 pkt 3", "ust. 41 pkt 4", "ust. 41 pkt 5", "ust. 41 pkt 6", "ust. 41 pkt 7", "ust. 41 pkt 8", "ust. 41 pkt 9", "ust. 42", "ust. 42 pkt 1", "ust. 42 pkt 2", "ust. 42 pkt 3", "ust. 42 pkt 4", "ust. 42 pkt 5", "ust. 43", "ust. 44", "ust. 45", "ust. 46", "ust. 47", "ust. 48", "ust. 49", "ust. 5", "ust. 50", "ust. 51", "ust. 52", "ust. 52 pkt 1", "ust. 52 pkt 2", "ust. 52 pkt 3", "ust. 53", "ust. 54", "ust. 55", "ust. 55 pkt 1", "ust. 55 pkt 1 lit. a", "ust. 55 pkt 1 lit. b", "ust. 55 pkt 2", "ust. 55 pkt 3", "ust. 55 pkt 4", "ust. 55 pkt 5", "ust. 56", "ust. 57", "ust. 58", "ust. 6", "ust. 7", "ust. 7 pkt 1", "ust. 7 pkt 2", "ust. 7 pkt 3", "ust. 8", "ust. 9", "ust. 9 pkt 1", "ust. 9 pkt 2"]
  units := [⟨0, .ust⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .pkt⟩, ⟨13, .lit⟩, ⟨14, .lit⟩, ⟨15, .lit⟩, ⟨16, .lit⟩, ⟨17, .lit⟩, ⟨18, .pkt⟩, ⟨19, .lit⟩, ⟨20, .lit⟩, ⟨21, .lit⟩, ⟨22, .lit⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .ust⟩, ⟨28, .pkt⟩, ⟨29, .pkt⟩, ⟨30, .ust⟩, ⟨31, .ust⟩, ⟨32, .ust⟩, ⟨33, .ust⟩, ⟨34, .ust⟩, ⟨35, .ust⟩, ⟨36, .ust⟩, ⟨37, .ust⟩, ⟨38, .ust⟩, ⟨39, .ust⟩, ⟨40, .pkt⟩, ⟨41, .lit⟩, ⟨42, .lit⟩, ⟨43, .lit⟩, ⟨44, .lit⟩, ⟨45, .pkt⟩, ⟨46, .lit⟩, ⟨47, .lit⟩, ⟨48, .lit⟩, ⟨49, .pkt⟩, ⟨50, .pkt⟩, ⟨51, .pkt⟩, ⟨52, .pkt⟩, ⟨53, .pkt⟩, ⟨54, .pkt⟩, ⟨55, .pkt⟩, ⟨56, .pkt⟩, ⟨57, .pkt⟩, ⟨58, .pkt⟩, ⟨59, .lit⟩, ⟨60, .lit⟩, ⟨61, .pkt⟩, ⟨62, .pkt⟩, ⟨63, .pkt⟩, ⟨64, .pkt⟩, ⟨65, .pkt⟩, ⟨66, .pkt⟩, ⟨67, .pkt⟩, ⟨68, .lit⟩, ⟨69, .lit⟩, ⟨70, .pkt⟩, ⟨71, .lit⟩, ⟨72, .lit⟩, ⟨73, .lit⟩, ⟨74, .lit⟩, ⟨75, .pkt⟩, ⟨76, .lit⟩, ⟨77, .lit⟩, ⟨78, .lit⟩, ⟨79, .lit⟩, ⟨80, .lit⟩, ⟨81, .pkt⟩, ⟨82, .pkt⟩, ⟨83, .pkt⟩, ⟨84, .pkt⟩, ⟨85, .ust⟩, ⟨86, .pkt⟩, ⟨87, .pkt⟩, ⟨88, .pkt⟩, ⟨89, .pkt⟩, ⟨90, .pkt⟩, ⟨91, .pkt⟩, ⟨92, .pkt⟩, ⟨93, .pkt⟩, ⟨94, .pkt⟩, ⟨95, .ust⟩, ⟨96, .ust⟩, ⟨97, .ust⟩, ⟨98, .pkt⟩, ⟨99, .pkt⟩, ⟨100, .pkt⟩, ⟨101, .ust⟩, ⟨102, .ust⟩, ⟨103, .ust⟩, ⟨104, .ust⟩, ⟨105, .ust⟩, ⟨106, .ust⟩, ⟨107, .ust⟩, ⟨108, .pkt⟩, ⟨109, .pkt⟩, ⟨110, .pkt⟩, ⟨111, .pkt⟩, ⟨112, .pkt⟩, ⟨113, .pkt⟩, ⟨114, .pkt⟩, ⟨115, .pkt⟩, ⟨116, .pkt⟩, ⟨117, .pkt⟩, ⟨118, .pkt⟩, ⟨119, .pkt⟩, ⟨120, .pkt⟩, ⟨121, .pkt⟩, ⟨122, .pkt⟩, ⟨123, .pkt⟩, ⟨124, .pkt⟩, ⟨125, .pkt⟩, ⟨126, .pkt⟩, ⟨127, .pkt⟩, ⟨128, .pkt⟩, ⟨129, .ust⟩, ⟨130, .ust⟩, ⟨131, .ust⟩, ⟨132, .ust⟩, ⟨133, .ust⟩, ⟨134, .ust⟩, ⟨135, .ust⟩, ⟨136, .pkt⟩, ⟨137, .pkt⟩, ⟨138, .pkt⟩, ⟨139, .pkt⟩, ⟨140, .pkt⟩, ⟨141, .ust⟩, ⟨142, .ust⟩, ⟨143, .ust⟩, ⟨144, .ust⟩, ⟨145, .pkt⟩, ⟨146, .pkt⟩, ⟨147, .pkt⟩, ⟨148, .pkt⟩, ⟨149, .ust⟩, ⟨150, .ust⟩, ⟨151, .pkt⟩, ⟨152, .pkt⟩, ⟨153, .pkt⟩, ⟨154, .pkt⟩, ⟨155, .pkt⟩, ⟨156, .pkt⟩, ⟨157, .pkt⟩, ⟨158, .pkt⟩, ⟨159, .pkt⟩, ⟨160, .pkt⟩, ⟨161, .pkt⟩, ⟨162, .pkt⟩, ⟨163, .pkt⟩, ⟨164, .pkt⟩, ⟨165, .pkt⟩, ⟨166, .ust⟩, ⟨167, .pkt⟩, ⟨168, .pkt⟩, ⟨169, .pkt⟩, ⟨170, .pkt⟩, ⟨171, .pkt⟩, ⟨172, .ust⟩, ⟨173, .ust⟩, ⟨174, .ust⟩, ⟨175, .ust⟩, ⟨176, .ust⟩, ⟨177, .ust⟩, ⟨178, .ust⟩, ⟨179, .ust⟩, ⟨180, .ust⟩, ⟨181, .ust⟩, ⟨182, .ust⟩, ⟨183, .pkt⟩, ⟨184, .pkt⟩, ⟨185, .pkt⟩, ⟨186, .ust⟩, ⟨187, .ust⟩, ⟨188, .ust⟩, ⟨189, .pkt⟩, ⟨190, .lit⟩, ⟨191, .lit⟩, ⟨192, .pkt⟩, ⟨193, .pkt⟩, ⟨194, .pkt⟩, ⟨195, .pkt⟩, ⟨196, .ust⟩, ⟨197, .ust⟩, ⟨198, .ust⟩, ⟨199, .ust⟩, ⟨200, .ust⟩, ⟨201, .pkt⟩, ⟨202, .pkt⟩, ⟨203, .pkt⟩, ⟨204, .ust⟩, ⟨205, .ust⟩, ⟨206, .pkt⟩, ⟨207, .pkt⟩]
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

end PlLaw.Acts.DU_2026_872

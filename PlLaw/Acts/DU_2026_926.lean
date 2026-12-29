import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2026/926: Rozporządzenie Rady Ministrów z dnia 6 lipca 2026 r. w sprawie szczegółowych warunków, form i trybu realizacji Rządowego programu wspierania organów prowadzących szkoły podstawowe i placówki doskonalenia nauczycieli w zakresie wyposażenia lub doposażenia szkolnych pracowni do prowadzenia zajęć przyrody i zajęć praktyczno-technicznych na lata 2026-2029 - "Pracownie Kompas Jutra" (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_2026_926
open PlLaw

def act : Act where
  eli := "DU/2026/926"
  title := "Rozporządzenie Rady Ministrów z dnia 6 lipca 2026 r. w sprawie szczegółowych warunków, form i trybu realizacji Rządowego programu wspierania organów prowadzących szkoły podstawowe i placówki doskonalenia nauczycieli w zakresie wyposażenia lub doposażenia szkolnych pracowni do prowadzenia zajęć przyrody i zajęć praktyczno-technicznych na lata 2026-2029 - \"Pracownie Kompas Jutra\""
  addrs := #["ust. 1", "ust. 1 pkt 1", "ust. 1 pkt 10", "ust. 1 pkt 11", "ust. 1 pkt 2", "ust. 1 pkt 3", "ust. 1 pkt 4", "ust. 1 pkt 5", "ust. 1 pkt 6", "ust. 1 pkt 7", "ust. 1 pkt 8", "ust. 1 pkt 9", "ust. 10", "ust. 11", "ust. 11 pkt 1", "ust. 11 pkt 2", "ust. 11 pkt 3", "ust. 12", "ust. 13", "ust. 13 pkt 1", "ust. 13 pkt 2", "ust. 13 pkt 3", "ust. 14", "ust. 15", "ust. 16", "ust. 17", "ust. 18", "ust. 19", "ust. 2", "ust. 2 pkt 1", "ust. 2 pkt 2", "ust. 2 pkt 3", "ust. 2 pkt 4", "ust. 2 pkt 5", "ust. 2 pkt 6", "ust. 2 pkt 7", "ust. 2 pkt 8", "ust. 2 pkt 9", "ust. 20", "ust. 21", "ust. 3", "ust. 3 pkt 1", "ust. 3 pkt 1 lit. a", "ust. 3 pkt 1 lit. b", "ust. 3 pkt 1 lit. c", "ust. 3 pkt 1 lit. d", "ust. 3 pkt 2", "ust. 3 pkt 2 lit. a", "ust. 3 pkt 2 lit. b", "ust. 3 pkt 2 lit. c", "ust. 3 pkt 2 lit. d", "ust. 3 pkt 3", "ust. 3 pkt 4", "ust. 4", "ust. 4 pkt 1", "ust. 4 pkt 2", "ust. 4 pkt 3", "ust. 4 pkt 4", "ust. 5", "ust. 5 pkt 1", "ust. 5 pkt 10", "ust. 5 pkt 100", "ust. 5 pkt 101", "ust. 5 pkt 102", "ust. 5 pkt 103", "ust. 5 pkt 11", "ust. 5 pkt 12", "ust. 5 pkt 13", "ust. 5 pkt 14", "ust. 5 pkt 15", "ust. 5 pkt 16", "ust. 5 pkt 17", "ust. 5 pkt 18", "ust. 5 pkt 19", "ust. 5 pkt 2", "ust. 5 pkt 20", "ust. 5 pkt 21", "ust. 5 pkt 22", "ust. 5 pkt 23", "ust. 5 pkt 24", "ust. 5 pkt 25", "ust. 5 pkt 26", "ust. 5 pkt 27", "ust. 5 pkt 28", "ust. 5 pkt 29", "ust. 5 pkt 3", "ust. 5 pkt 30", "ust. 5 pkt 31", "ust. 5 pkt 32", "ust. 5 pkt 33", "ust. 5 pkt 34", "ust. 5 pkt 35", "ust. 5 pkt 36", "ust. 5 pkt 37", "ust. 5 pkt 38", "ust. 5 pkt 39", "ust. 5 pkt 4", "ust. 5 pkt 40", "ust. 5 pkt 41", "ust. 5 pkt 42", "ust. 5 pkt 43", "ust. 5 pkt 44", "ust. 5 pkt 45", "ust. 5 pkt 46", "ust. 5 pkt 47", "ust. 5 pkt 48", "ust. 5 pkt 49", "ust. 5 pkt 5", "ust. 5 pkt 50", "ust. 5 pkt 51", "ust. 5 pkt 52", "ust. 5 pkt 53", "ust. 5 pkt 54", "ust. 5 pkt 55", "ust. 5 pkt 56", "ust. 5 pkt 57", "ust. 5 pkt 58", "ust. 5 pkt 59", "ust. 5 pkt 6", "ust. 5 pkt 60", "ust. 5 pkt 61", "ust. 5 pkt 62", "ust. 5 pkt 63", "ust. 5 pkt 64", "ust. 5 pkt 65", "ust. 5 pkt 66", "ust. 5 pkt 67", "ust. 5 pkt 68", "ust. 5 pkt 69", "ust. 5 pkt 7", "ust. 5 pkt 70", "ust. 5 pkt 71", "ust. 5 pkt 72", "ust. 5 pkt 73", "ust. 5 pkt 74", "ust. 5 pkt 75", "ust. 5 pkt 76", "ust. 5 pkt 77", "ust. 5 pkt 78", "ust. 5 pkt 79", "ust. 5 pkt 8", "ust. 5 pkt 80", "ust. 5 pkt 81", "ust. 5 pkt 82", "ust. 5 pkt 83", "ust. 5 pkt 84", "ust. 5 pkt 85", "ust. 5 pkt 86", "ust. 5 pkt 87", "ust. 5 pkt 88", "ust. 5 pkt 89", "ust. 5 pkt 9", "ust. 5 pkt 90", "ust. 5 pkt 91", "ust. 5 pkt 92", "ust. 5 pkt 93", "ust. 5 pkt 94", "ust. 5 pkt 95", "ust. 5 pkt 96", "ust. 5 pkt 97", "ust. 5 pkt 98", "ust. 5 pkt 99", "ust. 6", "ust. 6 pkt 1", "ust. 6 pkt 10", "ust. 6 pkt 11", "ust. 6 pkt 12", "ust. 6 pkt 13", "ust. 6 pkt 14", "ust. 6 pkt 15", "ust. 6 pkt 16", "ust. 6 pkt 17", "ust. 6 pkt 18", "ust. 6 pkt 19", "ust. 6 pkt 2", "ust. 6 pkt 20", "ust. 6 pkt 21", "ust. 6 pkt 22", "ust. 6 pkt 23", "ust. 6 pkt 24", "ust. 6 pkt 25", "ust. 6 pkt 26", "ust. 6 pkt 27", "ust. 6 pkt 28", "ust. 6 pkt 29", "ust. 6 pkt 3", "ust. 6 pkt 30", "ust. 6 pkt 31", "ust. 6 pkt 32", "ust. 6 pkt 33", "ust. 6 pkt 34", "ust. 6 pkt 35", "ust. 6 pkt 36", "ust. 6 pkt 37", "ust. 6 pkt 38", "ust. 6 pkt 39", "ust. 6 pkt 4", "ust. 6 pkt 40", "ust. 6 pkt 41", "ust. 6 pkt 42", "ust. 6 pkt 43", "ust. 6 pkt 44", "ust. 6 pkt 45", "ust. 6 pkt 46", "ust. 6 pkt 47", "ust. 6 pkt 48", "ust. 6 pkt 49", "ust. 6 pkt 5", "ust. 6 pkt 50", "ust. 6 pkt 51", "ust. 6 pkt 52", "ust. 6 pkt 53", "ust. 6 pkt 54", "ust. 6 pkt 55", "ust. 6 pkt 56", "ust. 6 pkt 57", "ust. 6 pkt 58", "ust. 6 pkt 59", "ust. 6 pkt 6", "ust. 6 pkt 60", "ust. 6 pkt 61", "ust. 6 pkt 7", "ust. 6 pkt 8", "ust. 6 pkt 9", "ust. 7", "ust. 7 pkt 1", "ust. 7 pkt 2", "ust. 7 pkt 3", "ust. 8", "ust. 9"]
  units := [⟨0, .ust⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .ust⟩, ⟨13, .ust⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .ust⟩, ⟨18, .ust⟩, ⟨19, .pkt⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .ust⟩, ⟨23, .ust⟩, ⟨24, .ust⟩, ⟨25, .ust⟩, ⟨26, .ust⟩, ⟨27, .ust⟩, ⟨28, .ust⟩, ⟨29, .pkt⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .pkt⟩, ⟨34, .pkt⟩, ⟨35, .pkt⟩, ⟨36, .pkt⟩, ⟨37, .pkt⟩, ⟨38, .ust⟩, ⟨39, .ust⟩, ⟨40, .ust⟩, ⟨41, .pkt⟩, ⟨42, .lit⟩, ⟨43, .lit⟩, ⟨44, .lit⟩, ⟨45, .lit⟩, ⟨46, .pkt⟩, ⟨47, .lit⟩, ⟨48, .lit⟩, ⟨49, .lit⟩, ⟨50, .lit⟩, ⟨51, .pkt⟩, ⟨52, .pkt⟩, ⟨53, .ust⟩, ⟨54, .pkt⟩, ⟨55, .pkt⟩, ⟨56, .pkt⟩, ⟨57, .pkt⟩, ⟨58, .ust⟩, ⟨59, .pkt⟩, ⟨60, .pkt⟩, ⟨61, .pkt⟩, ⟨62, .pkt⟩, ⟨63, .pkt⟩, ⟨64, .pkt⟩, ⟨65, .pkt⟩, ⟨66, .pkt⟩, ⟨67, .pkt⟩, ⟨68, .pkt⟩, ⟨69, .pkt⟩, ⟨70, .pkt⟩, ⟨71, .pkt⟩, ⟨72, .pkt⟩, ⟨73, .pkt⟩, ⟨74, .pkt⟩, ⟨75, .pkt⟩, ⟨76, .pkt⟩, ⟨77, .pkt⟩, ⟨78, .pkt⟩, ⟨79, .pkt⟩, ⟨80, .pkt⟩, ⟨81, .pkt⟩, ⟨82, .pkt⟩, ⟨83, .pkt⟩, ⟨84, .pkt⟩, ⟨85, .pkt⟩, ⟨86, .pkt⟩, ⟨87, .pkt⟩, ⟨88, .pkt⟩, ⟨89, .pkt⟩, ⟨90, .pkt⟩, ⟨91, .pkt⟩, ⟨92, .pkt⟩, ⟨93, .pkt⟩, ⟨94, .pkt⟩, ⟨95, .pkt⟩, ⟨96, .pkt⟩, ⟨97, .pkt⟩, ⟨98, .pkt⟩, ⟨99, .pkt⟩, ⟨100, .pkt⟩, ⟨101, .pkt⟩, ⟨102, .pkt⟩, ⟨103, .pkt⟩, ⟨104, .pkt⟩, ⟨105, .pkt⟩, ⟨106, .pkt⟩, ⟨107, .pkt⟩, ⟨108, .pkt⟩, ⟨109, .pkt⟩, ⟨110, .pkt⟩, ⟨111, .pkt⟩, ⟨112, .pkt⟩, ⟨113, .pkt⟩, ⟨114, .pkt⟩, ⟨115, .pkt⟩, ⟨116, .pkt⟩, ⟨117, .pkt⟩, ⟨118, .pkt⟩, ⟨119, .pkt⟩, ⟨120, .pkt⟩, ⟨121, .pkt⟩, ⟨122, .pkt⟩, ⟨123, .pkt⟩, ⟨124, .pkt⟩, ⟨125, .pkt⟩, ⟨126, .pkt⟩, ⟨127, .pkt⟩, ⟨128, .pkt⟩, ⟨129, .pkt⟩, ⟨130, .pkt⟩, ⟨131, .pkt⟩, ⟨132, .pkt⟩, ⟨133, .pkt⟩, ⟨134, .pkt⟩, ⟨135, .pkt⟩, ⟨136, .pkt⟩, ⟨137, .pkt⟩, ⟨138, .pkt⟩, ⟨139, .pkt⟩, ⟨140, .pkt⟩, ⟨141, .pkt⟩, ⟨142, .pkt⟩, ⟨143, .pkt⟩, ⟨144, .pkt⟩, ⟨145, .pkt⟩, ⟨146, .pkt⟩, ⟨147, .pkt⟩, ⟨148, .pkt⟩, ⟨149, .pkt⟩, ⟨150, .pkt⟩, ⟨151, .pkt⟩, ⟨152, .pkt⟩, ⟨153, .pkt⟩, ⟨154, .pkt⟩, ⟨155, .pkt⟩, ⟨156, .pkt⟩, ⟨157, .pkt⟩, ⟨158, .pkt⟩, ⟨159, .pkt⟩, ⟨160, .pkt⟩, ⟨161, .pkt⟩, ⟨162, .ust⟩, ⟨163, .pkt⟩, ⟨164, .pkt⟩, ⟨165, .pkt⟩, ⟨166, .pkt⟩, ⟨167, .pkt⟩, ⟨168, .pkt⟩, ⟨169, .pkt⟩, ⟨170, .pkt⟩, ⟨171, .pkt⟩, ⟨172, .pkt⟩, ⟨173, .pkt⟩, ⟨174, .pkt⟩, ⟨175, .pkt⟩, ⟨176, .pkt⟩, ⟨177, .pkt⟩, ⟨178, .pkt⟩, ⟨179, .pkt⟩, ⟨180, .pkt⟩, ⟨181, .pkt⟩, ⟨182, .pkt⟩, ⟨183, .pkt⟩, ⟨184, .pkt⟩, ⟨185, .pkt⟩, ⟨186, .pkt⟩, ⟨187, .pkt⟩, ⟨188, .pkt⟩, ⟨189, .pkt⟩, ⟨190, .pkt⟩, ⟨191, .pkt⟩, ⟨192, .pkt⟩, ⟨193, .pkt⟩, ⟨194, .pkt⟩, ⟨195, .pkt⟩, ⟨196, .pkt⟩, ⟨197, .pkt⟩, ⟨198, .pkt⟩, ⟨199, .pkt⟩, ⟨200, .pkt⟩, ⟨201, .pkt⟩, ⟨202, .pkt⟩, ⟨203, .pkt⟩, ⟨204, .pkt⟩, ⟨205, .pkt⟩, ⟨206, .pkt⟩, ⟨207, .pkt⟩, ⟨208, .pkt⟩, ⟨209, .pkt⟩, ⟨210, .pkt⟩, ⟨211, .pkt⟩, ⟨212, .pkt⟩, ⟨213, .pkt⟩, ⟨214, .pkt⟩, ⟨215, .pkt⟩, ⟨216, .pkt⟩, ⟨217, .pkt⟩, ⟨218, .pkt⟩, ⟨219, .pkt⟩, ⟨220, .pkt⟩, ⟨221, .pkt⟩, ⟨222, .pkt⟩, ⟨223, .pkt⟩, ⟨224, .ust⟩, ⟨225, .pkt⟩, ⟨226, .pkt⟩, ⟨227, .pkt⟩, ⟨228, .ust⟩, ⟨229, .ust⟩]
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

end PlLaw.Acts.DU_2026_926

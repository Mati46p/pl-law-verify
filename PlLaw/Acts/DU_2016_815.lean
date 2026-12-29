import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2016/815: Rozporządzenie Ministra Rozwoju z dnia 2 czerwca 2016 r. w sprawie wymagań dla przyrządów pomiarowych (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_2016_815
open PlLaw

def act : Act where
  eli := "DU/2016/815"
  title := "Rozporządzenie Ministra Rozwoju z dnia 2 czerwca 2016 r. w sprawie wymagań dla przyrządów pomiarowych"
  addrs := #["ust. 1", "ust. 1 pkt 1", "ust. 1 pkt 2", "ust. 1 pkt 3", "ust. 1 pkt 4", "ust. 1 pkt 5", "ust. 10", "ust. 10 pkt 1", "ust. 10 pkt 2", "ust. 10 pkt 2 lit. a", "ust. 10 pkt 2 lit. b", "ust. 11", "ust. 11 pkt 1", "ust. 11 pkt 2", "ust. 11 pkt 3", "ust. 12", "ust. 12 pkt 1", "ust. 12 pkt 2", "ust. 12 pkt 3", "ust. 12 pkt 4", "ust. 12 pkt 5", "ust. 12 pkt 6", "ust. 12 pkt 7", "ust. 13", "ust. 13 pkt 1", "ust. 13 pkt 2", "ust. 13 pkt 3", "ust. 13 pkt 4", "ust. 14", "ust. 14 pkt 1", "ust. 14 pkt 2", "ust. 14 pkt 3", "ust. 14 pkt 4", "ust. 14 pkt 4 lit. a", "ust. 14 pkt 4 lit. b", "ust. 15", "ust. 16", "ust. 16 pkt 1", "ust. 16 pkt 2", "ust. 16 pkt 3", "ust. 17", "ust. 18", "ust. 19", "ust. 2", "ust. 2 pkt 1", "ust. 2 pkt 10", "ust. 2 pkt 2", "ust. 2 pkt 3", "ust. 2 pkt 4", "ust. 2 pkt 4 lit. a", "ust. 2 pkt 4 lit. b", "ust. 2 pkt 4 lit. c", "ust. 2 pkt 5", "ust. 2 pkt 6", "ust. 2 pkt 6 lit. a", "ust. 2 pkt 6 lit. b", "ust. 2 pkt 6 lit. c", "ust. 2 pkt 6 lit. d", "ust. 2 pkt 6 lit. e", "ust. 2 pkt 7", "ust. 2 pkt 8", "ust. 2 pkt 8 lit. a", "ust. 2 pkt 8 lit. b", "ust. 2 pkt 9", "ust. 2 pkt 9 lit. a", "ust. 2 pkt 9 lit. b", "ust. 2 pkt 9 lit. c", "ust. 20", "ust. 21", "ust. 22", "ust. 23", "ust. 23 pkt 1", "ust. 23 pkt 2", "ust. 23 pkt 3", "ust. 24", "ust. 25", "ust. 26", "ust. 26 pkt 1", "ust. 26 pkt 2", "ust. 26 pkt 3", "ust. 27", "ust. 27 pkt 1", "ust. 27 pkt 2", "ust. 28", "ust. 29", "ust. 29 pkt 1", "ust. 29 pkt 2", "ust. 29 pkt 2 lit. a", "ust. 29 pkt 2 lit. b", "ust. 29 pkt 2 lit. c", "ust. 29 pkt 2 lit. d", "ust. 29 pkt 3", "ust. 29 pkt 4", "ust. 29 pkt 5", "ust. 3", "ust. 3 pkt 1", "ust. 3 pkt 1 lit. a", "ust. 3 pkt 1 lit. b", "ust. 3 pkt 1 lit. c", "ust. 3 pkt 1 lit. d", "ust. 3 pkt 10", "ust. 3 pkt 11", "ust. 3 pkt 12", "ust. 3 pkt 13", "ust. 3 pkt 14", "ust. 3 pkt 15", "ust. 3 pkt 16", "ust. 3 pkt 17", "ust. 3 pkt 18", "ust. 3 pkt 19", "ust. 3 pkt 2", "ust. 3 pkt 20", "ust. 3 pkt 21", "ust. 3 pkt 22", "ust. 3 pkt 23", "ust. 3 pkt 24", "ust. 3 pkt 25", "ust. 3 pkt 26", "ust. 3 pkt 27", "ust. 3 pkt 28", "ust. 3 pkt 3", "ust. 3 pkt 4", "ust. 3 pkt 5", "ust. 3 pkt 6", "ust. 3 pkt 7", "ust. 3 pkt 8", "ust. 3 pkt 9", "ust. 30", "ust. 31", "ust. 32", "ust. 32 pkt 1", "ust. 32 pkt 1 lit. a", "ust. 32 pkt 1 lit. b", "ust. 32 pkt 1 lit. c", "ust. 32 pkt 10", "ust. 32 pkt 10 lit. a", "ust. 32 pkt 10 lit. b", "ust. 32 pkt 11", "ust. 32 pkt 11 lit. a", "ust. 32 pkt 11 lit. b", "ust. 32 pkt 11 lit. c", "ust. 32 pkt 2", "ust. 32 pkt 2 lit. a", "ust. 32 pkt 2 lit. b", "ust. 32 pkt 2 lit. c", "ust. 32 pkt 3", "ust. 32 pkt 3 lit. a", "ust. 32 pkt 3 lit. b", "ust. 32 pkt 3 lit. c", "ust. 32 pkt 4", "ust. 32 pkt 4 lit. a", "ust. 32 pkt 4 lit. b", "ust. 32 pkt 4 lit. c", "ust. 32 pkt 5", "ust. 32 pkt 5 lit. a", "ust. 32 pkt 5 lit. b", "ust. 32 pkt 5 lit. c", "ust. 32 pkt 5 lit. d", "ust. 32 pkt 6", "ust. 32 pkt 6 lit. a", "ust. 32 pkt 6 lit. b", "ust. 32 pkt 6 lit. c", "ust. 32 pkt 7", "ust. 32 pkt 7 lit. a", "ust. 32 pkt 7 lit. b", "ust. 32 pkt 7 lit. c", "ust. 32 pkt 8", "ust. 32 pkt 8 lit. a", "ust. 32 pkt 8 lit. b", "ust. 32 pkt 8 lit. c", "ust. 32 pkt 8 lit. d", "ust. 32 pkt 8 lit. e", "ust. 32 pkt 9", "ust. 32 pkt 9 lit. a", "ust. 32 pkt 9 lit. b", "ust. 32 pkt 9 lit. c", "ust. 32 pkt 9 lit. d", "ust. 32 pkt 9 lit. e", "ust. 32 pkt 9 lit. f", "ust. 32 pkt 9 lit. g", "ust. 33", "ust. 34", "ust. 35", "ust. 35 pkt 1", "ust. 35 pkt 2", "ust. 35 pkt 3", "ust. 36", "ust. 36 pkt 1", "ust. 36 pkt 2", "ust. 36 pkt 3", "ust. 36 pkt 4", "ust. 36 pkt 5", "ust. 36 pkt 6", "ust. 36 pkt 7", "ust. 36 pkt 8", "ust. 36 pkt 8 lit. a", "ust. 36 pkt 8 lit. b", "ust. 36 pkt 9", "ust. 37", "ust. 38", "ust. 39", "ust. 39 pkt 1", "ust. 39 pkt 2", "ust. 39 pkt 3", "ust. 39 pkt 4", "ust. 39 pkt 5", "ust. 39 pkt 6", "ust. 4", "ust. 4 pkt 1", "ust. 4 pkt 10", "ust. 4 pkt 2", "ust. 4 pkt 3", "ust. 4 pkt 4", "ust. 4 pkt 5", "ust. 4 pkt 6", "ust. 4 pkt 7", "ust. 4 pkt 8", "ust. 4 pkt 9", "ust. 40", "ust. 41", "ust. 42", "ust. 43", "ust. 44", "ust. 45", "ust. 46", "ust. 47", "ust. 48", "ust. 49", "ust. 5", "ust. 6", "ust. 7", "ust. 8", "ust. 9", "ust. 9 pkt 1", "ust. 9 pkt 1 lit. a", "ust. 9 pkt 1 lit. b", "ust. 9 pkt 1 lit. c", "ust. 9 pkt 2", "ust. 9 pkt 3"]
  units := [⟨0, .ust⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .ust⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .lit⟩, ⟨10, .lit⟩, ⟨11, .ust⟩, ⟨12, .pkt⟩, ⟨13, .pkt⟩, ⟨14, .pkt⟩, ⟨15, .ust⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .pkt⟩, ⟨19, .pkt⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .ust⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .ust⟩, ⟨29, .pkt⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .lit⟩, ⟨34, .lit⟩, ⟨35, .ust⟩, ⟨36, .ust⟩, ⟨37, .pkt⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .ust⟩, ⟨41, .ust⟩, ⟨42, .ust⟩, ⟨43, .ust⟩, ⟨44, .pkt⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .pkt⟩, ⟨48, .pkt⟩, ⟨49, .lit⟩, ⟨50, .lit⟩, ⟨51, .lit⟩, ⟨52, .pkt⟩, ⟨53, .pkt⟩, ⟨54, .lit⟩, ⟨55, .lit⟩, ⟨56, .lit⟩, ⟨57, .lit⟩, ⟨58, .lit⟩, ⟨59, .pkt⟩, ⟨60, .pkt⟩, ⟨61, .lit⟩, ⟨62, .lit⟩, ⟨63, .pkt⟩, ⟨64, .lit⟩, ⟨65, .lit⟩, ⟨66, .lit⟩, ⟨67, .ust⟩, ⟨68, .ust⟩, ⟨69, .ust⟩, ⟨70, .ust⟩, ⟨71, .pkt⟩, ⟨72, .pkt⟩, ⟨73, .pkt⟩, ⟨74, .ust⟩, ⟨75, .ust⟩, ⟨76, .ust⟩, ⟨77, .pkt⟩, ⟨78, .pkt⟩, ⟨79, .pkt⟩, ⟨80, .ust⟩, ⟨81, .pkt⟩, ⟨82, .pkt⟩, ⟨83, .ust⟩, ⟨84, .ust⟩, ⟨85, .pkt⟩, ⟨86, .pkt⟩, ⟨87, .lit⟩, ⟨88, .lit⟩, ⟨89, .lit⟩, ⟨90, .lit⟩, ⟨91, .pkt⟩, ⟨92, .pkt⟩, ⟨93, .pkt⟩, ⟨94, .ust⟩, ⟨95, .pkt⟩, ⟨96, .lit⟩, ⟨97, .lit⟩, ⟨98, .lit⟩, ⟨99, .lit⟩, ⟨100, .pkt⟩, ⟨101, .pkt⟩, ⟨102, .pkt⟩, ⟨103, .pkt⟩, ⟨104, .pkt⟩, ⟨105, .pkt⟩, ⟨106, .pkt⟩, ⟨107, .pkt⟩, ⟨108, .pkt⟩, ⟨109, .pkt⟩, ⟨110, .pkt⟩, ⟨111, .pkt⟩, ⟨112, .pkt⟩, ⟨113, .pkt⟩, ⟨114, .pkt⟩, ⟨115, .pkt⟩, ⟨116, .pkt⟩, ⟨117, .pkt⟩, ⟨118, .pkt⟩, ⟨119, .pkt⟩, ⟨120, .pkt⟩, ⟨121, .pkt⟩, ⟨122, .pkt⟩, ⟨123, .pkt⟩, ⟨124, .pkt⟩, ⟨125, .pkt⟩, ⟨126, .pkt⟩, ⟨127, .ust⟩, ⟨128, .ust⟩, ⟨129, .ust⟩, ⟨130, .pkt⟩, ⟨131, .lit⟩, ⟨132, .lit⟩, ⟨133, .lit⟩, ⟨134, .pkt⟩, ⟨135, .lit⟩, ⟨136, .lit⟩, ⟨137, .pkt⟩, ⟨138, .lit⟩, ⟨139, .lit⟩, ⟨140, .lit⟩, ⟨141, .pkt⟩, ⟨142, .lit⟩, ⟨143, .lit⟩, ⟨144, .lit⟩, ⟨145, .pkt⟩, ⟨146, .lit⟩, ⟨147, .lit⟩, ⟨148, .lit⟩, ⟨149, .pkt⟩, ⟨150, .lit⟩, ⟨151, .lit⟩, ⟨152, .lit⟩, ⟨153, .pkt⟩, ⟨154, .lit⟩, ⟨155, .lit⟩, ⟨156, .lit⟩, ⟨157, .lit⟩, ⟨158, .pkt⟩, ⟨159, .lit⟩, ⟨160, .lit⟩, ⟨161, .lit⟩, ⟨162, .pkt⟩, ⟨163, .lit⟩, ⟨164, .lit⟩, ⟨165, .lit⟩, ⟨166, .pkt⟩, ⟨167, .lit⟩, ⟨168, .lit⟩, ⟨169, .lit⟩, ⟨170, .lit⟩, ⟨171, .lit⟩, ⟨172, .pkt⟩, ⟨173, .lit⟩, ⟨174, .lit⟩, ⟨175, .lit⟩, ⟨176, .lit⟩, ⟨177, .lit⟩, ⟨178, .lit⟩, ⟨179, .lit⟩, ⟨180, .ust⟩, ⟨181, .ust⟩, ⟨182, .ust⟩, ⟨183, .pkt⟩, ⟨184, .pkt⟩, ⟨185, .pkt⟩, ⟨186, .ust⟩, ⟨187, .pkt⟩, ⟨188, .pkt⟩, ⟨189, .pkt⟩, ⟨190, .pkt⟩, ⟨191, .pkt⟩, ⟨192, .pkt⟩, ⟨193, .pkt⟩, ⟨194, .pkt⟩, ⟨195, .lit⟩, ⟨196, .lit⟩, ⟨197, .pkt⟩, ⟨198, .ust⟩, ⟨199, .ust⟩, ⟨200, .ust⟩, ⟨201, .pkt⟩, ⟨202, .pkt⟩, ⟨203, .pkt⟩, ⟨204, .pkt⟩, ⟨205, .pkt⟩, ⟨206, .pkt⟩, ⟨207, .ust⟩, ⟨208, .pkt⟩, ⟨209, .pkt⟩, ⟨210, .pkt⟩, ⟨211, .pkt⟩, ⟨212, .pkt⟩, ⟨213, .pkt⟩, ⟨214, .pkt⟩, ⟨215, .pkt⟩, ⟨216, .pkt⟩, ⟨217, .pkt⟩, ⟨218, .ust⟩, ⟨219, .ust⟩, ⟨220, .ust⟩, ⟨221, .ust⟩, ⟨222, .ust⟩, ⟨223, .ust⟩, ⟨224, .ust⟩, ⟨225, .ust⟩, ⟨226, .ust⟩, ⟨227, .ust⟩, ⟨228, .ust⟩, ⟨229, .ust⟩, ⟨230, .ust⟩, ⟨231, .ust⟩, ⟨232, .ust⟩, ⟨233, .pkt⟩, ⟨234, .lit⟩, ⟨235, .lit⟩, ⟨236, .lit⟩, ⟨237, .pkt⟩, ⟨238, .pkt⟩]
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

end PlLaw.Acts.DU_2016_815

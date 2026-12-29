import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2002/1353: Rozporządzenie Rady Ministrów z dnia 3 września 2002 r. w sprawie zakresu, trybu oraz terminów dostarczania Komisji Papierów Wartościowych i Giełd niektórych informacji dotyczących działalności i sytuacji finansowej towarowych domów maklerskich. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_2002_1353
open PlLaw

def act : Act where
  eli := "DU/2002/1353"
  title := "Rozporządzenie Rady Ministrów z dnia 3 września 2002 r. w sprawie zakresu, trybu oraz terminów dostarczania Komisji Papierów Wartościowych i Giełd niektórych informacji dotyczących działalności i sytuacji finansowej towarowych domów maklerskich."
  addrs := #["ust. 1", "ust. 1 pkt 1", "ust. 1 pkt 1 lit. a", "ust. 1 pkt 1 lit. b", "ust. 1 pkt 1 lit. c", "ust. 1 pkt 10", "ust. 1 pkt 11", "ust. 1 pkt 2", "ust. 1 pkt 3", "ust. 1 pkt 4", "ust. 1 pkt 5", "ust. 1 pkt 5 lit. a", "ust. 1 pkt 5 lit. b", "ust. 1 pkt 6", "ust. 1 pkt 7", "ust. 1 pkt 8", "ust. 1 pkt 9", "ust. 10", "ust. 11", "ust. 11 pkt 1", "ust. 11 pkt 2", "ust. 11 pkt 3", "ust. 11 pkt 4", "ust. 12", "ust. 13", "ust. 14", "ust. 14 pkt 1", "ust. 14 pkt 2", "ust. 14 pkt 3", "ust. 15", "ust. 15 pkt 1", "ust. 15 pkt 2", "ust. 15 pkt 3", "ust. 15 pkt 4", "ust. 15 pkt 5", "ust. 16", "ust. 17", "ust. 17 pkt 1", "ust. 17 pkt 2", "ust. 17 pkt 3", "ust. 17 pkt 4", "ust. 17 pkt 5", "ust. 18", "ust. 19", "ust. 2", "ust. 2 pkt 1", "ust. 2 pkt 10", "ust. 2 pkt 11", "ust. 2 pkt 12", "ust. 2 pkt 13", "ust. 2 pkt 14", "ust. 2 pkt 15", "ust. 2 pkt 16", "ust. 2 pkt 17", "ust. 2 pkt 18", "ust. 2 pkt 19", "ust. 2 pkt 2", "ust. 2 pkt 20", "ust. 2 pkt 21", "ust. 2 pkt 22", "ust. 2 pkt 23", "ust. 2 pkt 24", "ust. 2 pkt 25", "ust. 2 pkt 26", "ust. 2 pkt 27", "ust. 2 pkt 28", "ust. 2 pkt 29", "ust. 2 pkt 3", "ust. 2 pkt 30", "ust. 2 pkt 31", "ust. 2 pkt 32", "ust. 2 pkt 33", "ust. 2 pkt 34", "ust. 2 pkt 4", "ust. 2 pkt 5", "ust. 2 pkt 6", "ust. 2 pkt 7", "ust. 2 pkt 8", "ust. 2 pkt 9", "ust. 20", "ust. 21", "ust. 22", "ust. 22 pkt 1", "ust. 22 pkt 1 lit. a", "ust. 22 pkt 1 lit. b", "ust. 22 pkt 1 lit. c", "ust. 22 pkt 2", "ust. 22 pkt 3", "ust. 22 pkt 4", "ust. 22 pkt 5", "ust. 23", "ust. 24", "ust. 24 pkt 1", "ust. 24 pkt 2", "ust. 24 pkt 3", "ust. 24 pkt 4", "ust. 25", "ust. 25 pkt 1", "ust. 25 pkt 2", "ust. 25 pkt 3", "ust. 25 pkt 4", "ust. 26", "ust. 26 pkt 1", "ust. 26 pkt 2", "ust. 26 pkt 3", "ust. 26 pkt 4", "ust. 26 pkt 5", "ust. 27", "ust. 27 pkt 1", "ust. 27 pkt 2", "ust. 27 pkt 3", "ust. 27 pkt 4", "ust. 27 pkt 5", "ust. 28", "ust. 28 pkt 1", "ust. 28 pkt 2", "ust. 28 pkt 3", "ust. 28 pkt 4", "ust. 29", "ust. 29 pkt 1", "ust. 29 pkt 2", "ust. 29 pkt 3", "ust. 29 pkt 4", "ust. 3", "ust. 3 pkt 1", "ust. 3 pkt 2", "ust. 30", "ust. 30 pkt 1", "ust. 30 pkt 2", "ust. 30 pkt 3", "ust. 30 pkt 4", "ust. 30 pkt 5", "ust. 31", "ust. 32", "ust. 33", "ust. 34", "ust. 35", "ust. 35 pkt 1", "ust. 35 pkt 2", "ust. 36", "ust. 37", "ust. 37 pkt 1", "ust. 37 pkt 10", "ust. 37 pkt 11", "ust. 37 pkt 12", "ust. 37 pkt 13", "ust. 37 pkt 14", "ust. 37 pkt 15", "ust. 37 pkt 16", "ust. 37 pkt 17", "ust. 37 pkt 18", "ust. 37 pkt 2", "ust. 37 pkt 3", "ust. 37 pkt 4", "ust. 37 pkt 5", "ust. 37 pkt 6", "ust. 37 pkt 7", "ust. 37 pkt 8", "ust. 37 pkt 9", "ust. 38", "ust. 38 pkt 1", "ust. 38 pkt 2", "ust. 39", "ust. 4", "ust. 4 pkt 1", "ust. 4 pkt 2", "ust. 40", "ust. 40 pkt 1", "ust. 40 pkt 2", "ust. 40 pkt 3", "ust. 40 pkt 4", "ust. 41", "ust. 41 pkt 1", "ust. 41 pkt 2", "ust. 41 pkt 3", "ust. 42", "ust. 43", "ust. 44", "ust. 45", "ust. 45 pkt 1", "ust. 45 pkt 2", "ust. 45 pkt 3", "ust. 45 pkt 4", "ust. 46", "ust. 46 pkt 1", "ust. 46 pkt 2", "ust. 46 pkt 3", "ust. 46 pkt 4", "ust. 47", "ust. 47 pkt 1", "ust. 47 pkt 2", "ust. 47 pkt 3", "ust. 47 pkt 4", "ust. 48", "ust. 48 pkt 1", "ust. 48 pkt 2", "ust. 48 pkt 3", "ust. 48 pkt 4", "ust. 49", "ust. 49 pkt 1", "ust. 49 pkt 2", "ust. 49 pkt 3", "ust. 49 pkt 4", "ust. 49 pkt 5", "ust. 5", "ust. 5 pkt 1", "ust. 5 pkt 2", "ust. 5 pkt 3", "ust. 5 pkt 4", "ust. 50", "ust. 51", "ust. 52", "ust. 53", "ust. 54", "ust. 54 pkt 1", "ust. 54 pkt 2", "ust. 55", "ust. 56", "ust. 57", "ust. 58", "ust. 59", "ust. 6", "ust. 6 pkt 1", "ust. 6 pkt 2", "ust. 6 pkt 3", "ust. 60", "ust. 61", "ust. 62", "ust. 63", "ust. 64", "ust. 65", "ust. 66", "ust. 7", "ust. 7 pkt 1", "ust. 7 pkt 2", "ust. 7 pkt 3", "ust. 7 pkt 4", "ust. 8", "ust. 8 pkt 1", "ust. 8 pkt 2", "ust. 8 pkt 3", "ust. 9"]
  units := [⟨0, .ust⟩, ⟨1, .pkt⟩, ⟨2, .lit⟩, ⟨3, .lit⟩, ⟨4, .lit⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .lit⟩, ⟨12, .lit⟩, ⟨13, .pkt⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .ust⟩, ⟨18, .ust⟩, ⟨19, .pkt⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .ust⟩, ⟨24, .ust⟩, ⟨25, .ust⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .ust⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .pkt⟩, ⟨34, .pkt⟩, ⟨35, .ust⟩, ⟨36, .ust⟩, ⟨37, .pkt⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .ust⟩, ⟨43, .ust⟩, ⟨44, .ust⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .pkt⟩, ⟨48, .pkt⟩, ⟨49, .pkt⟩, ⟨50, .pkt⟩, ⟨51, .pkt⟩, ⟨52, .pkt⟩, ⟨53, .pkt⟩, ⟨54, .pkt⟩, ⟨55, .pkt⟩, ⟨56, .pkt⟩, ⟨57, .pkt⟩, ⟨58, .pkt⟩, ⟨59, .pkt⟩, ⟨60, .pkt⟩, ⟨61, .pkt⟩, ⟨62, .pkt⟩, ⟨63, .pkt⟩, ⟨64, .pkt⟩, ⟨65, .pkt⟩, ⟨66, .pkt⟩, ⟨67, .pkt⟩, ⟨68, .pkt⟩, ⟨69, .pkt⟩, ⟨70, .pkt⟩, ⟨71, .pkt⟩, ⟨72, .pkt⟩, ⟨73, .pkt⟩, ⟨74, .pkt⟩, ⟨75, .pkt⟩, ⟨76, .pkt⟩, ⟨77, .pkt⟩, ⟨78, .pkt⟩, ⟨79, .ust⟩, ⟨80, .ust⟩, ⟨81, .ust⟩, ⟨82, .pkt⟩, ⟨83, .lit⟩, ⟨84, .lit⟩, ⟨85, .lit⟩, ⟨86, .pkt⟩, ⟨87, .pkt⟩, ⟨88, .pkt⟩, ⟨89, .pkt⟩, ⟨90, .ust⟩, ⟨91, .ust⟩, ⟨92, .pkt⟩, ⟨93, .pkt⟩, ⟨94, .pkt⟩, ⟨95, .pkt⟩, ⟨96, .ust⟩, ⟨97, .pkt⟩, ⟨98, .pkt⟩, ⟨99, .pkt⟩, ⟨100, .pkt⟩, ⟨101, .ust⟩, ⟨102, .pkt⟩, ⟨103, .pkt⟩, ⟨104, .pkt⟩, ⟨105, .pkt⟩, ⟨106, .pkt⟩, ⟨107, .ust⟩, ⟨108, .pkt⟩, ⟨109, .pkt⟩, ⟨110, .pkt⟩, ⟨111, .pkt⟩, ⟨112, .pkt⟩, ⟨113, .ust⟩, ⟨114, .pkt⟩, ⟨115, .pkt⟩, ⟨116, .pkt⟩, ⟨117, .pkt⟩, ⟨118, .ust⟩, ⟨119, .pkt⟩, ⟨120, .pkt⟩, ⟨121, .pkt⟩, ⟨122, .pkt⟩, ⟨123, .ust⟩, ⟨124, .pkt⟩, ⟨125, .pkt⟩, ⟨126, .ust⟩, ⟨127, .pkt⟩, ⟨128, .pkt⟩, ⟨129, .pkt⟩, ⟨130, .pkt⟩, ⟨131, .pkt⟩, ⟨132, .ust⟩, ⟨133, .ust⟩, ⟨134, .ust⟩, ⟨135, .ust⟩, ⟨136, .ust⟩, ⟨137, .pkt⟩, ⟨138, .pkt⟩, ⟨139, .ust⟩, ⟨140, .ust⟩, ⟨141, .pkt⟩, ⟨142, .pkt⟩, ⟨143, .pkt⟩, ⟨144, .pkt⟩, ⟨145, .pkt⟩, ⟨146, .pkt⟩, ⟨147, .pkt⟩, ⟨148, .pkt⟩, ⟨149, .pkt⟩, ⟨150, .pkt⟩, ⟨151, .pkt⟩, ⟨152, .pkt⟩, ⟨153, .pkt⟩, ⟨154, .pkt⟩, ⟨155, .pkt⟩, ⟨156, .pkt⟩, ⟨157, .pkt⟩, ⟨158, .pkt⟩, ⟨159, .ust⟩, ⟨160, .pkt⟩, ⟨161, .pkt⟩, ⟨162, .ust⟩, ⟨163, .ust⟩, ⟨164, .pkt⟩, ⟨165, .pkt⟩, ⟨166, .ust⟩, ⟨167, .pkt⟩, ⟨168, .pkt⟩, ⟨169, .pkt⟩, ⟨170, .pkt⟩, ⟨171, .ust⟩, ⟨172, .pkt⟩, ⟨173, .pkt⟩, ⟨174, .pkt⟩, ⟨175, .ust⟩, ⟨176, .ust⟩, ⟨177, .ust⟩, ⟨178, .ust⟩, ⟨179, .pkt⟩, ⟨180, .pkt⟩, ⟨181, .pkt⟩, ⟨182, .pkt⟩, ⟨183, .ust⟩, ⟨184, .pkt⟩, ⟨185, .pkt⟩, ⟨186, .pkt⟩, ⟨187, .pkt⟩, ⟨188, .ust⟩, ⟨189, .pkt⟩, ⟨190, .pkt⟩, ⟨191, .pkt⟩, ⟨192, .pkt⟩, ⟨193, .ust⟩, ⟨194, .pkt⟩, ⟨195, .pkt⟩, ⟨196, .pkt⟩, ⟨197, .pkt⟩, ⟨198, .ust⟩, ⟨199, .pkt⟩, ⟨200, .pkt⟩, ⟨201, .pkt⟩, ⟨202, .pkt⟩, ⟨203, .pkt⟩, ⟨204, .ust⟩, ⟨205, .pkt⟩, ⟨206, .pkt⟩, ⟨207, .pkt⟩, ⟨208, .pkt⟩, ⟨209, .ust⟩, ⟨210, .ust⟩, ⟨211, .ust⟩, ⟨212, .ust⟩, ⟨213, .ust⟩, ⟨214, .pkt⟩, ⟨215, .pkt⟩, ⟨216, .ust⟩, ⟨217, .ust⟩, ⟨218, .ust⟩, ⟨219, .ust⟩, ⟨220, .ust⟩, ⟨221, .ust⟩, ⟨222, .pkt⟩, ⟨223, .pkt⟩, ⟨224, .pkt⟩, ⟨225, .ust⟩, ⟨226, .ust⟩, ⟨227, .ust⟩, ⟨228, .ust⟩, ⟨229, .ust⟩, ⟨230, .ust⟩, ⟨231, .ust⟩, ⟨232, .ust⟩, ⟨233, .pkt⟩, ⟨234, .pkt⟩, ⟨235, .pkt⟩, ⟨236, .pkt⟩, ⟨237, .ust⟩, ⟨238, .pkt⟩, ⟨239, .pkt⟩, ⟨240, .pkt⟩, ⟨241, .ust⟩]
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

end PlLaw.Acts.DU_2002_1353

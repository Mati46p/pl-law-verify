import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2015/415: Rozporządzenie Ministra Rolnictwa i Rozwoju Wsi z dnia 18 marca 2015 r. w sprawie szczegółowych warunków i trybu przyznawania pomocy finansowej w ramach działania "Działanie rolno-środowiskowo-klimatyczne" objętego Programem Rozwoju Obszarów Wiejskich na lata 2014-2020 (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_2015_415
open PlLaw

def act : Act where
  eli := "DU/2015/415"
  title := "Rozporządzenie Ministra Rolnictwa i Rozwoju Wsi z dnia 18 marca 2015 r. w sprawie szczegółowych warunków i trybu przyznawania pomocy finansowej w ramach działania \"Działanie rolno-środowiskowo-klimatyczne\" objętego Programem Rozwoju Obszarów Wiejskich na lata 2014-2020"
  addrs := #["pkt 1", "pkt 1 lit. a", "pkt 1 lit. b", "pkt 1 lit. c", "pkt 1 lit. d", "pkt 1 lit. e", "pkt 1 lit. f", "pkt 10", "pkt 2", "pkt 2 lit. a", "pkt 2 lit. b", "pkt 2 lit. c", "pkt 2 lit. d", "pkt 2 lit. e", "pkt 2 lit. f", "pkt 2 lit. g", "pkt 2 lit. h", "pkt 3", "pkt 3 lit. a", "pkt 3 lit. b", "pkt 3 lit. c", "pkt 3 lit. d", "pkt 3 lit. e", "pkt 3 lit. f", "pkt 3 lit. g", "pkt 3 lit. h", "pkt 4", "pkt 4 lit. a", "pkt 4 lit. b", "pkt 5", "pkt 5 lit. a", "pkt 5 lit. b", "pkt 6", "pkt 7", "pkt 8", "pkt 9", "ust. 1", "ust. 1 pkt 1", "ust. 1 pkt 2", "ust. 1 pkt 3", "ust. 1 pkt 4", "ust. 1 pkt 5", "ust. 10", "ust. 10 pkt 1", "ust. 10 pkt 2", "ust. 10 pkt 3", "ust. 10 pkt 4", "ust. 11", "ust. 11 pkt 1", "ust. 11 pkt 2", "ust. 11 pkt 3", "ust. 11 pkt 3 lit. a", "ust. 11 pkt 3 lit. b", "ust. 12", "ust. 12 pkt 1", "ust. 12 pkt 1 lit. a", "ust. 12 pkt 1 lit. b", "ust. 12 pkt 2", "ust. 12 pkt 2 lit. a", "ust. 12 pkt 2 lit. b", "ust. 12 pkt 3", "ust. 13", "ust. 14", "ust. 14 pkt 1", "ust. 14 pkt 2", "ust. 14 pkt 3", "ust. 14 pkt 4", "ust. 14 pkt 5", "ust. 14 pkt 6", "ust. 14 pkt 7", "ust. 15", "ust. 15 pkt 1", "ust. 15 pkt 2", "ust. 16", "ust. 16 pkt 1", "ust. 16 pkt 1 lit. a", "ust. 16 pkt 1 lit. b", "ust. 16 pkt 2", "ust. 16 pkt 3", "ust. 17", "ust. 18", "ust. 18 pkt 1", "ust. 18 pkt 2", "ust. 19", "ust. 19 pkt 1", "ust. 19 pkt 2", "ust. 19 pkt 3", "ust. 19 pkt 3 lit. a", "ust. 19 pkt 3 lit. b", "ust. 19 pkt 4", "ust. 19 pkt 5", "ust. 19 pkt 6", "ust. 2", "ust. 2 pkt 1", "ust. 2 pkt 2", "ust. 2 pkt 3", "ust. 20", "ust. 20 pkt 1", "ust. 20 pkt 2", "ust. 20 pkt 3", "ust. 21", "ust. 21 pkt 1", "ust. 21 pkt 1 lit. a", "ust. 21 pkt 1 lit. b", "ust. 21 pkt 2", "ust. 21 pkt 2 lit. a", "ust. 21 pkt 2 lit. b", "ust. 22", "ust. 22 pkt 1", "ust. 22 pkt 2", "ust. 22 pkt 3", "ust. 22 pkt 4", "ust. 23", "ust. 24", "ust. 24 pkt 1", "ust. 24 pkt 2", "ust. 24 pkt 2 lit. a", "ust. 24 pkt 2 lit. b", "ust. 24 pkt 3", "ust. 25", "ust. 25 pkt 1", "ust. 25 pkt 2", "ust. 25 pkt 2 lit. a", "ust. 25 pkt 2 lit. b", "ust. 25 pkt 2 lit. c", "ust. 26", "ust. 26 pkt 1", "ust. 26 pkt 2", "ust. 26 pkt 2 lit. a", "ust. 26 pkt 2 lit. b", "ust. 26 pkt 2 lit. c", "ust. 27", "ust. 27 pkt 1", "ust. 27 pkt 2", "ust. 27 pkt 2 lit. a", "ust. 27 pkt 2 lit. b", "ust. 27 pkt 3", "ust. 28", "ust. 28 pkt 1", "ust. 28 pkt 1 lit. a", "ust. 28 pkt 1 lit. b", "ust. 28 pkt 2", "ust. 29", "ust. 29 pkt 1", "ust. 29 pkt 1 lit. a", "ust. 29 pkt 1 lit. b", "ust. 29 pkt 2", "ust. 29 pkt 2 lit. a", "ust. 29 pkt 2 lit. b", "ust. 3", "ust. 3 pkt 1", "ust. 3 pkt 2", "ust. 3 pkt 2 lit. a", "ust. 3 pkt 2 lit. b", "ust. 3 pkt 3", "ust. 3 pkt 4", "ust. 30", "ust. 31", "ust. 32", "ust. 32 pkt 1", "ust. 32 pkt 2", "ust. 32 pkt 3", "ust. 32 pkt 3 lit. a", "ust. 32 pkt 3 lit. b", "ust. 33", "ust. 33 pkt 1", "ust. 33 pkt 1 lit. a", "ust. 33 pkt 1 lit. b", "ust. 33 pkt 2", "ust. 33 pkt 2 lit. a", "ust. 33 pkt 2 lit. b", "ust. 33 pkt 3", "ust. 34", "ust. 34 pkt 1", "ust. 34 pkt 2", "ust. 34 pkt 3", "ust. 34 pkt 4", "ust. 35", "ust. 35 pkt 1", "ust. 35 pkt 1 lit. a", "ust. 35 pkt 1 lit. b", "ust. 35 pkt 2", "ust. 35 pkt 3", "ust. 35 pkt 4", "ust. 35 pkt 5", "ust. 35 pkt 6", "ust. 35 pkt 7", "ust. 36", "ust. 37", "ust. 38", "ust. 39", "ust. 4", "ust. 4 pkt 1", "ust. 4 pkt 1 lit. a", "ust. 4 pkt 1 lit. b", "ust. 4 pkt 2", "ust. 4 pkt 2 lit. a", "ust. 4 pkt 2 lit. b", "ust. 4 pkt 3", "ust. 4 pkt 4", "ust. 4 pkt 4 lit. a", "ust. 4 pkt 4 lit. b", "ust. 4 pkt 4 lit. c", "ust. 4 pkt 4 lit. d", "ust. 4 pkt 4 lit. e", "ust. 4 pkt 4 lit. f", "ust. 4 pkt 4 lit. g", "ust. 4 pkt 4 lit. h", "ust. 4 pkt 4 lit. i", "ust. 4 pkt 4 lit. j", "ust. 4 pkt 4 lit. k", "ust. 4 pkt 4 lit. l", "ust. 4 pkt 5", "ust. 4 pkt 5 lit. a", "ust. 4 pkt 5 lit. b", "ust. 4 pkt 5 lit. c", "ust. 4 pkt 5 lit. d", "ust. 4 pkt 5 lit. e", "ust. 4 pkt 5 lit. f", "ust. 4 pkt 5 lit. g", "ust. 4 pkt 6", "ust. 4 pkt 6 lit. a", "ust. 4 pkt 6 lit. b", "ust. 4 pkt 7", "ust. 4 pkt 7 lit. a", "ust. 4 pkt 7 lit. b", "ust. 4 pkt 7 lit. c", "ust. 4 pkt 7 lit. d", "ust. 4 pkt 7 lit. e", "ust. 5", "ust. 5 pkt 1", "ust. 5 pkt 2", "ust. 6", "ust. 6 pkt 1", "ust. 6 pkt 2", "ust. 7", "ust. 7 pkt 1", "ust. 7 pkt 2", "ust. 8", "ust. 8 pkt 1", "ust. 8 pkt 2", "ust. 8 pkt 3", "ust. 9", "ust. 9 pkt 1", "ust. 9 pkt 2"]
  units := [⟨0, .pkt⟩, ⟨1, .lit⟩, ⟨2, .lit⟩, ⟨3, .lit⟩, ⟨4, .lit⟩, ⟨5, .lit⟩, ⟨6, .lit⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .lit⟩, ⟨10, .lit⟩, ⟨11, .lit⟩, ⟨12, .lit⟩, ⟨13, .lit⟩, ⟨14, .lit⟩, ⟨15, .lit⟩, ⟨16, .lit⟩, ⟨17, .pkt⟩, ⟨18, .lit⟩, ⟨19, .lit⟩, ⟨20, .lit⟩, ⟨21, .lit⟩, ⟨22, .lit⟩, ⟨23, .lit⟩, ⟨24, .lit⟩, ⟨25, .lit⟩, ⟨26, .pkt⟩, ⟨27, .lit⟩, ⟨28, .lit⟩, ⟨29, .pkt⟩, ⟨30, .lit⟩, ⟨31, .lit⟩, ⟨32, .pkt⟩, ⟨33, .pkt⟩, ⟨34, .pkt⟩, ⟨35, .pkt⟩, ⟨36, .ust⟩, ⟨37, .pkt⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .ust⟩, ⟨43, .pkt⟩, ⟨44, .pkt⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .ust⟩, ⟨48, .pkt⟩, ⟨49, .pkt⟩, ⟨50, .pkt⟩, ⟨51, .lit⟩, ⟨52, .lit⟩, ⟨53, .ust⟩, ⟨54, .pkt⟩, ⟨55, .lit⟩, ⟨56, .lit⟩, ⟨57, .pkt⟩, ⟨58, .lit⟩, ⟨59, .lit⟩, ⟨60, .pkt⟩, ⟨61, .ust⟩, ⟨62, .ust⟩, ⟨63, .pkt⟩, ⟨64, .pkt⟩, ⟨65, .pkt⟩, ⟨66, .pkt⟩, ⟨67, .pkt⟩, ⟨68, .pkt⟩, ⟨69, .pkt⟩, ⟨70, .ust⟩, ⟨71, .pkt⟩, ⟨72, .pkt⟩, ⟨73, .ust⟩, ⟨74, .pkt⟩, ⟨75, .lit⟩, ⟨76, .lit⟩, ⟨77, .pkt⟩, ⟨78, .pkt⟩, ⟨79, .ust⟩, ⟨80, .ust⟩, ⟨81, .pkt⟩, ⟨82, .pkt⟩, ⟨83, .ust⟩, ⟨84, .pkt⟩, ⟨85, .pkt⟩, ⟨86, .pkt⟩, ⟨87, .lit⟩, ⟨88, .lit⟩, ⟨89, .pkt⟩, ⟨90, .pkt⟩, ⟨91, .pkt⟩, ⟨92, .ust⟩, ⟨93, .pkt⟩, ⟨94, .pkt⟩, ⟨95, .pkt⟩, ⟨96, .ust⟩, ⟨97, .pkt⟩, ⟨98, .pkt⟩, ⟨99, .pkt⟩, ⟨100, .ust⟩, ⟨101, .pkt⟩, ⟨102, .lit⟩, ⟨103, .lit⟩, ⟨104, .pkt⟩, ⟨105, .lit⟩, ⟨106, .lit⟩, ⟨107, .ust⟩, ⟨108, .pkt⟩, ⟨109, .pkt⟩, ⟨110, .pkt⟩, ⟨111, .pkt⟩, ⟨112, .ust⟩, ⟨113, .ust⟩, ⟨114, .pkt⟩, ⟨115, .pkt⟩, ⟨116, .lit⟩, ⟨117, .lit⟩, ⟨118, .pkt⟩, ⟨119, .ust⟩, ⟨120, .pkt⟩, ⟨121, .pkt⟩, ⟨122, .lit⟩, ⟨123, .lit⟩, ⟨124, .lit⟩, ⟨125, .ust⟩, ⟨126, .pkt⟩, ⟨127, .pkt⟩, ⟨128, .lit⟩, ⟨129, .lit⟩, ⟨130, .lit⟩, ⟨131, .ust⟩, ⟨132, .pkt⟩, ⟨133, .pkt⟩, ⟨134, .lit⟩, ⟨135, .lit⟩, ⟨136, .pkt⟩, ⟨137, .ust⟩, ⟨138, .pkt⟩, ⟨139, .lit⟩, ⟨140, .lit⟩, ⟨141, .pkt⟩, ⟨142, .ust⟩, ⟨143, .pkt⟩, ⟨144, .lit⟩, ⟨145, .lit⟩, ⟨146, .pkt⟩, ⟨147, .lit⟩, ⟨148, .lit⟩, ⟨149, .ust⟩, ⟨150, .pkt⟩, ⟨151, .pkt⟩, ⟨152, .lit⟩, ⟨153, .lit⟩, ⟨154, .pkt⟩, ⟨155, .pkt⟩, ⟨156, .ust⟩, ⟨157, .ust⟩, ⟨158, .ust⟩, ⟨159, .pkt⟩, ⟨160, .pkt⟩, ⟨161, .pkt⟩, ⟨162, .lit⟩, ⟨163, .lit⟩, ⟨164, .ust⟩, ⟨165, .pkt⟩, ⟨166, .lit⟩, ⟨167, .lit⟩, ⟨168, .pkt⟩, ⟨169, .lit⟩, ⟨170, .lit⟩, ⟨171, .pkt⟩, ⟨172, .ust⟩, ⟨173, .pkt⟩, ⟨174, .pkt⟩, ⟨175, .pkt⟩, ⟨176, .pkt⟩, ⟨177, .ust⟩, ⟨178, .pkt⟩, ⟨179, .lit⟩, ⟨180, .lit⟩, ⟨181, .pkt⟩, ⟨182, .pkt⟩, ⟨183, .pkt⟩, ⟨184, .pkt⟩, ⟨185, .pkt⟩, ⟨186, .pkt⟩, ⟨187, .ust⟩, ⟨188, .ust⟩, ⟨189, .ust⟩, ⟨190, .ust⟩, ⟨191, .ust⟩, ⟨192, .pkt⟩, ⟨193, .lit⟩, ⟨194, .lit⟩, ⟨195, .pkt⟩, ⟨196, .lit⟩, ⟨197, .lit⟩, ⟨198, .pkt⟩, ⟨199, .pkt⟩, ⟨200, .lit⟩, ⟨201, .lit⟩, ⟨202, .lit⟩, ⟨203, .lit⟩, ⟨204, .lit⟩, ⟨205, .lit⟩, ⟨206, .lit⟩, ⟨207, .lit⟩, ⟨208, .lit⟩, ⟨209, .lit⟩, ⟨210, .lit⟩, ⟨211, .lit⟩, ⟨212, .pkt⟩, ⟨213, .lit⟩, ⟨214, .lit⟩, ⟨215, .lit⟩, ⟨216, .lit⟩, ⟨217, .lit⟩, ⟨218, .lit⟩, ⟨219, .lit⟩, ⟨220, .pkt⟩, ⟨221, .lit⟩, ⟨222, .lit⟩, ⟨223, .pkt⟩, ⟨224, .lit⟩, ⟨225, .lit⟩, ⟨226, .lit⟩, ⟨227, .lit⟩, ⟨228, .lit⟩, ⟨229, .ust⟩, ⟨230, .pkt⟩, ⟨231, .pkt⟩, ⟨232, .ust⟩, ⟨233, .pkt⟩, ⟨234, .pkt⟩, ⟨235, .ust⟩, ⟨236, .pkt⟩, ⟨237, .pkt⟩, ⟨238, .ust⟩, ⟨239, .pkt⟩, ⟨240, .pkt⟩, ⟨241, .pkt⟩, ⟨242, .ust⟩, ⟨243, .pkt⟩, ⟨244, .pkt⟩]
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

end PlLaw.Acts.DU_2015_415

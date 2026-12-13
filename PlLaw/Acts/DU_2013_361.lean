import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2013/361: Rozporządzenie Ministra Rolnictwa i Rozwoju Wsi z dnia 13 marca 2013 r. w sprawie szczegółowych warunków i trybu przyznawania pomocy finansowej w ramach działania "Program rolnośrodowiskowy" objętego Programem Rozwoju Obszarów Wiejskich na lata 2007-2013 (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_2013_361
open PlLaw

def act : Act where
  eli := "DU/2013/361"
  title := "Rozporządzenie Ministra Rolnictwa i Rozwoju Wsi z dnia 13 marca 2013 r. w sprawie szczegółowych warunków i trybu przyznawania pomocy finansowej w ramach działania \"Program rolnośrodowiskowy\" objętego Programem Rozwoju Obszarów Wiejskich na lata 2007-2013"
  addrs := #["pkt 1", "pkt 1 lit. a", "pkt 1 lit. b", "pkt 1 lit. c", "pkt 1 lit. d", "pkt 1 lit. e", "pkt 1 lit. f", "pkt 1 lit. g", "pkt 1 lit. h", "pkt 1 lit. i", "pkt 1 lit. j", "pkt 1 lit. k", "pkt 10", "pkt 10 lit. a", "pkt 10 lit. b", "pkt 10 lit. c", "pkt 10 lit. d", "pkt 10 lit. e", "pkt 10 lit. f", "pkt 10 lit. g", "pkt 11", "pkt 12", "pkt 12 lit. a", "pkt 12 lit. b", "pkt 13", "pkt 14", "pkt 14 lit. a", "pkt 14 lit. b", "pkt 2", "pkt 2 lit. a", "pkt 2 lit. b", "pkt 2 lit. c", "pkt 2 lit. d", "pkt 2 lit. e", "pkt 2 lit. f", "pkt 2 lit. g", "pkt 2 lit. h", "pkt 2 lit. i", "pkt 2 lit. j", "pkt 2 lit. k", "pkt 2 lit. l", "pkt 3", "pkt 3 lit. a", "pkt 3 lit. b", "pkt 3 lit. c", "pkt 3 lit. d", "pkt 3 lit. e", "pkt 3 lit. f", "pkt 4", "pkt 4 lit. a", "pkt 4 lit. b", "pkt 4 lit. c", "pkt 4 lit. d", "pkt 5", "pkt 5 lit. a", "pkt 5 lit. b", "pkt 5 lit. c", "pkt 5 lit. d", "pkt 6", "pkt 6 lit. a", "pkt 6 lit. b", "pkt 6 lit. c", "pkt 7", "pkt 7 lit. a", "pkt 7 lit. b", "pkt 8", "pkt 9", "pkt 9 lit. a", "pkt 9 lit. b", "pkt 9 lit. c", "ust. 1", "ust. 1 pkt 1", "ust. 1 pkt 2", "ust. 1 pkt 3", "ust. 1 pkt 4", "ust. 1 pkt 5", "ust. 1 pkt 6", "ust. 1 pkt 7", "ust. 1 pkt 8", "ust. 10", "ust. 10 pkt 1", "ust. 10 pkt 2", "ust. 10 pkt 2 lit. a", "ust. 10 pkt 2 lit. b", "ust. 10 pkt 3", "ust. 10 pkt 4", "ust. 10 pkt 4 lit. a", "ust. 10 pkt 4 lit. b", "ust. 10 pkt 5", "ust. 11", "ust. 11 pkt 1", "ust. 11 pkt 2", "ust. 11 pkt 3", "ust. 12", "ust. 12 pkt 1", "ust. 12 pkt 1 lit. a", "ust. 12 pkt 1 lit. b", "ust. 12 pkt 2", "ust. 12 pkt 3", "ust. 12 pkt 3 lit. a", "ust. 12 pkt 3 lit. b", "ust. 13", "ust. 14", "ust. 14 pkt 1", "ust. 14 pkt 2", "ust. 14 pkt 3", "ust. 15", "ust. 15 pkt 1", "ust. 15 pkt 1 lit. a", "ust. 15 pkt 1 lit. b", "ust. 15 pkt 1 lit. c", "ust. 15 pkt 2", "ust. 15 pkt 2 lit. a", "ust. 15 pkt 2 lit. b", "ust. 15 pkt 2 lit. c", "ust. 16", "ust. 16 pkt 1", "ust. 16 pkt 2", "ust. 16 pkt 3", "ust. 16 pkt 4", "ust. 16 pkt 5", "ust. 16 pkt 6", "ust. 17", "ust. 18", "ust. 18 pkt 1", "ust. 18 pkt 2", "ust. 18 pkt 3", "ust. 19", "ust. 2", "ust. 2 pkt 1", "ust. 2 pkt 2", "ust. 2 pkt 3", "ust. 2 pkt 4", "ust. 20", "ust. 20 pkt 1", "ust. 20 pkt 2", "ust. 20 pkt 3", "ust. 21", "ust. 22", "ust. 23", "ust. 23 pkt 1", "ust. 23 pkt 2", "ust. 23 pkt 3", "ust. 23 pkt 4", "ust. 23 pkt 5", "ust. 23 pkt 5 lit. a", "ust. 23 pkt 5 lit. b", "ust. 23 pkt 5 lit. c", "ust. 23 pkt 6", "ust. 23 pkt 7", "ust. 23 pkt 8", "ust. 24", "ust. 24 pkt 1", "ust. 24 pkt 2", "ust. 24 pkt 2 lit. a", "ust. 24 pkt 2 lit. b", "ust. 24 pkt 2 lit. c", "ust. 24 pkt 3", "ust. 24 pkt 3 lit. a", "ust. 24 pkt 3 lit. b", "ust. 24 pkt 3 lit. c", "ust. 25", "ust. 25 pkt 1", "ust. 25 pkt 2", "ust. 25 pkt 2 lit. a", "ust. 25 pkt 2 lit. b", "ust. 25 pkt 2 lit. c", "ust. 25 pkt 3", "ust. 26", "ust. 27", "ust. 27 pkt 1", "ust. 27 pkt 2", "ust. 27 pkt 2 lit. a", "ust. 27 pkt 2 lit. b", "ust. 27 pkt 3", "ust. 28", "ust. 28 pkt 1", "ust. 28 pkt 2", "ust. 28 pkt 2 lit. a", "ust. 28 pkt 2 lit. b", "ust. 28 pkt 2 lit. c", "ust. 29", "ust. 29 pkt 1", "ust. 29 pkt 2", "ust. 29 pkt 2 lit. a", "ust. 29 pkt 2 lit. b", "ust. 29 pkt 2 lit. c", "ust. 3", "ust. 3 pkt 1", "ust. 3 pkt 2", "ust. 3 pkt 3", "ust. 30", "ust. 30 pkt 1", "ust. 30 pkt 2", "ust. 30 pkt 2 lit. a", "ust. 30 pkt 2 lit. b", "ust. 30 pkt 3", "ust. 31", "ust. 31 pkt 1", "ust. 31 pkt 1 lit. a", "ust. 31 pkt 1 lit. b", "ust. 31 pkt 2", "ust. 32", "ust. 32 pkt 1", "ust. 32 pkt 1 lit. a", "ust. 32 pkt 1 lit. b", "ust. 32 pkt 2", "ust. 33", "ust. 34", "ust. 35", "ust. 35 pkt 1", "ust. 35 pkt 2", "ust. 35 pkt 2 lit. a", "ust. 35 pkt 2 lit. b", "ust. 35 pkt 3", "ust. 35 pkt 4", "ust. 36", "ust. 36 pkt 1", "ust. 36 pkt 2", "ust. 36 pkt 3", "ust. 36 pkt 3 lit. a", "ust. 36 pkt 3 lit. b", "ust. 37", "ust. 38", "ust. 38 pkt 1", "ust. 38 pkt 2", "ust. 38 pkt 3", "ust. 39", "ust. 39 pkt 1", "ust. 39 pkt 2", "ust. 39 pkt 3", "ust. 39 pkt 3 lit. a", "ust. 39 pkt 3 lit. b", "ust. 39 pkt 4", "ust. 4", "ust. 4 pkt 1", "ust. 4 pkt 2", "ust. 4 pkt 3", "ust. 4 pkt 4", "ust. 4 pkt 5", "ust. 4 pkt 6", "ust. 4 pkt 7", "ust. 4 pkt 8", "ust. 4 pkt 9", "ust. 40", "ust. 41", "ust. 41 pkt 1", "ust. 41 pkt 2", "ust. 42", "ust. 43", "ust. 44", "ust. 44 pkt 1", "ust. 44 pkt 1 lit. a", "ust. 44 pkt 1 lit. b", "ust. 44 pkt 2", "ust. 45", "ust. 45 pkt 1", "ust. 45 pkt 2", "ust. 45 pkt 3", "ust. 45 pkt 4", "ust. 45 pkt 5", "ust. 45 pkt 6", "ust. 45 pkt 7", "ust. 45 pkt 8", "ust. 46", "ust. 46 pkt 1", "ust. 46 pkt 2", "ust. 47", "ust. 48", "ust. 49", "ust. 5", "ust. 5 pkt 1", "ust. 5 pkt 2", "ust. 50", "ust. 50 pkt 1", "ust. 50 pkt 2", "ust. 51", "ust. 52", "ust. 53", "ust. 54", "ust. 55", "ust. 56", "ust. 56 pkt 1", "ust. 56 pkt 2", "ust. 57", "ust. 58", "ust. 59", "ust. 6", "ust. 6 pkt 1", "ust. 6 pkt 2", "ust. 6 pkt 3", "ust. 6 pkt 4", "ust. 6 pkt 5", "ust. 6 pkt 5 lit. a", "ust. 6 pkt 5 lit. b", "ust. 6 pkt 6", "ust. 6 pkt 6 lit. a", "ust. 6 pkt 6 lit. b", "ust. 6 pkt 7", "ust. 6 pkt 8", "ust. 6 pkt 9", "ust. 7", "ust. 8", "ust. 8 pkt 1", "ust. 8 pkt 2", "ust. 8 pkt 3", "ust. 9", "ust. 9 pkt 1", "ust. 9 pkt 2", "ust. 9 pkt 3"]
  units := [⟨0, .pkt⟩, ⟨1, .lit⟩, ⟨2, .lit⟩, ⟨3, .lit⟩, ⟨4, .lit⟩, ⟨5, .lit⟩, ⟨6, .lit⟩, ⟨7, .lit⟩, ⟨8, .lit⟩, ⟨9, .lit⟩, ⟨10, .lit⟩, ⟨11, .lit⟩, ⟨12, .pkt⟩, ⟨13, .lit⟩, ⟨14, .lit⟩, ⟨15, .lit⟩, ⟨16, .lit⟩, ⟨17, .lit⟩, ⟨18, .lit⟩, ⟨19, .lit⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .lit⟩, ⟨23, .lit⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .lit⟩, ⟨27, .lit⟩, ⟨28, .pkt⟩, ⟨29, .lit⟩, ⟨30, .lit⟩, ⟨31, .lit⟩, ⟨32, .lit⟩, ⟨33, .lit⟩, ⟨34, .lit⟩, ⟨35, .lit⟩, ⟨36, .lit⟩, ⟨37, .lit⟩, ⟨38, .lit⟩, ⟨39, .lit⟩, ⟨40, .lit⟩, ⟨41, .pkt⟩, ⟨42, .lit⟩, ⟨43, .lit⟩, ⟨44, .lit⟩, ⟨45, .lit⟩, ⟨46, .lit⟩, ⟨47, .lit⟩, ⟨48, .pkt⟩, ⟨49, .lit⟩, ⟨50, .lit⟩, ⟨51, .lit⟩, ⟨52, .lit⟩, ⟨53, .pkt⟩, ⟨54, .lit⟩, ⟨55, .lit⟩, ⟨56, .lit⟩, ⟨57, .lit⟩, ⟨58, .pkt⟩, ⟨59, .lit⟩, ⟨60, .lit⟩, ⟨61, .lit⟩, ⟨62, .pkt⟩, ⟨63, .lit⟩, ⟨64, .lit⟩, ⟨65, .pkt⟩, ⟨66, .pkt⟩, ⟨67, .lit⟩, ⟨68, .lit⟩, ⟨69, .lit⟩, ⟨70, .ust⟩, ⟨71, .pkt⟩, ⟨72, .pkt⟩, ⟨73, .pkt⟩, ⟨74, .pkt⟩, ⟨75, .pkt⟩, ⟨76, .pkt⟩, ⟨77, .pkt⟩, ⟨78, .pkt⟩, ⟨79, .ust⟩, ⟨80, .pkt⟩, ⟨81, .pkt⟩, ⟨82, .lit⟩, ⟨83, .lit⟩, ⟨84, .pkt⟩, ⟨85, .pkt⟩, ⟨86, .lit⟩, ⟨87, .lit⟩, ⟨88, .pkt⟩, ⟨89, .ust⟩, ⟨90, .pkt⟩, ⟨91, .pkt⟩, ⟨92, .pkt⟩, ⟨93, .ust⟩, ⟨94, .pkt⟩, ⟨95, .lit⟩, ⟨96, .lit⟩, ⟨97, .pkt⟩, ⟨98, .pkt⟩, ⟨99, .lit⟩, ⟨100, .lit⟩, ⟨101, .ust⟩, ⟨102, .ust⟩, ⟨103, .pkt⟩, ⟨104, .pkt⟩, ⟨105, .pkt⟩, ⟨106, .ust⟩, ⟨107, .pkt⟩, ⟨108, .lit⟩, ⟨109, .lit⟩, ⟨110, .lit⟩, ⟨111, .pkt⟩, ⟨112, .lit⟩, ⟨113, .lit⟩, ⟨114, .lit⟩, ⟨115, .ust⟩, ⟨116, .pkt⟩, ⟨117, .pkt⟩, ⟨118, .pkt⟩, ⟨119, .pkt⟩, ⟨120, .pkt⟩, ⟨121, .pkt⟩, ⟨122, .ust⟩, ⟨123, .ust⟩, ⟨124, .pkt⟩, ⟨125, .pkt⟩, ⟨126, .pkt⟩, ⟨127, .ust⟩, ⟨128, .ust⟩, ⟨129, .pkt⟩, ⟨130, .pkt⟩, ⟨131, .pkt⟩, ⟨132, .pkt⟩, ⟨133, .ust⟩, ⟨134, .pkt⟩, ⟨135, .pkt⟩, ⟨136, .pkt⟩, ⟨137, .ust⟩, ⟨138, .ust⟩, ⟨139, .ust⟩, ⟨140, .pkt⟩, ⟨141, .pkt⟩, ⟨142, .pkt⟩, ⟨143, .pkt⟩, ⟨144, .pkt⟩, ⟨145, .lit⟩, ⟨146, .lit⟩, ⟨147, .lit⟩, ⟨148, .pkt⟩, ⟨149, .pkt⟩, ⟨150, .pkt⟩, ⟨151, .ust⟩, ⟨152, .pkt⟩, ⟨153, .pkt⟩, ⟨154, .lit⟩, ⟨155, .lit⟩, ⟨156, .lit⟩, ⟨157, .pkt⟩, ⟨158, .lit⟩, ⟨159, .lit⟩, ⟨160, .lit⟩, ⟨161, .ust⟩, ⟨162, .pkt⟩, ⟨163, .pkt⟩, ⟨164, .lit⟩, ⟨165, .lit⟩, ⟨166, .lit⟩, ⟨167, .pkt⟩, ⟨168, .ust⟩, ⟨169, .ust⟩, ⟨170, .pkt⟩, ⟨171, .pkt⟩, ⟨172, .lit⟩, ⟨173, .lit⟩, ⟨174, .pkt⟩, ⟨175, .ust⟩, ⟨176, .pkt⟩, ⟨177, .pkt⟩, ⟨178, .lit⟩, ⟨179, .lit⟩, ⟨180, .lit⟩, ⟨181, .ust⟩, ⟨182, .pkt⟩, ⟨183, .pkt⟩, ⟨184, .lit⟩, ⟨185, .lit⟩, ⟨186, .lit⟩, ⟨187, .ust⟩, ⟨188, .pkt⟩, ⟨189, .pkt⟩, ⟨190, .pkt⟩, ⟨191, .ust⟩, ⟨192, .pkt⟩, ⟨193, .pkt⟩, ⟨194, .lit⟩, ⟨195, .lit⟩, ⟨196, .pkt⟩, ⟨197, .ust⟩, ⟨198, .pkt⟩, ⟨199, .lit⟩, ⟨200, .lit⟩, ⟨201, .pkt⟩, ⟨202, .ust⟩, ⟨203, .pkt⟩, ⟨204, .lit⟩, ⟨205, .lit⟩, ⟨206, .pkt⟩, ⟨207, .ust⟩, ⟨208, .ust⟩, ⟨209, .ust⟩, ⟨210, .pkt⟩, ⟨211, .pkt⟩, ⟨212, .lit⟩, ⟨213, .lit⟩, ⟨214, .pkt⟩, ⟨215, .pkt⟩, ⟨216, .ust⟩, ⟨217, .pkt⟩, ⟨218, .pkt⟩, ⟨219, .pkt⟩, ⟨220, .lit⟩, ⟨221, .lit⟩, ⟨222, .ust⟩, ⟨223, .ust⟩, ⟨224, .pkt⟩, ⟨225, .pkt⟩, ⟨226, .pkt⟩, ⟨227, .ust⟩, ⟨228, .pkt⟩, ⟨229, .pkt⟩, ⟨230, .pkt⟩, ⟨231, .lit⟩, ⟨232, .lit⟩, ⟨233, .pkt⟩, ⟨234, .ust⟩, ⟨235, .pkt⟩, ⟨236, .pkt⟩, ⟨237, .pkt⟩, ⟨238, .pkt⟩, ⟨239, .pkt⟩, ⟨240, .pkt⟩, ⟨241, .pkt⟩, ⟨242, .pkt⟩, ⟨243, .pkt⟩, ⟨244, .ust⟩, ⟨245, .ust⟩, ⟨246, .pkt⟩, ⟨247, .pkt⟩, ⟨248, .ust⟩, ⟨249, .ust⟩, ⟨250, .ust⟩, ⟨251, .pkt⟩, ⟨252, .lit⟩, ⟨253, .lit⟩, ⟨254, .pkt⟩, ⟨255, .ust⟩, ⟨256, .pkt⟩, ⟨257, .pkt⟩, ⟨258, .pkt⟩, ⟨259, .pkt⟩, ⟨260, .pkt⟩, ⟨261, .pkt⟩, ⟨262, .pkt⟩, ⟨263, .pkt⟩, ⟨264, .ust⟩, ⟨265, .pkt⟩, ⟨266, .pkt⟩, ⟨267, .ust⟩, ⟨268, .ust⟩, ⟨269, .ust⟩, ⟨270, .ust⟩, ⟨271, .pkt⟩, ⟨272, .pkt⟩, ⟨273, .ust⟩, ⟨274, .pkt⟩, ⟨275, .pkt⟩, ⟨276, .ust⟩, ⟨277, .ust⟩, ⟨278, .ust⟩, ⟨279, .ust⟩, ⟨280, .ust⟩, ⟨281, .ust⟩, ⟨282, .pkt⟩, ⟨283, .pkt⟩, ⟨284, .ust⟩, ⟨285, .ust⟩, ⟨286, .ust⟩, ⟨287, .ust⟩, ⟨288, .pkt⟩, ⟨289, .pkt⟩, ⟨290, .pkt⟩, ⟨291, .pkt⟩, ⟨292, .pkt⟩, ⟨293, .lit⟩, ⟨294, .lit⟩, ⟨295, .pkt⟩, ⟨296, .lit⟩, ⟨297, .lit⟩, ⟨298, .pkt⟩, ⟨299, .pkt⟩, ⟨300, .pkt⟩, ⟨301, .ust⟩, ⟨302, .ust⟩, ⟨303, .pkt⟩, ⟨304, .pkt⟩, ⟨305, .pkt⟩, ⟨306, .ust⟩, ⟨307, .pkt⟩, ⟨308, .pkt⟩, ⟨309, .pkt⟩]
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

end PlLaw.Acts.DU_2013_361

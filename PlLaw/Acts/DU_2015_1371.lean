import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2015/1371: Rozporządzenie Ministra Rolnictwa i Rozwoju Wsi z dnia 21 sierpnia 2015 r. w sprawie szczegółowych warunków i trybu przyznawania oraz wypłaty pomocy finansowej na operacje typu "Modernizacja gospodarstw rolnych" w ramach poddziałania "Wsparcie inwestycji w gospodarstwach rolnych" objętego Programem Rozwoju Obszarów Wiejskich na lata 2014-2020 (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_2015_1371
open PlLaw

def act : Act where
  eli := "DU/2015/1371"
  title := "Rozporządzenie Ministra Rolnictwa i Rozwoju Wsi z dnia 21 sierpnia 2015 r. w sprawie szczegółowych warunków i trybu przyznawania oraz wypłaty pomocy finansowej na operacje typu \"Modernizacja gospodarstw rolnych\" w ramach poddziałania \"Wsparcie inwestycji w gospodarstwach rolnych\" objętego Programem Rozwoju Obszarów Wiejskich na lata 2014-2020"
  addrs := #["ust. 1", "ust. 1 pkt 1", "ust. 1 pkt 2", "ust. 1 pkt 3", "ust. 1 pkt 4", "ust. 1 pkt 5", "ust. 10", "ust. 10 pkt 1", "ust. 10 pkt 2", "ust. 11", "ust. 12", "ust. 13", "ust. 13 pkt 1", "ust. 13 pkt 1 lit. a", "ust. 13 pkt 1 lit. b", "ust. 13 pkt 10", "ust. 13 pkt 11", "ust. 13 pkt 12", "ust. 13 pkt 13", "ust. 13 pkt 13 lit. a", "ust. 13 pkt 13 lit. b", "ust. 13 pkt 13 lit. c", "ust. 13 pkt 13 lit. d", "ust. 13 pkt 14", "ust. 13 pkt 15", "ust. 13 pkt 16", "ust. 13 pkt 17", "ust. 13 pkt 18", "ust. 13 pkt 19", "ust. 13 pkt 2", "ust. 13 pkt 2 lit. a", "ust. 13 pkt 2 lit. b", "ust. 13 pkt 2 lit. c", "ust. 13 pkt 2 lit. d", "ust. 13 pkt 2 lit. e", "ust. 13 pkt 20", "ust. 13 pkt 21", "ust. 13 pkt 22", "ust. 13 pkt 23", "ust. 13 pkt 24", "ust. 13 pkt 25", "ust. 13 pkt 26", "ust. 13 pkt 27", "ust. 13 pkt 28", "ust. 13 pkt 3", "ust. 13 pkt 4", "ust. 13 pkt 5", "ust. 13 pkt 6", "ust. 13 pkt 7", "ust. 13 pkt 8", "ust. 13 pkt 9", "ust. 14", "ust. 15", "ust. 16", "ust. 16 pkt 1", "ust. 16 pkt 1 lit. a", "ust. 16 pkt 1 lit. b", "ust. 16 pkt 1 lit. c", "ust. 16 pkt 1 lit. d", "ust. 16 pkt 1 lit. e", "ust. 16 pkt 2", "ust. 16 pkt 2 lit. a", "ust. 16 pkt 2 lit. b", "ust. 16 pkt 2 lit. c", "ust. 16 pkt 3", "ust. 16 pkt 4", "ust. 16 pkt 5", "ust. 16 pkt 6", "ust. 16 pkt 7", "ust. 16 pkt 7 lit. a", "ust. 16 pkt 7 lit. b", "ust. 16 pkt 7 lit. c", "ust. 16 pkt 7 lit. d", "ust. 16 pkt 7 lit. e", "ust. 16 pkt 7 lit. f", "ust. 16 pkt 7 lit. g", "ust. 16 pkt 7 lit. h", "ust. 16 pkt 7 lit. i", "ust. 16 pkt 7 lit. j", "ust. 16 pkt 7 lit. k", "ust. 16 pkt 7 lit. l", "ust. 16 pkt 7 lit. m", "ust. 17", "ust. 17 pkt 1", "ust. 17 pkt 2", "ust. 18", "ust. 18 pkt 1", "ust. 18 pkt 2", "ust. 19", "ust. 19 pkt 1", "ust. 19 pkt 2", "ust. 2", "ust. 2 pkt 1", "ust. 2 pkt 1 lit. a", "ust. 2 pkt 1 lit. b", "ust. 2 pkt 2", "ust. 2 pkt 3", "ust. 2 pkt 4", "ust. 20", "ust. 20 pkt 1", "ust. 20 pkt 2", "ust. 20 pkt 3", "ust. 21", "ust. 22", "ust. 23", "ust. 24", "ust. 24 pkt 1", "ust. 24 pkt 10", "ust. 24 pkt 11", "ust. 24 pkt 11 lit. a", "ust. 24 pkt 11 lit. b", "ust. 24 pkt 11 lit. c", "ust. 24 pkt 12", "ust. 24 pkt 2", "ust. 24 pkt 3", "ust. 24 pkt 4", "ust. 24 pkt 5", "ust. 24 pkt 6", "ust. 24 pkt 7", "ust. 24 pkt 8", "ust. 24 pkt 9", "ust. 25", "ust. 25 pkt 1", "ust. 25 pkt 2", "ust. 26", "ust. 26 pkt 1", "ust. 26 pkt 1 lit. a", "ust. 26 pkt 1 lit. b", "ust. 26 pkt 1 lit. c", "ust. 26 pkt 2", "ust. 26 pkt 3", "ust. 27", "ust. 28", "ust. 29", "ust. 3", "ust. 3 pkt 1", "ust. 3 pkt 2", "ust. 30", "ust. 30 pkt 1", "ust. 30 pkt 2", "ust. 31", "ust. 32", "ust. 33", "ust. 34", "ust. 35", "ust. 35 pkt 1", "ust. 35 pkt 2", "ust. 35 pkt 3", "ust. 36", "ust. 36 pkt 1", "ust. 36 pkt 2", "ust. 37", "ust. 4", "ust. 4 pkt 1", "ust. 4 pkt 1 lit. a", "ust. 4 pkt 1 lit. b", "ust. 4 pkt 1 lit. c", "ust. 4 pkt 1 lit. d", "ust. 4 pkt 2", "ust. 4 pkt 2 lit. a", "ust. 4 pkt 2 lit. b", "ust. 4 pkt 3", "ust. 4 pkt 4", "ust. 4 pkt 5", "ust. 4 pkt 6", "ust. 4 pkt 7", "ust. 4 pkt 8", "ust. 5", "ust. 6", "ust. 6 pkt 1", "ust. 6 pkt 2", "ust. 6 pkt 3", "ust. 6 pkt 4", "ust. 6 pkt 4 lit. a", "ust. 6 pkt 4 lit. b", "ust. 6 pkt 5", "ust. 7", "ust. 7 pkt 1", "ust. 7 pkt 10", "ust. 7 pkt 2", "ust. 7 pkt 3", "ust. 7 pkt 4", "ust. 7 pkt 5", "ust. 7 pkt 6", "ust. 7 pkt 7", "ust. 7 pkt 8", "ust. 7 pkt 9", "ust. 8", "ust. 8 pkt 1", "ust. 8 pkt 2", "ust. 8 pkt 3", "ust. 9", "ust. 9 pkt 1", "ust. 9 pkt 1 lit. a", "ust. 9 pkt 1 lit. b", "ust. 9 pkt 1 lit. c", "ust. 9 pkt 1 lit. d", "ust. 9 pkt 1 lit. e", "ust. 9 pkt 1 lit. f", "ust. 9 pkt 1 lit. g", "ust. 9 pkt 2", "ust. 9 pkt 3", "ust. 9 pkt 4", "ust. 9 pkt 5", "ust. 9 pkt 6", "ust. 9 pkt 7", "ust. 9 pkt 8", "ust. 9 pkt 9"]
  units := [⟨0, .ust⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .ust⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .ust⟩, ⟨10, .ust⟩, ⟨11, .ust⟩, ⟨12, .pkt⟩, ⟨13, .lit⟩, ⟨14, .lit⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .pkt⟩, ⟨19, .lit⟩, ⟨20, .lit⟩, ⟨21, .lit⟩, ⟨22, .lit⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .pkt⟩, ⟨30, .lit⟩, ⟨31, .lit⟩, ⟨32, .lit⟩, ⟨33, .lit⟩, ⟨34, .lit⟩, ⟨35, .pkt⟩, ⟨36, .pkt⟩, ⟨37, .pkt⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .pkt⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .pkt⟩, ⟨48, .pkt⟩, ⟨49, .pkt⟩, ⟨50, .pkt⟩, ⟨51, .ust⟩, ⟨52, .ust⟩, ⟨53, .ust⟩, ⟨54, .pkt⟩, ⟨55, .lit⟩, ⟨56, .lit⟩, ⟨57, .lit⟩, ⟨58, .lit⟩, ⟨59, .lit⟩, ⟨60, .pkt⟩, ⟨61, .lit⟩, ⟨62, .lit⟩, ⟨63, .lit⟩, ⟨64, .pkt⟩, ⟨65, .pkt⟩, ⟨66, .pkt⟩, ⟨67, .pkt⟩, ⟨68, .pkt⟩, ⟨69, .lit⟩, ⟨70, .lit⟩, ⟨71, .lit⟩, ⟨72, .lit⟩, ⟨73, .lit⟩, ⟨74, .lit⟩, ⟨75, .lit⟩, ⟨76, .lit⟩, ⟨77, .lit⟩, ⟨78, .lit⟩, ⟨79, .lit⟩, ⟨80, .lit⟩, ⟨81, .lit⟩, ⟨82, .ust⟩, ⟨83, .pkt⟩, ⟨84, .pkt⟩, ⟨85, .ust⟩, ⟨86, .pkt⟩, ⟨87, .pkt⟩, ⟨88, .ust⟩, ⟨89, .pkt⟩, ⟨90, .pkt⟩, ⟨91, .ust⟩, ⟨92, .pkt⟩, ⟨93, .lit⟩, ⟨94, .lit⟩, ⟨95, .pkt⟩, ⟨96, .pkt⟩, ⟨97, .pkt⟩, ⟨98, .ust⟩, ⟨99, .pkt⟩, ⟨100, .pkt⟩, ⟨101, .pkt⟩, ⟨102, .ust⟩, ⟨103, .ust⟩, ⟨104, .ust⟩, ⟨105, .ust⟩, ⟨106, .pkt⟩, ⟨107, .pkt⟩, ⟨108, .pkt⟩, ⟨109, .lit⟩, ⟨110, .lit⟩, ⟨111, .lit⟩, ⟨112, .pkt⟩, ⟨113, .pkt⟩, ⟨114, .pkt⟩, ⟨115, .pkt⟩, ⟨116, .pkt⟩, ⟨117, .pkt⟩, ⟨118, .pkt⟩, ⟨119, .pkt⟩, ⟨120, .pkt⟩, ⟨121, .ust⟩, ⟨122, .pkt⟩, ⟨123, .pkt⟩, ⟨124, .ust⟩, ⟨125, .pkt⟩, ⟨126, .lit⟩, ⟨127, .lit⟩, ⟨128, .lit⟩, ⟨129, .pkt⟩, ⟨130, .pkt⟩, ⟨131, .ust⟩, ⟨132, .ust⟩, ⟨133, .ust⟩, ⟨134, .ust⟩, ⟨135, .pkt⟩, ⟨136, .pkt⟩, ⟨137, .ust⟩, ⟨138, .pkt⟩, ⟨139, .pkt⟩, ⟨140, .ust⟩, ⟨141, .ust⟩, ⟨142, .ust⟩, ⟨143, .ust⟩, ⟨144, .ust⟩, ⟨145, .pkt⟩, ⟨146, .pkt⟩, ⟨147, .pkt⟩, ⟨148, .ust⟩, ⟨149, .pkt⟩, ⟨150, .pkt⟩, ⟨151, .ust⟩, ⟨152, .ust⟩, ⟨153, .pkt⟩, ⟨154, .lit⟩, ⟨155, .lit⟩, ⟨156, .lit⟩, ⟨157, .lit⟩, ⟨158, .pkt⟩, ⟨159, .lit⟩, ⟨160, .lit⟩, ⟨161, .pkt⟩, ⟨162, .pkt⟩, ⟨163, .pkt⟩, ⟨164, .pkt⟩, ⟨165, .pkt⟩, ⟨166, .pkt⟩, ⟨167, .ust⟩, ⟨168, .ust⟩, ⟨169, .pkt⟩, ⟨170, .pkt⟩, ⟨171, .pkt⟩, ⟨172, .pkt⟩, ⟨173, .lit⟩, ⟨174, .lit⟩, ⟨175, .pkt⟩, ⟨176, .ust⟩, ⟨177, .pkt⟩, ⟨178, .pkt⟩, ⟨179, .pkt⟩, ⟨180, .pkt⟩, ⟨181, .pkt⟩, ⟨182, .pkt⟩, ⟨183, .pkt⟩, ⟨184, .pkt⟩, ⟨185, .pkt⟩, ⟨186, .pkt⟩, ⟨187, .ust⟩, ⟨188, .pkt⟩, ⟨189, .pkt⟩, ⟨190, .pkt⟩, ⟨191, .ust⟩, ⟨192, .pkt⟩, ⟨193, .lit⟩, ⟨194, .lit⟩, ⟨195, .lit⟩, ⟨196, .lit⟩, ⟨197, .lit⟩, ⟨198, .lit⟩, ⟨199, .lit⟩, ⟨200, .pkt⟩, ⟨201, .pkt⟩, ⟨202, .pkt⟩, ⟨203, .pkt⟩, ⟨204, .pkt⟩, ⟨205, .pkt⟩, ⟨206, .pkt⟩, ⟨207, .pkt⟩]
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

end PlLaw.Acts.DU_2015_1371

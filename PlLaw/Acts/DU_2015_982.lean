import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2015/982: Rozporządzenie Ministra Rolnictwa i Rozwoju Wsi z dnia 13 lipca 2015 r. w sprawie szczegółowych warunków i trybu przyznawania, wypłaty oraz zwrotu pomocy finansowej na operacje typu "Premie dla młodych rolników" w ramach poddziałania "Pomoc w rozpoczęciu działalności gospodarczej na rzecz młodych rolników" objętego Programem Rozwoju Obszarów Wiejskich na lata 2014-2020 (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_2015_982
open PlLaw

def act : Act where
  eli := "DU/2015/982"
  title := "Rozporządzenie Ministra Rolnictwa i Rozwoju Wsi z dnia 13 lipca 2015 r. w sprawie szczegółowych warunków i trybu przyznawania, wypłaty oraz zwrotu pomocy finansowej na operacje typu \"Premie dla młodych rolników\" w ramach poddziałania \"Pomoc w rozpoczęciu działalności gospodarczej na rzecz młodych rolników\" objętego Programem Rozwoju Obszarów Wiejskich na lata 2014-2020"
  addrs := #["ust. 1", "ust. 1 pkt 1", "ust. 1 pkt 2", "ust. 1 pkt 3", "ust. 10", "ust. 11", "ust. 11 pkt 1", "ust. 11 pkt 2", "ust. 11 pkt 2 lit. a", "ust. 11 pkt 2 lit. b", "ust. 12", "ust. 13", "ust. 14", "ust. 14 pkt 1", "ust. 14 pkt 1 lit. a", "ust. 14 pkt 1 lit. b", "ust. 14 pkt 1 lit. c", "ust. 14 pkt 1 lit. d", "ust. 14 pkt 1 lit. e", "ust. 14 pkt 2", "ust. 14 pkt 3", "ust. 14 pkt 4", "ust. 14 pkt 4 lit. a", "ust. 14 pkt 4 lit. b", "ust. 14 pkt 5", "ust. 14 pkt 5 lit. a", "ust. 14 pkt 5 lit. b", "ust. 14 pkt 5 lit. c", "ust. 14 pkt 6", "ust. 14 pkt 6 lit. a", "ust. 14 pkt 6 lit. b", "ust. 14 pkt 6 lit. c", "ust. 14 pkt 7", "ust. 15", "ust. 15 pkt 1", "ust. 15 pkt 1 lit. a", "ust. 15 pkt 1 lit. b", "ust. 15 pkt 2", "ust. 15 pkt 3", "ust. 15 pkt 4", "ust. 15 pkt 5", "ust. 15 pkt 6", "ust. 15 pkt 7", "ust. 15 pkt 7 lit. a", "ust. 15 pkt 7 lit. b", "ust. 15 pkt 8", "ust. 15 pkt 9", "ust. 16", "ust. 16 pkt 1", "ust. 16 pkt 1 lit. a", "ust. 16 pkt 1 lit. b", "ust. 16 pkt 2", "ust. 16 pkt 2 lit. a", "ust. 16 pkt 2 lit. b", "ust. 16 pkt 2 lit. c", "ust. 16 pkt 2 lit. d", "ust. 16 pkt 2 lit. e", "ust. 16 pkt 3", "ust. 16 pkt 3 lit. a", "ust. 16 pkt 3 lit. b", "ust. 16 pkt 4", "ust. 16 pkt 4 lit. a", "ust. 16 pkt 4 lit. b", "ust. 16 pkt 4 lit. c", "ust. 16 pkt 4 lit. d", "ust. 16 pkt 5", "ust. 16 pkt 5 lit. a", "ust. 16 pkt 5 lit. b", "ust. 16 pkt 6", "ust. 16 pkt 6 lit. a", "ust. 16 pkt 6 lit. b", "ust. 16 pkt 7", "ust. 17", "ust. 18", "ust. 18 pkt 1", "ust. 18 pkt 2", "ust. 18 pkt 3", "ust. 19", "ust. 19 pkt 1", "ust. 19 pkt 1 lit. a", "ust. 19 pkt 1 lit. b", "ust. 19 pkt 1 lit. c", "ust. 19 pkt 1 lit. d", "ust. 19 pkt 1 lit. e", "ust. 19 pkt 2", "ust. 19 pkt 3", "ust. 19 pkt 4", "ust. 19 pkt 5", "ust. 2", "ust. 2 pkt 1", "ust. 2 pkt 2", "ust. 2 pkt 3", "ust. 2 pkt 4", "ust. 2 pkt 5", "ust. 2 pkt 6", "ust. 2 pkt 6 lit. a", "ust. 2 pkt 6 lit. b", "ust. 2 pkt 7", "ust. 20", "ust. 20 pkt 1", "ust. 20 pkt 2", "ust. 20 pkt 3", "ust. 21", "ust. 22", "ust. 22 pkt 1", "ust. 22 pkt 10", "ust. 22 pkt 11", "ust. 22 pkt 2", "ust. 22 pkt 3", "ust. 22 pkt 4", "ust. 22 pkt 4 lit. a", "ust. 22 pkt 4 lit. b", "ust. 22 pkt 4 lit. c", "ust. 22 pkt 4 lit. d", "ust. 22 pkt 5", "ust. 22 pkt 6", "ust. 22 pkt 7", "ust. 22 pkt 8", "ust. 22 pkt 9", "ust. 23", "ust. 23 pkt 1", "ust. 23 pkt 2", "ust. 23 pkt 3", "ust. 24", "ust. 24 pkt 1", "ust. 24 pkt 2", "ust. 24 pkt 2 lit. a", "ust. 24 pkt 2 lit. b", "ust. 24 pkt 2 lit. c", "ust. 24 pkt 2 lit. d", "ust. 24 pkt 2 lit. e", "ust. 24 pkt 3", "ust. 24 pkt 3 lit. a", "ust. 24 pkt 3 lit. b", "ust. 24 pkt 3 lit. c", "ust. 24 pkt 3 lit. d", "ust. 24 pkt 3 lit. e", "ust. 24 pkt 3 lit. f", "ust. 24 pkt 3 lit. g", "ust. 24 pkt 3 lit. h", "ust. 24 pkt 3 lit. i", "ust. 24 pkt 3 lit. j", "ust. 24 pkt 3 lit. k", "ust. 24 pkt 4", "ust. 25", "ust. 25 pkt 1", "ust. 25 pkt 2", "ust. 25 pkt 3", "ust. 25 pkt 3 lit. a", "ust. 25 pkt 3 lit. b", "ust. 25 pkt 3 lit. c", "ust. 25 pkt 3 lit. d", "ust. 26", "ust. 26 pkt 1", "ust. 26 pkt 2", "ust. 26 pkt 3", "ust. 26 pkt 4", "ust. 26 pkt 5", "ust. 26 pkt 5 lit. a", "ust. 26 pkt 5 lit. b", "ust. 26 pkt 5 lit. c", "ust. 26 pkt 5 lit. d", "ust. 26 pkt 5 lit. e", "ust. 26 pkt 5 lit. f", "ust. 27", "ust. 27 pkt 1", "ust. 27 pkt 2", "ust. 28", "ust. 28 pkt 1", "ust. 28 pkt 2", "ust. 29", "ust. 29 pkt 1", "ust. 29 pkt 2", "ust. 3", "ust. 3 pkt 1", "ust. 3 pkt 1 lit. a", "ust. 3 pkt 1 lit. b", "ust. 3 pkt 1 lit. c", "ust. 3 pkt 1 lit. d", "ust. 3 pkt 1 lit. e", "ust. 3 pkt 1 lit. f", "ust. 3 pkt 1 lit. g", "ust. 3 pkt 2", "ust. 3 pkt 2 lit. a", "ust. 3 pkt 2 lit. b", "ust. 3 pkt 3", "ust. 3 pkt 3 lit. a", "ust. 3 pkt 3 lit. b", "ust. 3 pkt 3 lit. c", "ust. 30", "ust. 4", "ust. 4 pkt 1", "ust. 4 pkt 2", "ust. 5", "ust. 5 pkt 1", "ust. 5 pkt 2", "ust. 5 pkt 3", "ust. 5 pkt 4", "ust. 5 pkt 5", "ust. 5 pkt 6", "ust. 6", "ust. 6 pkt 1", "ust. 6 pkt 1 lit. a", "ust. 6 pkt 1 lit. b", "ust. 6 pkt 1 lit. c", "ust. 6 pkt 1 lit. d", "ust. 6 pkt 2", "ust. 6 pkt 2 lit. a", "ust. 6 pkt 2 lit. b", "ust. 6 pkt 2 lit. c", "ust. 6 pkt 2 lit. d", "ust. 6 pkt 2 lit. e", "ust. 6 pkt 2 lit. f", "ust. 6 pkt 3", "ust. 6 pkt 4", "ust. 6 pkt 5", "ust. 6 pkt 5 lit. a", "ust. 6 pkt 5 lit. b", "ust. 6 pkt 6", "ust. 6 pkt 7", "ust. 7", "ust. 7 pkt 1", "ust. 7 pkt 2", "ust. 7 pkt 3", "ust. 7 pkt 4", "ust. 7 pkt 4 lit. a", "ust. 7 pkt 4 lit. b", "ust. 8", "ust. 8 pkt 1", "ust. 8 pkt 2", "ust. 9", "ust. 9 pkt 1", "ust. 9 pkt 2"]
  units := [⟨0, .ust⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .ust⟩, ⟨5, .ust⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .lit⟩, ⟨9, .lit⟩, ⟨10, .ust⟩, ⟨11, .ust⟩, ⟨12, .ust⟩, ⟨13, .pkt⟩, ⟨14, .lit⟩, ⟨15, .lit⟩, ⟨16, .lit⟩, ⟨17, .lit⟩, ⟨18, .lit⟩, ⟨19, .pkt⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .lit⟩, ⟨23, .lit⟩, ⟨24, .pkt⟩, ⟨25, .lit⟩, ⟨26, .lit⟩, ⟨27, .lit⟩, ⟨28, .pkt⟩, ⟨29, .lit⟩, ⟨30, .lit⟩, ⟨31, .lit⟩, ⟨32, .pkt⟩, ⟨33, .ust⟩, ⟨34, .pkt⟩, ⟨35, .lit⟩, ⟨36, .lit⟩, ⟨37, .pkt⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .pkt⟩, ⟨43, .lit⟩, ⟨44, .lit⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .ust⟩, ⟨48, .pkt⟩, ⟨49, .lit⟩, ⟨50, .lit⟩, ⟨51, .pkt⟩, ⟨52, .lit⟩, ⟨53, .lit⟩, ⟨54, .lit⟩, ⟨55, .lit⟩, ⟨56, .lit⟩, ⟨57, .pkt⟩, ⟨58, .lit⟩, ⟨59, .lit⟩, ⟨60, .pkt⟩, ⟨61, .lit⟩, ⟨62, .lit⟩, ⟨63, .lit⟩, ⟨64, .lit⟩, ⟨65, .pkt⟩, ⟨66, .lit⟩, ⟨67, .lit⟩, ⟨68, .pkt⟩, ⟨69, .lit⟩, ⟨70, .lit⟩, ⟨71, .pkt⟩, ⟨72, .ust⟩, ⟨73, .ust⟩, ⟨74, .pkt⟩, ⟨75, .pkt⟩, ⟨76, .pkt⟩, ⟨77, .ust⟩, ⟨78, .pkt⟩, ⟨79, .lit⟩, ⟨80, .lit⟩, ⟨81, .lit⟩, ⟨82, .lit⟩, ⟨83, .lit⟩, ⟨84, .pkt⟩, ⟨85, .pkt⟩, ⟨86, .pkt⟩, ⟨87, .pkt⟩, ⟨88, .ust⟩, ⟨89, .pkt⟩, ⟨90, .pkt⟩, ⟨91, .pkt⟩, ⟨92, .pkt⟩, ⟨93, .pkt⟩, ⟨94, .pkt⟩, ⟨95, .lit⟩, ⟨96, .lit⟩, ⟨97, .pkt⟩, ⟨98, .ust⟩, ⟨99, .pkt⟩, ⟨100, .pkt⟩, ⟨101, .pkt⟩, ⟨102, .ust⟩, ⟨103, .ust⟩, ⟨104, .pkt⟩, ⟨105, .pkt⟩, ⟨106, .pkt⟩, ⟨107, .pkt⟩, ⟨108, .pkt⟩, ⟨109, .pkt⟩, ⟨110, .lit⟩, ⟨111, .lit⟩, ⟨112, .lit⟩, ⟨113, .lit⟩, ⟨114, .pkt⟩, ⟨115, .pkt⟩, ⟨116, .pkt⟩, ⟨117, .pkt⟩, ⟨118, .pkt⟩, ⟨119, .ust⟩, ⟨120, .pkt⟩, ⟨121, .pkt⟩, ⟨122, .pkt⟩, ⟨123, .ust⟩, ⟨124, .pkt⟩, ⟨125, .pkt⟩, ⟨126, .lit⟩, ⟨127, .lit⟩, ⟨128, .lit⟩, ⟨129, .lit⟩, ⟨130, .lit⟩, ⟨131, .pkt⟩, ⟨132, .lit⟩, ⟨133, .lit⟩, ⟨134, .lit⟩, ⟨135, .lit⟩, ⟨136, .lit⟩, ⟨137, .lit⟩, ⟨138, .lit⟩, ⟨139, .lit⟩, ⟨140, .lit⟩, ⟨141, .lit⟩, ⟨142, .lit⟩, ⟨143, .pkt⟩, ⟨144, .ust⟩, ⟨145, .pkt⟩, ⟨146, .pkt⟩, ⟨147, .pkt⟩, ⟨148, .lit⟩, ⟨149, .lit⟩, ⟨150, .lit⟩, ⟨151, .lit⟩, ⟨152, .ust⟩, ⟨153, .pkt⟩, ⟨154, .pkt⟩, ⟨155, .pkt⟩, ⟨156, .pkt⟩, ⟨157, .pkt⟩, ⟨158, .lit⟩, ⟨159, .lit⟩, ⟨160, .lit⟩, ⟨161, .lit⟩, ⟨162, .lit⟩, ⟨163, .lit⟩, ⟨164, .ust⟩, ⟨165, .pkt⟩, ⟨166, .pkt⟩, ⟨167, .ust⟩, ⟨168, .pkt⟩, ⟨169, .pkt⟩, ⟨170, .ust⟩, ⟨171, .pkt⟩, ⟨172, .pkt⟩, ⟨173, .ust⟩, ⟨174, .pkt⟩, ⟨175, .lit⟩, ⟨176, .lit⟩, ⟨177, .lit⟩, ⟨178, .lit⟩, ⟨179, .lit⟩, ⟨180, .lit⟩, ⟨181, .lit⟩, ⟨182, .pkt⟩, ⟨183, .lit⟩, ⟨184, .lit⟩, ⟨185, .pkt⟩, ⟨186, .lit⟩, ⟨187, .lit⟩, ⟨188, .lit⟩, ⟨189, .ust⟩, ⟨190, .ust⟩, ⟨191, .pkt⟩, ⟨192, .pkt⟩, ⟨193, .ust⟩, ⟨194, .pkt⟩, ⟨195, .pkt⟩, ⟨196, .pkt⟩, ⟨197, .pkt⟩, ⟨198, .pkt⟩, ⟨199, .pkt⟩, ⟨200, .ust⟩, ⟨201, .pkt⟩, ⟨202, .lit⟩, ⟨203, .lit⟩, ⟨204, .lit⟩, ⟨205, .lit⟩, ⟨206, .pkt⟩, ⟨207, .lit⟩, ⟨208, .lit⟩, ⟨209, .lit⟩, ⟨210, .lit⟩, ⟨211, .lit⟩, ⟨212, .lit⟩, ⟨213, .pkt⟩, ⟨214, .pkt⟩, ⟨215, .pkt⟩, ⟨216, .lit⟩, ⟨217, .lit⟩, ⟨218, .pkt⟩, ⟨219, .pkt⟩, ⟨220, .ust⟩, ⟨221, .pkt⟩, ⟨222, .pkt⟩, ⟨223, .pkt⟩, ⟨224, .pkt⟩, ⟨225, .lit⟩, ⟨226, .lit⟩, ⟨227, .ust⟩, ⟨228, .pkt⟩, ⟨229, .pkt⟩, ⟨230, .ust⟩, ⟨231, .pkt⟩, ⟨232, .pkt⟩]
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

end PlLaw.Acts.DU_2015_982

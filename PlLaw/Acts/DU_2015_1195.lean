import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2015/1195: Rozporządzenie Ministra Rolnictwa i Rozwoju Wsi z dnia 6 sierpnia 2015 r. w sprawie szczegółowych warunków i trybu przyznawania, wypłaty oraz zwrotu pomocy finansowej w ramach poddziałania "Wsparcie na przystępowanie do systemów jakości" objętego Programem Rozwoju Obszarów Wiejskich na lata 2014-2020 (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_2015_1195
open PlLaw

def act : Act where
  eli := "DU/2015/1195"
  title := "Rozporządzenie Ministra Rolnictwa i Rozwoju Wsi z dnia 6 sierpnia 2015 r. w sprawie szczegółowych warunków i trybu przyznawania, wypłaty oraz zwrotu pomocy finansowej w ramach poddziałania \"Wsparcie na przystępowanie do systemów jakości\" objętego Programem Rozwoju Obszarów Wiejskich na lata 2014-2020"
  addrs := #["ust. 1", "ust. 1 pkt 1", "ust. 1 pkt 2", "ust. 1 pkt 3", "ust. 10", "ust. 10 pkt 1", "ust. 10 pkt 1 lit. a", "ust. 10 pkt 1 lit. b", "ust. 10 pkt 1 lit. c", "ust. 10 pkt 1 lit. d", "ust. 10 pkt 1 lit. e", "ust. 10 pkt 1 lit. f", "ust. 10 pkt 1 lit. g", "ust. 10 pkt 1 lit. h", "ust. 10 pkt 1 lit. i", "ust. 10 pkt 1 lit. j", "ust. 10 pkt 2", "ust. 10 pkt 2 lit. a", "ust. 10 pkt 2 lit. b", "ust. 10 pkt 3", "ust. 10 pkt 3 lit. a", "ust. 10 pkt 3 lit. b", "ust. 10 pkt 3 lit. c", "ust. 10 pkt 4", "ust. 10 pkt 4 lit. a", "ust. 10 pkt 4 lit. b", "ust. 10 pkt 5", "ust. 10 pkt 5 lit. a", "ust. 10 pkt 5 lit. b", "ust. 10 pkt 6", "ust. 10 pkt 6 lit. a", "ust. 10 pkt 6 lit. b", "ust. 10 pkt 7", "ust. 10 pkt 7 lit. a", "ust. 10 pkt 7 lit. b", "ust. 11", "ust. 12", "ust. 12 pkt 1", "ust. 12 pkt 1 lit. a", "ust. 12 pkt 1 lit. b", "ust. 12 pkt 10", "ust. 12 pkt 2", "ust. 12 pkt 3", "ust. 12 pkt 3 lit. a", "ust. 12 pkt 3 lit. b", "ust. 12 pkt 4", "ust. 12 pkt 5", "ust. 12 pkt 6", "ust. 12 pkt 7", "ust. 12 pkt 8", "ust. 12 pkt 9", "ust. 13", "ust. 13 pkt 1", "ust. 13 pkt 2", "ust. 14", "ust. 14 pkt 1", "ust. 14 pkt 2", "ust. 15", "ust. 15 pkt 1", "ust. 15 pkt 2", "ust. 15 pkt 3", "ust. 15 pkt 4", "ust. 15 pkt 5", "ust. 15 pkt 6", "ust. 16", "ust. 16 pkt 1", "ust. 16 pkt 2", "ust. 17", "ust. 2", "ust. 3", "ust. 3 pkt 1", "ust. 3 pkt 2", "ust. 3 pkt 3", "ust. 3 pkt 3 lit. a", "ust. 3 pkt 3 lit. b", "ust. 3 pkt 3 lit. c", "ust. 3 pkt 4", "ust. 3 pkt 4 lit. a", "ust. 3 pkt 4 lit. b", "ust. 3 pkt 4 lit. c", "ust. 3 pkt 4 lit. d", "ust. 3 pkt 4 lit. e", "ust. 3 pkt 4 lit. f", "ust. 3 pkt 4 lit. g", "ust. 3 pkt 5", "ust. 3 pkt 6", "ust. 3 pkt 7", "ust. 3 pkt 8", "ust. 3 pkt 8 lit. a", "ust. 3 pkt 8 lit. b", "ust. 4", "ust. 5", "ust. 6", "ust. 6 pkt 1", "ust. 6 pkt 2", "ust. 7", "ust. 7 pkt 1", "ust. 7 pkt 1 lit. a", "ust. 7 pkt 1 lit. b", "ust. 7 pkt 1 lit. c", "ust. 7 pkt 10", "ust. 7 pkt 11", "ust. 7 pkt 12", "ust. 7 pkt 13", "ust. 7 pkt 14", "ust. 7 pkt 15", "ust. 7 pkt 16", "ust. 7 pkt 17", "ust. 7 pkt 2", "ust. 7 pkt 3", "ust. 7 pkt 4", "ust. 7 pkt 5", "ust. 7 pkt 6", "ust. 7 pkt 7", "ust. 7 pkt 8", "ust. 7 pkt 9", "ust. 8", "ust. 8 pkt 1", "ust. 8 pkt 1 lit. a", "ust. 8 pkt 1 lit. b", "ust. 8 pkt 1 lit. c", "ust. 8 pkt 2", "ust. 8 pkt 2 lit. a", "ust. 8 pkt 2 lit. b", "ust. 8 pkt 2 lit. c", "ust. 8 pkt 3", "ust. 8 pkt 4", "ust. 9"]
  units := [⟨0, .ust⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .ust⟩, ⟨5, .pkt⟩, ⟨6, .lit⟩, ⟨7, .lit⟩, ⟨8, .lit⟩, ⟨9, .lit⟩, ⟨10, .lit⟩, ⟨11, .lit⟩, ⟨12, .lit⟩, ⟨13, .lit⟩, ⟨14, .lit⟩, ⟨15, .lit⟩, ⟨16, .pkt⟩, ⟨17, .lit⟩, ⟨18, .lit⟩, ⟨19, .pkt⟩, ⟨20, .lit⟩, ⟨21, .lit⟩, ⟨22, .lit⟩, ⟨23, .pkt⟩, ⟨24, .lit⟩, ⟨25, .lit⟩, ⟨26, .pkt⟩, ⟨27, .lit⟩, ⟨28, .lit⟩, ⟨29, .pkt⟩, ⟨30, .lit⟩, ⟨31, .lit⟩, ⟨32, .pkt⟩, ⟨33, .lit⟩, ⟨34, .lit⟩, ⟨35, .ust⟩, ⟨36, .ust⟩, ⟨37, .pkt⟩, ⟨38, .lit⟩, ⟨39, .lit⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .pkt⟩, ⟨43, .lit⟩, ⟨44, .lit⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .pkt⟩, ⟨48, .pkt⟩, ⟨49, .pkt⟩, ⟨50, .pkt⟩, ⟨51, .ust⟩, ⟨52, .pkt⟩, ⟨53, .pkt⟩, ⟨54, .ust⟩, ⟨55, .pkt⟩, ⟨56, .pkt⟩, ⟨57, .ust⟩, ⟨58, .pkt⟩, ⟨59, .pkt⟩, ⟨60, .pkt⟩, ⟨61, .pkt⟩, ⟨62, .pkt⟩, ⟨63, .pkt⟩, ⟨64, .ust⟩, ⟨65, .pkt⟩, ⟨66, .pkt⟩, ⟨67, .ust⟩, ⟨68, .ust⟩, ⟨69, .ust⟩, ⟨70, .pkt⟩, ⟨71, .pkt⟩, ⟨72, .pkt⟩, ⟨73, .lit⟩, ⟨74, .lit⟩, ⟨75, .lit⟩, ⟨76, .pkt⟩, ⟨77, .lit⟩, ⟨78, .lit⟩, ⟨79, .lit⟩, ⟨80, .lit⟩, ⟨81, .lit⟩, ⟨82, .lit⟩, ⟨83, .lit⟩, ⟨84, .pkt⟩, ⟨85, .pkt⟩, ⟨86, .pkt⟩, ⟨87, .pkt⟩, ⟨88, .lit⟩, ⟨89, .lit⟩, ⟨90, .ust⟩, ⟨91, .ust⟩, ⟨92, .ust⟩, ⟨93, .pkt⟩, ⟨94, .pkt⟩, ⟨95, .ust⟩, ⟨96, .pkt⟩, ⟨97, .lit⟩, ⟨98, .lit⟩, ⟨99, .lit⟩, ⟨100, .pkt⟩, ⟨101, .pkt⟩, ⟨102, .pkt⟩, ⟨103, .pkt⟩, ⟨104, .pkt⟩, ⟨105, .pkt⟩, ⟨106, .pkt⟩, ⟨107, .pkt⟩, ⟨108, .pkt⟩, ⟨109, .pkt⟩, ⟨110, .pkt⟩, ⟨111, .pkt⟩, ⟨112, .pkt⟩, ⟨113, .pkt⟩, ⟨114, .pkt⟩, ⟨115, .pkt⟩, ⟨116, .ust⟩, ⟨117, .pkt⟩, ⟨118, .lit⟩, ⟨119, .lit⟩, ⟨120, .lit⟩, ⟨121, .pkt⟩, ⟨122, .lit⟩, ⟨123, .lit⟩, ⟨124, .lit⟩, ⟨125, .pkt⟩, ⟨126, .pkt⟩, ⟨127, .ust⟩]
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

end PlLaw.Acts.DU_2015_1195

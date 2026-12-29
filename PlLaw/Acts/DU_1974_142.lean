import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1974/142: Ustawa z dnia 26 czerwca 1974 r. - Przepisy wprowadzające Kodeks pracy. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (pdf_u, wersja 2026-12-19), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_1974_142
open PlLaw

def act : Act where
  eli := "DU/1974/142"
  title := "Ustawa z dnia 26 czerwca 1974 r. - Przepisy wprowadzające Kodeks pracy."
  addrs := #["art. i", "art. ii", "art. iii", "art. iii ust. 1", "art. iii ust. 2", "art. iv", "art. iv ust. 1", "art. iv ust. 1 pkt 1", "art. iv ust. 1 pkt 2", "art. iv ust. 1 pkt 3", "art. iv ust. 1 pkt 4", "art. iv ust. 1 pkt 5", "art. iv ust. 1 pkt 6", "art. iv ust. 1 pkt 7", "art. iv ust. 1 pkt 8", "art. iv ust. 1 pkt 9", "art. iv ust. 1 pkt 10", "art. iv ust. 1 pkt 11", "art. iv ust. 1 pkt 12", "art. iv ust. 1 pkt 13", "art. iv ust. 1 pkt 14", "art. iv ust. 1 pkt 15", "art. iv ust. 1 pkt 16", "art. iv ust. 1 pkt 17", "art. iv ust. 1 pkt 18", "art. iv ust. 1 pkt 18 lit. a", "art. iv ust. 1 pkt 18 lit. b", "art. iv ust. 1 pkt 18 lit. c", "art. iv ust. 1 pkt 19", "art. iv ust. 1 pkt 20", "art. iv ust. 1 pkt 21", "art. iv ust. 1 pkt 22", "art. iv ust. 1 pkt 23", "art. iv ust. 2", "art. v", "art. v ust. 1", "art. v ust. 2", "art. vi", "art. vi pkt 1", "art. vi pkt 2", "art. vi pkt 3", "art. vi pkt 4", "art. vi pkt 5", "art. vi pkt 6", "art. vii", "art. vii pkt 1", "art. vii pkt 2", "art. vii pkt 3", "art. vii pkt 4", "art. vii pkt 5", "art. vii pkt 6", "art. vii pkt 7", "art. vii pkt 8", "art. vii pkt 9", "art. vii pkt 10", "art. vii pkt 11", "art. vii pkt 12", "art. vii pkt 13", "art. vii pkt 14", "art. vii pkt 15", "art. vii pkt 16", "art. vii pkt 17", "art. vii pkt 18", "art. vii pkt 19", "art. vii pkt 20", "art. vii pkt 21", "art. vii pkt 22", "art. viii", "art. ix", "art. ix pkt 1", "art. ix pkt 2", "art. ix pkt 3", "art. ix pkt 4", "art. ix pkt 5", "art. ix pkt 6", "art. ix pkt 7", "art. ix pkt 8", "art. ix pkt 9", "art. x", "art. x pkt 1", "art. x pkt 2", "art. x pkt 2 lit. a", "art. x pkt 2 lit. b", "art. x pkt 2 lit. c", "art. x pkt 2 lit. d", "art. x pkt 3", "art. xi", "art. xii", "art. xii ust. 1", "art. xii ust. 2", "art. xiii", "art. xiii ust. 1", "art. xiii ust. 2", "art. xiv", "art. xv", "art. xv ust. 1", "art. xv ust. 2", "art. xvi", "art. xvii", "art. xviii", "art. xviii ust. 1", "art. xviii ust. 2", "art. xix", "art. xix ust. 1", "art. xix ust. 2", "art. xix ust. 3", "art. xix ust. 4", "art. xix ust. 5", "art. xx", "art. xxi", "art. xxi ust. 1", "art. xxi ust. 2", "art. xxii", "art. xxii ust. 1", "art. xxii ust. 1 pkt 1", "art. xxii ust. 1 pkt 2", "art. xxii ust. 2", "art. xxiii", "art. xxiv", "art. xxv"]
  units := [⟨0, .art⟩, ⟨1, .art⟩, ⟨2, .art⟩, ⟨3, .ust⟩, ⟨4, .ust⟩, ⟨5, .art⟩, ⟨6, .ust⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .pkt⟩, ⟨13, .pkt⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .pkt⟩, ⟨19, .pkt⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .lit⟩, ⟨26, .lit⟩, ⟨27, .lit⟩, ⟨28, .pkt⟩, ⟨29, .pkt⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .ust⟩, ⟨34, .art⟩, ⟨35, .ust⟩, ⟨36, .ust⟩, ⟨37, .art⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .art⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .pkt⟩, ⟨48, .pkt⟩, ⟨49, .pkt⟩, ⟨50, .pkt⟩, ⟨51, .pkt⟩, ⟨52, .pkt⟩, ⟨53, .pkt⟩, ⟨54, .pkt⟩, ⟨55, .pkt⟩, ⟨56, .pkt⟩, ⟨57, .pkt⟩, ⟨58, .pkt⟩, ⟨59, .pkt⟩, ⟨60, .pkt⟩, ⟨61, .pkt⟩, ⟨62, .pkt⟩, ⟨63, .pkt⟩, ⟨64, .pkt⟩, ⟨65, .pkt⟩, ⟨66, .pkt⟩, ⟨67, .art⟩, ⟨68, .art⟩, ⟨69, .pkt⟩, ⟨70, .pkt⟩, ⟨71, .pkt⟩, ⟨72, .pkt⟩, ⟨73, .pkt⟩, ⟨74, .pkt⟩, ⟨75, .pkt⟩, ⟨76, .pkt⟩, ⟨77, .pkt⟩, ⟨78, .art⟩, ⟨79, .pkt⟩, ⟨80, .pkt⟩, ⟨81, .lit⟩, ⟨82, .lit⟩, ⟨83, .lit⟩, ⟨84, .lit⟩, ⟨85, .pkt⟩, ⟨86, .art⟩, ⟨87, .art⟩, ⟨88, .ust⟩, ⟨89, .ust⟩, ⟨90, .art⟩, ⟨91, .ust⟩, ⟨92, .ust⟩, ⟨93, .art⟩, ⟨94, .art⟩, ⟨95, .ust⟩, ⟨96, .ust⟩, ⟨97, .art⟩, ⟨98, .art⟩, ⟨99, .art⟩, ⟨100, .ust⟩, ⟨101, .ust⟩, ⟨102, .art⟩, ⟨103, .ust⟩, ⟨104, .ust⟩, ⟨105, .ust⟩, ⟨106, .ust⟩, ⟨107, .ust⟩, ⟨108, .art⟩, ⟨109, .art⟩, ⟨110, .ust⟩, ⟨111, .ust⟩, ⟨112, .art⟩, ⟨113, .ust⟩, ⟨114, .pkt⟩, ⟨115, .pkt⟩, ⟨116, .ust⟩, ⟨117, .art⟩, ⟨118, .art⟩, ⟨119, .art⟩]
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
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119]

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

end PlLaw.Acts.DU_1974_142

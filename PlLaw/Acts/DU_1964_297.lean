import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1964/297: Ustawa z dnia 17 listopada 1964 r. - Przepisy wprowadzające Kodeks postępowania cywilnego. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 1964-11-17), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_1964_297
open PlLaw

def act : Act where
  eli := "DU/1964/297"
  title := "Ustawa z dnia 17 listopada 1964 r. - Przepisy wprowadzające Kodeks postępowania cywilnego."
  addrs := #["art. i", "art. ii", "art. ii ust. 1", "art. ii ust. 2", "art. iii", "art. iii pkt 1", "art. iii pkt 2", "art. iii pkt 3", "art. iii pkt 4", "art. iii pkt 5", "art. iv", "art. iv pkt 1", "art. iv pkt 2", "art. iv pkt 3", "art. iv pkt 4", "art. iv pkt 5", "art. iv pkt 6", "art. iv pkt 7", "art. iv pkt 8", "art. v", "art. v pkt 1", "art. v pkt 2", "art. v pkt 3", "art. v pkt 4", "art. vi", "art. vi ust. 1", "art. vi ust. 2", "art. vii", "art. vii pkt 1", "art. vii pkt 2", "art. vii pkt 3", "art. vii pkt 4", "art. vii pkt 5", "art. vii pkt 6", "art. viii", "art. viii pkt 1", "art. viii pkt 2", "art. viii pkt 3", "art. viii pkt 4", "art. viii pkt 5", "art. viii pkt 6", "art. ix", "art. ix pkt 1", "art. ix pkt 2", "art. ix pkt 3", "art. ix pkt 4", "art. ix pkt 5", "art. ix pkt 6", "art. ix pkt 7", "art. ix pkt 8", "art. ix pkt 9", "art. x", "art. x ust. 1", "art. x ust. 2", "art. xi", "art. xii", "art. xiii", "art. xiv", "art. xiv pkt 1", "art. xiv pkt 2", "art. xv", "art. xv ust. 1", "art. xv ust. 2", "art. xvi", "art. xvi ust. 1", "art. xvi ust. 2", "art. xvii", "art. xviii", "art. xviii ust. 1", "art. xviii ust. 2", "art. xix", "art. xix ust. 1", "art. xix ust. 2", "art. xx", "art. xx ust. 1", "art. xx ust. 2", "art. xx ust. 3", "art. xxi", "art. xxii"]
  units := [⟨0, .art⟩, ⟨1, .art⟩, ⟨2, .ust⟩, ⟨3, .ust⟩, ⟨4, .art⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .art⟩, ⟨11, .pkt⟩, ⟨12, .pkt⟩, ⟨13, .pkt⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .pkt⟩, ⟨19, .art⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .pkt⟩, ⟨24, .art⟩, ⟨25, .ust⟩, ⟨26, .ust⟩, ⟨27, .art⟩, ⟨28, .pkt⟩, ⟨29, .pkt⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .pkt⟩, ⟨34, .art⟩, ⟨35, .pkt⟩, ⟨36, .pkt⟩, ⟨37, .pkt⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .art⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .pkt⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .pkt⟩, ⟨48, .pkt⟩, ⟨49, .pkt⟩, ⟨50, .pkt⟩, ⟨51, .art⟩, ⟨52, .ust⟩, ⟨53, .ust⟩, ⟨54, .art⟩, ⟨55, .art⟩, ⟨56, .art⟩, ⟨57, .art⟩, ⟨58, .pkt⟩, ⟨59, .pkt⟩, ⟨60, .art⟩, ⟨61, .ust⟩, ⟨62, .ust⟩, ⟨63, .art⟩, ⟨64, .ust⟩, ⟨65, .ust⟩, ⟨66, .art⟩, ⟨67, .art⟩, ⟨68, .ust⟩, ⟨69, .ust⟩, ⟨70, .art⟩, ⟨71, .ust⟩, ⟨72, .ust⟩, ⟨73, .art⟩, ⟨74, .ust⟩, ⟨75, .ust⟩, ⟨76, .ust⟩, ⟨77, .art⟩, ⟨78, .art⟩]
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
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78]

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

end PlLaw.Acts.DU_1964_297

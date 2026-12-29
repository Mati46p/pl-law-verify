import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2006/1076: Ustawa z dnia 22 lipca 2006 r. o przekazaniu środków finansowych świadczeniodawcom na wzrost wynagrodzeń (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (pdf_u, wersja 2026-12-19), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2006_1076
open PlLaw

def act : Act where
  eli := "DU/2006/1076"
  title := "Ustawa z dnia 22 lipca 2006 r. o przekazaniu środków finansowych świadczeniodawcom na wzrost wynagrodzeń"
  addrs := #["art. 1", "art. 1 ust. 1", "art. 1 ust. 1 pkt 1", "art. 1 ust. 1 pkt 2", "art. 1 ust. 2", "art. 2", "art. 2 pkt 1", "art. 2 pkt 2", "art. 2 pkt 3", "art. 2 pkt 4", "art. 2 pkt 5", "art. 2 pkt 5 lit. a", "art. 2 pkt 5 lit. b", "art. 3", "art. 3 ust. 1", "art. 3 ust. 1 pkt 1", "art. 3 ust. 1 pkt 2", "art. 3 ust. 2", "art. 3 ust. 3", "art. 3 ust. 4", "art. 3 ust. 4 pkt 1", "art. 3 ust. 4 pkt 2", "art. 3 ust. 4 pkt 3", "art. 3 ust. 4 pkt 4", "art. 3 ust. 4 pkt 5", "art. 3 ust. 4 pkt 6", "art. 3 ust. 4 pkt 7", "art. 3 ust. 4 pkt 8", "art. 3 ust. 4 pkt 9", "art. 3 ust. 5", "art. 4", "art. 4 ust. 1", "art. 4 ust. 2", "art. 4a", "art. 4a ust. 1", "art. 4a ust. 1 pkt 1", "art. 4a ust. 1 pkt 2", "art. 4a ust. 2", "art. 4a ust. 3", "art. 4a ust. 4", "art. 5", "art. 5 ust. 1", "art. 5 ust. 1 pkt 1", "art. 5 ust. 1 pkt 1 lit. a", "art. 5 ust. 1 pkt 1 lit. b", "art. 5 ust. 1 pkt 2", "art. 5 ust. 1 pkt 2 lit. a", "art. 5 ust. 1 pkt 2 lit. b", "art. 5 ust. 1a", "art. 5 ust. 2", "art. 5 ust. 3", "art. 5 ust. 4", "art. 5 ust. 5", "art. 5 ust. 6", "art. 5 ust. 7", "art. 5 ust. 8", "art. 5 ust. 9", "art. 5 ust. 9a", "art. 5 ust. 10", "art. 5a", "art. 6", "art. 7", "art. 8", "art. 9", "art. 9 ust. 1", "art. 9 ust. 2", "art. 9 ust. 3", "art. 9 ust. 3 pkt 1", "art. 9 ust. 3 pkt 2", "art. 10", "art. 10a", "art. 10b", "art. 10b pkt 1", "art. 10b pkt 2", "art. 10c", "art. 10c ust. 1", "art. 10c ust. 1 pkt 1", "art. 10c ust. 1 pkt 2", "art. 10c ust. 2", "art. 10c ust. 3", "art. 10c ust. 3 pkt 1", "art. 10c ust. 3 pkt 2", "art. 10d", "art. 10d ust. 1", "art. 10d ust. 2", "art. 10d ust. 3", "art. 10d ust. 4", "art. 10d ust. 5", "art. 10e", "art. 10e ust. 1", "art. 10e ust. 2", "art. 10f", "art. 10f ust. 1", "art. 10f ust. 2", "art. 10g", "art. 10g ust. 1", "art. 10g ust. 2", "art. 10g ust. 3", "art. 10g ust. 4", "art. 10g ust. 4 pkt 1", "art. 10g ust. 4 pkt 2", "art. 10g ust. 5", "art. 10h", "art. 10h ust. 1", "art. 10h ust. 2", "art. 10i", "art. 10i ust. 1", "art. 10i ust. 2", "art. 11"]
  units := [⟨0, .art⟩, ⟨1, .ust⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .ust⟩, ⟨5, .art⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .lit⟩, ⟨12, .lit⟩, ⟨13, .art⟩, ⟨14, .ust⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .ust⟩, ⟨18, .ust⟩, ⟨19, .ust⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .ust⟩, ⟨30, .art⟩, ⟨31, .ust⟩, ⟨32, .ust⟩, ⟨33, .art⟩, ⟨34, .ust⟩, ⟨35, .pkt⟩, ⟨36, .pkt⟩, ⟨37, .ust⟩, ⟨38, .ust⟩, ⟨39, .ust⟩, ⟨40, .art⟩, ⟨41, .ust⟩, ⟨42, .pkt⟩, ⟨43, .lit⟩, ⟨44, .lit⟩, ⟨45, .pkt⟩, ⟨46, .lit⟩, ⟨47, .lit⟩, ⟨48, .ust⟩, ⟨49, .ust⟩, ⟨50, .ust⟩, ⟨51, .ust⟩, ⟨52, .ust⟩, ⟨53, .ust⟩, ⟨54, .ust⟩, ⟨55, .ust⟩, ⟨56, .ust⟩, ⟨57, .ust⟩, ⟨58, .ust⟩, ⟨59, .art⟩, ⟨60, .art⟩, ⟨61, .art⟩, ⟨62, .art⟩, ⟨63, .art⟩, ⟨64, .ust⟩, ⟨65, .ust⟩, ⟨66, .ust⟩, ⟨67, .pkt⟩, ⟨68, .pkt⟩, ⟨69, .art⟩, ⟨70, .art⟩, ⟨71, .art⟩, ⟨72, .pkt⟩, ⟨73, .pkt⟩, ⟨74, .art⟩, ⟨75, .ust⟩, ⟨76, .pkt⟩, ⟨77, .pkt⟩, ⟨78, .ust⟩, ⟨79, .ust⟩, ⟨80, .pkt⟩, ⟨81, .pkt⟩, ⟨82, .art⟩, ⟨83, .ust⟩, ⟨84, .ust⟩, ⟨85, .ust⟩, ⟨86, .ust⟩, ⟨87, .ust⟩, ⟨88, .art⟩, ⟨89, .ust⟩, ⟨90, .ust⟩, ⟨91, .art⟩, ⟨92, .ust⟩, ⟨93, .ust⟩, ⟨94, .art⟩, ⟨95, .ust⟩, ⟨96, .ust⟩, ⟨97, .ust⟩, ⟨98, .ust⟩, ⟨99, .pkt⟩, ⟨100, .pkt⟩, ⟨101, .ust⟩, ⟨102, .art⟩, ⟨103, .ust⟩, ⟨104, .ust⟩, ⟨105, .art⟩, ⟨106, .ust⟩, ⟨107, .ust⟩, ⟨108, .art⟩]
  refs := [⟨34, 1⟩, ⟨41, 1⟩, ⟨59, 1⟩, ⟨75, 1⟩, ⟨79, 1⟩, ⟨48, 2⟩, ⟨86, 10⟩, ⟨84, 11⟩, ⟨96, 11⟩, ⟨42, 14⟩, ⟨45, 14⟩, ⟨48, 14⟩, ⟨59, 14⟩, ⟨60, 14⟩, ⟨61, 14⟩, ⟨64, 14⟩, ⟨65, 14⟩, ⟨66, 14⟩, ⟨73, 14⟩, ⟨77, 14⟩, ⟨31, 15⟩, ⟨37, 16⟩, ⟨77, 16⟩, ⟨89, 16⟩, ⟨70, 18⟩, ⟨78, 18⟩, ⟨78, 18⟩, ⟨81, 37⟩, ⟨60, 41⟩, ⟨73, 41⟩, ⟨38, 48⟩, ⟨71, 48⟩, ⟨85, 48⟩, ⟨97, 48⟩, ⟨70, 49⟩, ⟨73, 50⟩, ⟨71, 59⟩, ⟨85, 59⟩, ⟨70, 60⟩, ⟨73, 60⟩, ⟨70, 61⟩, ⟨85, 61⟩, ⟨70, 63⟩, ⟨83, 74⟩, ⟨83, 74⟩, ⟨84, 74⟩, ⟨84, 74⟩, ⟨86, 74⟩, ⟨87, 74⟩, ⟨95, 74⟩, ⟨96, 74⟩, ⟨101, 74⟩, ⟨92, 75⟩, ⟨93, 78⟩, ⟨103, 82⟩, ⟨104, 82⟩, ⟨106, 82⟩, ⟨95, 91⟩, ⟨95, 91⟩, ⟨96, 91⟩, ⟨96, 91⟩, ⟨103, 94⟩, ⟨104, 94⟩, ⟨106, 94⟩, ⟨92, 98⟩, ⟨93, 98⟩]
  repealed := [58]
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108]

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

end PlLaw.Acts.DU_2006_1076

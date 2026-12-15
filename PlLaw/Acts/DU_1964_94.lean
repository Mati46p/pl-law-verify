import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1964/94: Ustawa z dnia 23 kwietnia 1964 r. - Przepisy wprowadzające kodeks cywilny. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_1964_94
open PlLaw

def act : Act where
  eli := "DU/1964/94"
  title := "Ustawa z dnia 23 kwietnia 1964 r. - Przepisy wprowadzające kodeks cywilny."
  addrs := #["art. i", "art. ii", "art. ii ust. 1", "art. ii ust. 2", "art. iii", "art. iii pkt 1", "art. iii pkt 2", "art. iii pkt 3", "art. iii pkt 4", "art. iii pkt 5", "art. iii pkt 6", "art. iii pkt 7", "art. iii pkt 8", "art. iv", "art. iv pkt 1", "art. iv pkt 2", "art. v", "art. v pkt 1", "art. v pkt 2", "art. v pkt 3", "art. v pkt 4", "art. v pkt 5", "art. vi", "art. vi ust. 1", "art. vi ust. 2", "art. vi ust. 3", "art. vii", "art. vii pkt 1", "art. vii pkt 2", "art. vii pkt 3", "art. vii pkt 4", "art. vii pkt 5", "art. viii", "art. viii ust. 1", "art. viii ust. 1 pkt 1", "art. viii ust. 1 pkt 2", "art. viii ust. 2", "art. viii ust. 2 pkt 1", "art. viii ust. 2 pkt 2", "art. viii ust. 2 pkt 3", "art. viii ust. 2 pkt 4", "art. viii ust. 2 pkt 5", "art. viii ust. 2 pkt 6", "art. viii ust. 2 pkt 7", "art. viii ust. 2 pkt 8", "art. viii ust. 2 pkt 9", "art. viii ust. 2 pkt 10", "art. viii ust. 2 pkt 11", "art. viii ust. 2 pkt 12", "art. viii ust. 2 pkt 13", "art. viii ust. 2 pkt 14", "art. viii ust. 2 pkt 15", "art. viii ust. 2 pkt 16", "art. viii ust. 2 pkt 17", "art. ix", "art. x", "art. xi", "art. xi ust. 1", "art. xi ust. 2", "art. xii", "art. xii ust. 1", "art. xii ust. 2", "art. xii ust. 2 pkt 1", "art. xii ust. 2 pkt 2", "art. xii ust. 2 pkt 3", "art. xii ust. 3", "art. xiii", "art. xiv", "art. xv", "art. xvi", "art. xvii", "art. xvii pkt 1", "art. xvii pkt 2", "art. xvii pkt 3", "art. xvii pkt 4", "art. xvii pkt 5", "art. xvii pkt 6", "art. xviii", "art. xix", "art. xix ust. 1", "art. xix ust. 2", "art. xix ust. 3", "art. xx", "art. xx lit. a", "art. xx lit. b", "art. xx lit. c", "art. xx lit. d", "art. xx lit. e", "art. xx lit. f", "art. xx lit. g", "art. xxi", "art. xxii", "art. xxiii", "art. xxiii ust. 1", "art. xxiii ust. 2", "art. xxiv", "art. xxv", "art. xxvi", "art. xxvii", "art. xxvii ust. 1", "art. xxvii ust. 2", "art. xxviii", "art. xxix", "art. xxx", "art. xxxi", "art. xxxii", "art. xxxiii", "art. xxxiii ust. 1", "art. xxxiii ust. 2", "art. xxxiv", "art. xxxv", "art. xxxv pkt 1", "art. xxxv pkt 2", "art. xxxvi", "art. xxxvii", "art. xxxviii", "art. xxxix", "art. xl", "art. xli", "art. xli ust. 1", "art. xli ust. 2", "art. xlii", "art. xliii", "art. xliv", "art. xlv", "art. xlv ust. 1", "art. xlv ust. 2", "art. xlvi", "art. xlvi ust. 1", "art. xlvi ust. 2", "art. xlvi ust. 3", "art. xlvii", "art. xlviii", "art. xlix", "art. xlix ust. 1", "art. xlix ust. 2", "art. xlix ust. 3", "art. l", "art. li", "art. lii", "art. lii ust. 1", "art. lii ust. 2", "art. liii", "art. liv", "art. lv", "art. lv ust. 1", "art. lv ust. 2", "art. lvi", "art. lvi ust. 1", "art. lvi ust. 2", "art. lvi ust. 3", "art. lvii", "art. lviii", "art. lix", "art. lx", "art. lx ust. 1", "art. lx ust. 2", "art. lxi", "art. lxi ust. 1", "art. lxi ust. 2", "art. lxii", "art. lxii ust. 1", "art. lxii ust. 2", "art. lxiii", "art. lxiv", "art. lxv"]
  units := [⟨0, .art⟩, ⟨1, .art⟩, ⟨2, .ust⟩, ⟨3, .ust⟩, ⟨4, .art⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .pkt⟩, ⟨13, .art⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .art⟩, ⟨17, .pkt⟩, ⟨18, .pkt⟩, ⟨19, .pkt⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .art⟩, ⟨23, .ust⟩, ⟨24, .ust⟩, ⟨25, .ust⟩, ⟨26, .art⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .pkt⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .art⟩, ⟨33, .ust⟩, ⟨34, .pkt⟩, ⟨35, .pkt⟩, ⟨36, .ust⟩, ⟨37, .pkt⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .pkt⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .pkt⟩, ⟨48, .pkt⟩, ⟨49, .pkt⟩, ⟨50, .pkt⟩, ⟨51, .pkt⟩, ⟨52, .pkt⟩, ⟨53, .pkt⟩, ⟨54, .art⟩, ⟨55, .art⟩, ⟨56, .art⟩, ⟨57, .ust⟩, ⟨58, .ust⟩, ⟨59, .art⟩, ⟨60, .ust⟩, ⟨61, .ust⟩, ⟨62, .pkt⟩, ⟨63, .pkt⟩, ⟨64, .pkt⟩, ⟨65, .ust⟩, ⟨66, .art⟩, ⟨67, .art⟩, ⟨68, .art⟩, ⟨69, .art⟩, ⟨70, .art⟩, ⟨71, .pkt⟩, ⟨72, .pkt⟩, ⟨73, .pkt⟩, ⟨74, .pkt⟩, ⟨75, .pkt⟩, ⟨76, .pkt⟩, ⟨77, .art⟩, ⟨78, .art⟩, ⟨79, .ust⟩, ⟨80, .ust⟩, ⟨81, .ust⟩, ⟨82, .art⟩, ⟨83, .lit⟩, ⟨84, .lit⟩, ⟨85, .lit⟩, ⟨86, .lit⟩, ⟨87, .lit⟩, ⟨88, .lit⟩, ⟨89, .lit⟩, ⟨90, .art⟩, ⟨91, .art⟩, ⟨92, .art⟩, ⟨93, .ust⟩, ⟨94, .ust⟩, ⟨95, .art⟩, ⟨96, .art⟩, ⟨97, .art⟩, ⟨98, .art⟩, ⟨99, .ust⟩, ⟨100, .ust⟩, ⟨101, .art⟩, ⟨102, .art⟩, ⟨103, .art⟩, ⟨104, .art⟩, ⟨105, .art⟩, ⟨106, .art⟩, ⟨107, .ust⟩, ⟨108, .ust⟩, ⟨109, .art⟩, ⟨110, .art⟩, ⟨111, .pkt⟩, ⟨112, .pkt⟩, ⟨113, .art⟩, ⟨114, .art⟩, ⟨115, .art⟩, ⟨116, .art⟩, ⟨117, .art⟩, ⟨118, .art⟩, ⟨119, .ust⟩, ⟨120, .ust⟩, ⟨121, .art⟩, ⟨122, .art⟩, ⟨123, .art⟩, ⟨124, .art⟩, ⟨125, .ust⟩, ⟨126, .ust⟩, ⟨127, .art⟩, ⟨128, .ust⟩, ⟨129, .ust⟩, ⟨130, .ust⟩, ⟨131, .art⟩, ⟨132, .art⟩, ⟨133, .art⟩, ⟨134, .ust⟩, ⟨135, .ust⟩, ⟨136, .ust⟩, ⟨137, .art⟩, ⟨138, .art⟩, ⟨139, .art⟩, ⟨140, .ust⟩, ⟨141, .ust⟩, ⟨142, .art⟩, ⟨143, .art⟩, ⟨144, .art⟩, ⟨145, .ust⟩, ⟨146, .ust⟩, ⟨147, .art⟩, ⟨148, .ust⟩, ⟨149, .ust⟩, ⟨150, .ust⟩, ⟨151, .art⟩, ⟨152, .art⟩, ⟨153, .art⟩, ⟨154, .art⟩, ⟨155, .ust⟩, ⟨156, .ust⟩, ⟨157, .art⟩, ⟨158, .ust⟩, ⟨159, .ust⟩, ⟨160, .art⟩, ⟨161, .ust⟩, ⟨162, .ust⟩, ⟨163, .art⟩, ⟨164, .art⟩, ⟨165, .art⟩]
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
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165]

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

end PlLaw.Acts.DU_1964_94

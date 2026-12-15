import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2012/891: Ustawa z dnia 28 czerwca 2012 r. o spłacie niektórych niezaspokojonych należności przedsiębiorców, wynikających z realizacji udzielonych zamówień publicznych (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst jednolity DU/2020/227 (obwieszczenie), aktualnosc: aktualny_tj; ELI aktu = akt pierwotny.

namespace PlLaw.Acts.DU_2012_891
open PlLaw

def act : Act where
  eli := "DU/2012/891"
  title := "Ustawa z dnia 28 czerwca 2012 r. o spłacie niektórych niezaspokojonych należności przedsiębiorców, wynikających z realizacji udzielonych zamówień publicznych"
  addrs := #["art. 1", "art. 1 ust. 1", "art. 1 ust. 2", "art. 2", "art. 3", "art. 4", "art. 4 pkt 1", "art. 4 pkt 1 lit. a", "art. 4 pkt 1 lit. b", "art. 4 pkt 1 lit. c", "art. 4 pkt 1 lit. d", "art. 4 pkt 2", "art. 5", "art. 5 ust. 1", "art. 5 ust. 1 pkt 1", "art. 5 ust. 1 pkt 2", "art. 5 ust. 2", "art. 5 ust. 2 pkt 1", "art. 5 ust. 2 pkt 2", "art. 5 ust. 2 pkt 2 lit. a", "art. 5 ust. 2 pkt 2 lit. b", "art. 5 ust. 2 pkt 2 lit. c", "art. 5 ust. 3", "art. 5 ust. 4", "art. 6", "art. 6 pkt 1", "art. 6 pkt 2", "art. 7", "art. 7 ust. 1", "art. 7 ust. 1 pkt 1", "art. 7 ust. 1 pkt 2", "art. 7 ust. 1 pkt 3", "art. 7 ust. 1 pkt 4", "art. 7 ust. 2", "art. 7 ust. 3", "art. 8", "art. 8 ust. 1", "art. 8 ust. 2", "art. 8 ust. 3", "art. 9", "art. 10", "art. 10 ust. 1", "art. 10 ust. 2", "art. 11", "art. 11 ust. 1", "art. 11 ust. 2", "art. 11 ust. 3", "art. 12", "art. 12a", "art. 12a ust. 1", "art. 12a ust. 2", "art. 13", "art. 13 ust. 1", "art. 13 ust. 2", "art. 13 ust. 2 pkt 1", "art. 13 ust. 2 pkt 1 lit. a", "art. 13 ust. 2 pkt 1 lit. b", "art. 13 ust. 2 pkt 2", "art. 13 ust. 3", "art. 14", "art. 15", "pkt 1", "pkt 2"]
  units := [⟨0, .art⟩, ⟨1, .ust⟩, ⟨2, .ust⟩, ⟨3, .art⟩, ⟨4, .art⟩, ⟨5, .art⟩, ⟨6, .pkt⟩, ⟨7, .lit⟩, ⟨8, .lit⟩, ⟨9, .lit⟩, ⟨10, .lit⟩, ⟨11, .pkt⟩, ⟨12, .art⟩, ⟨13, .ust⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .ust⟩, ⟨17, .pkt⟩, ⟨18, .pkt⟩, ⟨19, .lit⟩, ⟨20, .lit⟩, ⟨21, .lit⟩, ⟨22, .ust⟩, ⟨23, .ust⟩, ⟨24, .art⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .art⟩, ⟨28, .ust⟩, ⟨29, .pkt⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .ust⟩, ⟨34, .ust⟩, ⟨35, .art⟩, ⟨36, .ust⟩, ⟨37, .ust⟩, ⟨38, .ust⟩, ⟨39, .art⟩, ⟨40, .art⟩, ⟨41, .ust⟩, ⟨42, .ust⟩, ⟨43, .art⟩, ⟨44, .ust⟩, ⟨45, .ust⟩, ⟨46, .ust⟩, ⟨47, .art⟩, ⟨48, .art⟩, ⟨49, .ust⟩, ⟨50, .ust⟩, ⟨51, .art⟩, ⟨52, .ust⟩, ⟨53, .ust⟩, ⟨54, .pkt⟩, ⟨55, .lit⟩, ⟨56, .lit⟩, ⟨57, .pkt⟩, ⟨58, .ust⟩, ⟨59, .art⟩, ⟨60, .art⟩, ⟨61, .pkt⟩, ⟨62, .pkt⟩]
  refs := [⟨23, 3⟩, ⟨52, 3⟩, ⟨39, 12⟩, ⟨39, 12⟩, ⟨59, 13⟩, ⟨36, 16⟩, ⟨24, 22⟩, ⟨28, 22⟩, ⟨39, 22⟩, ⟨39, 22⟩, ⟨39, 22⟩, ⟨39, 22⟩, ⟨50, 22⟩, ⟨24, 23⟩, ⟨28, 23⟩, ⟨34, 24⟩, ⟨36, 24⟩, ⟨39, 24⟩, ⟨39, 24⟩, ⟨45, 24⟩, ⟨39, 27⟩, ⟨39, 27⟩, ⟨36, 28⟩, ⟨45, 28⟩, ⟨50, 28⟩, ⟨37, 34⟩, ⟨38, 34⟩, ⟨45, 34⟩, ⟨22, 35⟩, ⟨39, 35⟩, ⟨39, 35⟩, ⟨50, 44⟩, ⟨52, 46⟩]
  repealed := []
  artNums := []
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 3, 4, 4, 5, 6, 7, 8, 9, 10, 11, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 33, 34, 35, 36, 37, 38, 39, 39, 40, 41, 42, 43, 44, 45, 46, 47, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60]

/-- dubel: art. 2 -/
theorem dup_0 : own[3]! = own[4]! := by decide +kernel
/-- dubel: art. 3 -/
theorem dup_1 : own[5]! = own[6]! := by decide +kernel
/-- dubel: art. 4 pkt 2 -/
theorem dup_2 : own[13]! = own[14]! := by decide +kernel
/-- dubel: art. 7 ust. 2 -/
theorem dup_3 : own[36]! = own[37]! := by decide +kernel
/-- dubel: art. 9 -/
theorem dup_4 : own[43]! = own[44]! := by decide +kernel
/-- dubel: art. 12 -/
theorem dup_5 : own[52]! = own[53]! := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := []

theorem faults_broken : ∀ r ∈ faults, act.broken r :=
  Act.broken_of_check act faults (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Odesłania do jednostek, które istnieją, ale są uchylone. -/
def deadFaults : List Ref := []

theorem dead_faults : ∀ r ∈ deadFaults, act.deadRef r :=
  Act.deadRef_of_check act deadFaults (by decide +kernel) (by decide +kernel)

/-- Numery główne artykułów, rosnąco (art. 5a i 152^6 nie wchodzą); numeracja nieciagla (czesci z osobna numeracja albo dubel): luk nie badamy. -/
theorem art_nums_sorted : sortedB act.artNums = true := by decide +kernel

/-- `act.gaps` to dokładnie luki liczone z `act.artNums` (kolejne numery różne o więcej niż 1). -/
theorem gaps_def : gapList act.artNums = act.gaps := by decide +kernel

/-- Każda luka z `act.gaps` jest prawdziwą luką: oba końce są w akcie, a numeru między nimi nie ma. -/
theorem gaps_real : ∀ g ∈ act.gaps, act.gapAt g :=
  Act.gaps_of_check act art_nums_sorted act.gaps gaps_def

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) ∧ own[3]! = own[4]! ∧ own[5]! = own[6]! ∧ own[13]! = own[14]! ∧ own[36]! = own[37]! ∧ own[43]! = own[44]! ∧ own[52]! = own[53]! :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults, dup_0, dup_1, dup_2, dup_3, dup_4, dup_5⟩

end PlLaw.Acts.DU_2012_891

import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2001/906: Ustawa z dnia 11 sierpnia 2001 r. o szczególnych zasadach odbudowy, remontów, przebudowy i rozbiórek obiektów budowlanych zniszczonych lub uszkodzonych w wyniku działania żywiołu (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (pdf_u, wersja 2026-12-19), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2001_906
open PlLaw

def act : Act where
  eli := "DU/2001/906"
  title := "Ustawa z dnia 11 sierpnia 2001 r. o szczególnych zasadach odbudowy, remontów, przebudowy i rozbiórek obiektów budowlanych zniszczonych lub uszkodzonych w wyniku działania żywiołu"
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 2", "art. 1 pkt 3", "art. 2", "art. 3", "art. 3a", "art. 4", "art. 4 pkt 1", "art. 4 pkt 1 lit. a", "art. 4 pkt 1 lit. b", "art. 4 pkt 2", "art. 4 pkt 3", "art. 5", "art. 5a", "art. 6", "art. 6 ust. 1", "art. 6 ust. 2", "art. 6a", "art. 6a ust. 1", "art. 6a ust. 2", "art. 6b", "art. 6b pkt 1", "art. 6b pkt 2", "art. 6c", "art. 6c ust. 1", "art. 6c ust. 2", "art. 6c ust. 3", "art. 7", "art. 7 ust. 1", "art. 7 ust. 1 pkt 1", "art. 7 ust. 1 pkt 2", "art. 7 ust. 1 pkt 3", "art. 7 ust. 1 pkt 4", "art. 7 ust. 1a", "art. 7 ust. 2", "art. 7 ust. 2 pkt 1", "art. 7 ust. 2 pkt 2", "art. 7 ust. 2 pkt 3", "art. 7 ust. 2 pkt 4", "art. 7 ust. 3", "art. 7 ust. 3a", "art. 7 ust. 4", "art. 7a", "art. 8", "art. 8 ust. 1", "art. 8 ust. 1a", "art. 8 ust. 1a pkt 1", "art. 8 ust. 1a pkt 2", "art. 8 ust. 1a pkt 3", "art. 8 ust. 1b", "art. 8 ust. 1c", "art. 8 ust. 1d", "art. 8 ust. 1e", "art. 8 ust. 2", "art. 8 ust. 2 pkt 1", "art. 8 ust. 2 pkt 2", "art. 8 ust. 2 pkt 3", "art. 8 ust. 2 pkt 4", "art. 8 ust. 2a", "art. 8 ust. 2b", "art. 8 ust. 3", "art. 8 ust. 4", "art. 8 ust. 5", "art. 8 ust. 5 pkt 1", "art. 8 ust. 5 pkt 2", "art. 8 ust. 6", "art. 9", "art. 9 ust. 1", "art. 9 ust. 1a", "art. 9 ust. 1b", "art. 9 ust. 2", "art. 9 ust. 2 pkt 1", "art. 9 ust. 2 pkt 2", "art. 9 ust. 2 pkt 3", "art. 9 ust. 2 pkt 4", "art. 9 ust. 2 pkt 5", "art. 9 ust. 2 pkt 6", "art. 9 ust. 2a", "art. 9 ust. 3", "art. 10", "art. 10 ust. 1", "art. 10 ust. 1 pkt 1", "art. 10 ust. 1 pkt 2", "art. 10 ust. 1 pkt 3", "art. 10 ust. 1 pkt 4", "art. 10 ust. 1 pkt 5", "art. 10 ust. 1 pkt 6", "art. 10 ust. 1 pkt 7", "art. 10 ust. 1 pkt 8", "art. 10 ust. 2", "art. 11", "art. 11 ust. 1", "art. 11 ust. 1 pkt 1", "art. 11 ust. 1 pkt 2", "art. 11 ust. 1 pkt 3", "art. 11 ust. 1 pkt 4", "art. 11 ust. 2", "art. 12", "art. 12 ust. 1", "art. 12 ust. 2", "art. 12 ust. 2 pkt 1", "art. 12 ust. 2 pkt 2", "art. 12 ust. 2 pkt 3", "art. 12 ust. 2 pkt 3 lit. a", "art. 12 ust. 2 pkt 3 lit. b", "art. 12 ust. 2 pkt 4", "art. 12 ust. 3", "art. 12a", "art. 13", "art. 13 ust. 1", "art. 13 ust. 2", "art. 13a", "art. 13a ust. 1", "art. 13a ust. 2", "art. 13a ust. 2 pkt 1", "art. 13a ust. 2 pkt 2", "art. 13a ust. 3", "art. 13b", "art. 13b ust. 1", "art. 13b ust. 2", "art. 13c", "art. 13c ust. 1", "art. 13c ust. 2", "art. 13c ust. 2 pkt 1", "art. 13c ust. 2 pkt 2", "art. 13c ust. 3", "art. 13c ust. 4", "art. 13c ust. 5", "art. 13d", "art. 13d ust. 1", "art. 13d ust. 2", "art. 13d ust. 3", "art. 13d ust. 3 pkt 1", "art. 13d ust. 3 pkt 2", "art. 13d ust. 3 pkt 3", "art. 13d ust. 3 pkt 4", "art. 13d ust. 3 pkt 5", "art. 13d ust. 3 pkt 6", "art. 13d ust. 3 pkt 7", "art. 13d ust. 4", "art. 13d ust. 5", "art. 13d ust. 6", "art. 13d ust. 6 pkt 1", "art. 13d ust. 6 pkt 2", "art. 13d ust. 6 pkt 3", "art. 13d ust. 6 pkt 3 lit. a", "art. 13d ust. 6 pkt 3 lit. b", "art. 13d ust. 6 pkt 3 lit. c", "art. 13d ust. 6 pkt 4", "art. 13d ust. 6 pkt 5", "art. 13d ust. 6 pkt 6", "art. 13d ust. 6 pkt 7", "art. 13d ust. 6 pkt 8", "art. 13d ust. 6 pkt 9", "art. 13d ust. 6 pkt 10", "art. 13d ust. 6 pkt 11", "art. 13d ust. 6 pkt 12", "art. 13d ust. 6 pkt 13", "art. 13d ust. 6 pkt 14", "art. 13d ust. 6 pkt 15", "art. 13d ust. 6 pkt 16", "art. 13d ust. 7", "art. 13d ust. 8", "art. 13d ust. 9", "art. 13d ust. 10", "art. 13d ust. 11", "art. 13d ust. 12", "art. 13d ust. 13", "art. 13d ust. 14", "art. 13d ust. 15", "art. 13d ust. 16", "art. 13d ust. 17", "art. 13d ust. 18", "art. 13da", "art. 13da ust. 1", "art. 13da ust. 2", "art. 13da ust. 3", "art. 13da ust. 3 pkt 1", "art. 13da ust. 3 pkt 2", "art. 13db", "art. 13e", "art. 13f", "art. 13f ust. 1", "art. 13f ust. 2", "art. 13f ust. 3", "art. 13f ust. 4", "art. 13f ust. 5", "art. 13f ust. 6", "art. 13f ust. 7", "art. 13f ust. 8", "art. 13f ust. 9", "art. 13f ust. 10", "art. 13fa", "art. 13g", "art. 13g ust. 1", "art. 13g ust. 2", "art. 13g ust. 3", "art. 13g ust. 4", "art. 13g ust. 5", "art. 13h", "art. 13h ust. 1", "art. 13h ust. 2", "art. 13h ust. 3", "art. 13h ust. 4", "art. 13h ust. 5", "art. 13h ust. 6", "art. 13i", "art. 13i ust. 1", "art. 13i ust. 2", "art. 13ia", "art. 13ia pkt 1", "art. 13ia pkt 2", "art. 13j", "art. 14"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .art⟩, ⟨5, .art⟩, ⟨6, .art⟩, ⟨7, .art⟩, ⟨8, .pkt⟩, ⟨9, .lit⟩, ⟨10, .lit⟩, ⟨11, .pkt⟩, ⟨12, .pkt⟩, ⟨13, .art⟩, ⟨14, .art⟩, ⟨15, .art⟩, ⟨16, .ust⟩, ⟨17, .ust⟩, ⟨18, .art⟩, ⟨19, .ust⟩, ⟨20, .ust⟩, ⟨21, .art⟩, ⟨22, .pkt⟩, ⟨23, .pkt⟩, ⟨24, .art⟩, ⟨25, .ust⟩, ⟨26, .ust⟩, ⟨27, .ust⟩, ⟨28, .art⟩, ⟨29, .ust⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .pkt⟩, ⟨34, .ust⟩, ⟨35, .ust⟩, ⟨36, .pkt⟩, ⟨37, .pkt⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .ust⟩, ⟨41, .ust⟩, ⟨42, .ust⟩, ⟨43, .art⟩, ⟨44, .art⟩, ⟨45, .ust⟩, ⟨46, .ust⟩, ⟨47, .pkt⟩, ⟨48, .pkt⟩, ⟨49, .pkt⟩, ⟨50, .ust⟩, ⟨51, .ust⟩, ⟨52, .ust⟩, ⟨53, .ust⟩, ⟨54, .ust⟩, ⟨55, .pkt⟩, ⟨56, .pkt⟩, ⟨57, .pkt⟩, ⟨58, .pkt⟩, ⟨59, .ust⟩, ⟨60, .ust⟩, ⟨61, .ust⟩, ⟨62, .ust⟩, ⟨63, .ust⟩, ⟨64, .pkt⟩, ⟨65, .pkt⟩, ⟨66, .ust⟩, ⟨67, .art⟩, ⟨68, .ust⟩, ⟨69, .ust⟩, ⟨70, .ust⟩, ⟨71, .ust⟩, ⟨72, .pkt⟩, ⟨73, .pkt⟩, ⟨74, .pkt⟩, ⟨75, .pkt⟩, ⟨76, .pkt⟩, ⟨77, .pkt⟩, ⟨78, .ust⟩, ⟨79, .ust⟩, ⟨80, .art⟩, ⟨81, .ust⟩, ⟨82, .pkt⟩, ⟨83, .pkt⟩, ⟨84, .pkt⟩, ⟨85, .pkt⟩, ⟨86, .pkt⟩, ⟨87, .pkt⟩, ⟨88, .pkt⟩, ⟨89, .pkt⟩, ⟨90, .ust⟩, ⟨91, .art⟩, ⟨92, .ust⟩, ⟨93, .pkt⟩, ⟨94, .pkt⟩, ⟨95, .pkt⟩, ⟨96, .pkt⟩, ⟨97, .ust⟩, ⟨98, .art⟩, ⟨99, .ust⟩, ⟨100, .ust⟩, ⟨101, .pkt⟩, ⟨102, .pkt⟩, ⟨103, .pkt⟩, ⟨104, .lit⟩, ⟨105, .lit⟩, ⟨106, .pkt⟩, ⟨107, .ust⟩, ⟨108, .art⟩, ⟨109, .art⟩, ⟨110, .ust⟩, ⟨111, .ust⟩, ⟨112, .art⟩, ⟨113, .ust⟩, ⟨114, .ust⟩, ⟨115, .pkt⟩, ⟨116, .pkt⟩, ⟨117, .ust⟩, ⟨118, .art⟩, ⟨119, .ust⟩, ⟨120, .ust⟩, ⟨121, .art⟩, ⟨122, .ust⟩, ⟨123, .ust⟩, ⟨124, .pkt⟩, ⟨125, .pkt⟩, ⟨126, .ust⟩, ⟨127, .ust⟩, ⟨128, .ust⟩, ⟨129, .art⟩, ⟨130, .ust⟩, ⟨131, .ust⟩, ⟨132, .ust⟩, ⟨133, .pkt⟩, ⟨134, .pkt⟩, ⟨135, .pkt⟩, ⟨136, .pkt⟩, ⟨137, .pkt⟩, ⟨138, .pkt⟩, ⟨139, .pkt⟩, ⟨140, .ust⟩, ⟨141, .ust⟩, ⟨142, .ust⟩, ⟨143, .pkt⟩, ⟨144, .pkt⟩, ⟨145, .pkt⟩, ⟨146, .lit⟩, ⟨147, .lit⟩, ⟨148, .lit⟩, ⟨149, .pkt⟩, ⟨150, .pkt⟩, ⟨151, .pkt⟩, ⟨152, .pkt⟩, ⟨153, .pkt⟩, ⟨154, .pkt⟩, ⟨155, .pkt⟩, ⟨156, .pkt⟩, ⟨157, .pkt⟩, ⟨158, .pkt⟩, ⟨159, .pkt⟩, ⟨160, .pkt⟩, ⟨161, .pkt⟩, ⟨162, .ust⟩, ⟨163, .ust⟩, ⟨164, .ust⟩, ⟨165, .ust⟩, ⟨166, .ust⟩, ⟨167, .ust⟩, ⟨168, .ust⟩, ⟨169, .ust⟩, ⟨170, .ust⟩, ⟨171, .ust⟩, ⟨172, .ust⟩, ⟨173, .ust⟩, ⟨174, .art⟩, ⟨175, .ust⟩, ⟨176, .ust⟩, ⟨177, .ust⟩, ⟨178, .pkt⟩, ⟨179, .pkt⟩, ⟨180, .art⟩, ⟨181, .art⟩, ⟨182, .art⟩, ⟨183, .ust⟩, ⟨184, .ust⟩, ⟨185, .ust⟩, ⟨186, .ust⟩, ⟨187, .ust⟩, ⟨188, .ust⟩, ⟨189, .ust⟩, ⟨190, .ust⟩, ⟨191, .ust⟩, ⟨192, .ust⟩, ⟨193, .art⟩, ⟨194, .art⟩, ⟨195, .ust⟩, ⟨196, .ust⟩, ⟨197, .ust⟩, ⟨198, .ust⟩, ⟨199, .ust⟩, ⟨200, .art⟩, ⟨201, .ust⟩, ⟨202, .ust⟩, ⟨203, .ust⟩, ⟨204, .ust⟩, ⟨205, .ust⟩, ⟨206, .ust⟩, ⟨207, .art⟩, ⟨208, .ust⟩, ⟨209, .ust⟩, ⟨210, .art⟩, ⟨211, .pkt⟩, ⟨212, .pkt⟩, ⟨213, .art⟩, ⟨214, .art⟩]
  refs := [⟨210, 3⟩, ⟨3, 4⟩, ⟨10, 4⟩, ⟨113, 4⟩, ⟨122, 4⟩, ⟨195, 4⟩, ⟨213, 4⟩, ⟨78, 9⟩, ⟨47, 10⟩, ⟨59, 10⟩, ⟨69, 10⟩, ⟨21, 18⟩, ⟨45, 24⟩, ⟨54, 24⟩, ⟨61, 24⟩, ⟨43, 31⟩, ⟨45, 35⟩, ⟨54, 35⟩, ⟨59, 35⟩, ⟨61, 35⟩, ⟨99, 46⟩, ⟨117, 68⟩, ⟨130, 112⟩, ⟨195, 112⟩, ⟨201, 112⟩, ⟨208, 112⟩, ⟨209, 112⟩, ⟨122, 118⟩, ⟨130, 121⟩, ⟨195, 121⟩, ⟨201, 121⟩, ⟨208, 121⟩, ⟨209, 121⟩, ⟨208, 129⟩, ⟨209, 129⟩]
  repealed := [11, 34, 60, 173]
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214]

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

end PlLaw.Acts.DU_2001_906

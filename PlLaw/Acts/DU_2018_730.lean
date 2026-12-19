import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2018/730: Ustawa z dnia 26 stycznia 2018 r. - Przepisy wprowadzające ustawę o Straży Marszałkowskiej (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2026-10-11), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2018_730
open PlLaw

def act : Act where
  eli := "DU/2018/730"
  title := "Ustawa z dnia 26 stycznia 2018 r. - Przepisy wprowadzające ustawę o Straży Marszałkowskiej"
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 2", "art. 2", "art. 2 pkt 1", "art. 2 pkt 2", "art. 2 pkt 2 lit. a", "art. 2 pkt 2 lit. b", "art. 2 pkt 3", "art. 2 pkt 4", "art. 2 pkt 4 lit. a", "art. 2 pkt 4 lit. b", "art. 3", "art. 3 pkt 1", "art. 3 pkt 1 lit. a", "art. 3 pkt 1 lit. b", "art. 3 pkt 1 lit. c", "art. 3 pkt 1a", "art. 3 pkt 2", "art. 3 pkt 3", "art. 3 pkt 4", "art. 3 pkt 5", "art. 4", "art. 4 pkt 1", "art. 4 pkt 1 lit. a", "art. 4 pkt 1 lit. b", "art. 4 pkt 1 lit. c", "art. 4 pkt 2", "art. 4 pkt 2 lit. a", "art. 4 pkt 2 lit. b", "art. 4 pkt 3", "art. 4 pkt 4", "art. 4 pkt 5", "art. 4 pkt 6", "art. 5", "art. 6", "art. 6 pkt 1", "art. 6 pkt 2", "art. 6 pkt 3", "art. 6 pkt 4", "art. 6 pkt 5", "art. 6 pkt 6", "art. 6 pkt 7", "art. 7", "art. 8", "art. 8 pkt 1", "art. 8 pkt 2", "art. 8 pkt 3", "art. 8 pkt 4", "art. 9", "art. 9 pkt 1", "art. 9 pkt 2", "art. 9 pkt 3", "art. 9 pkt 4", "art. 9 pkt 4 lit. a", "art. 9 pkt 4 lit. b", "art. 9 pkt 5", "art. 9 pkt 5 lit. a", "art. 9 pkt 5 lit. b", "art. 9 pkt 6", "art. 9 pkt 7", "art. 9 pkt 8", "art. 9 pkt 8 lit. a", "art. 9 pkt 8 lit. b", "art. 9 pkt 9", "art. 9 pkt 10", "art. 9 pkt 10 lit. a", "art. 9 pkt 10 lit. b", "art. 9 pkt 11", "art. 9 pkt 12", "art. 9 pkt 12 lit. a", "art. 9 pkt 12 lit. b", "art. 9 pkt 13", "art. 9 pkt 14", "art. 9 pkt 15", "art. 9 pkt 16", "art. 9 pkt 17", "art. 9 pkt 18", "art. 9 pkt 19", "art. 9 pkt 20", "art. 10", "art. 10 pkt 1", "art. 10 pkt 2", "art. 11", "art. 12", "art. 13", "art. 13 pkt 1", "art. 13 pkt 2", "art. 13 pkt 3", "art. 14", "art. 14 pkt 1", "art. 14 pkt 2", "art. 14 pkt 3", "art. 14 pkt 4", "art. 14 pkt 5", "art. 14 pkt 6", "art. 14 pkt 7", "art. 15", "art. 15 pkt 1", "art. 15 pkt 2", "art. 16", "art. 16 pkt 1", "art. 16 pkt 2", "art. 16 pkt 3", "art. 17", "art. 18", "art. 19", "art. 19 pkt 1", "art. 19 pkt 2", "art. 19 pkt 3", "art. 19 pkt 4", "art. 19 pkt 5", "art. 20", "art. 21", "art. 21 pkt 1", "art. 21 pkt 2", "art. 21 pkt 3", "art. 21 pkt 4", "art. 21 pkt 5", "art. 21 pkt 6", "art. 22", "art. 23", "art. 23 pkt 1", "art. 23 pkt 2", "art. 24", "art. 24 pkt 1", "art. 24 pkt 2", "art. 24 pkt 2 lit. a", "art. 24 pkt 2 lit. b", "art. 25", "art. 26", "art. 27", "art. 27 pkt 1", "art. 27 pkt 2", "art. 27 pkt 3", "art. 28", "art. 28 pkt 1", "art. 28 pkt 2", "art. 29", "art. 30", "art. 31", "art. 32", "art. 32a", "art. 33", "art. 33 pkt 1", "art. 33 pkt 2", "art. 34", "art. 34 pkt 1", "art. 34 pkt 2", "art. 34 pkt 3", "art. 34 pkt 3 lit. a", "art. 34 pkt 3 lit. b", "art. 34 pkt 4", "art. 34 pkt 5", "art. 34 pkt 6", "art. 34 pkt 7", "art. 34 pkt 8", "art. 34 pkt 9", "art. 35", "art. 35 pkt 1", "art. 35 pkt 1 lit. a", "art. 35 pkt 1 lit. b", "art. 35 pkt 2", "art. 35 pkt 3", "art. 35 pkt 4", "art. 35 pkt 4 lit. a", "art. 35 pkt 4 lit. b", "art. 35 pkt 5", "art. 35 pkt 6", "art. 35 pkt 7", "art. 35 pkt 8", "art. 35 pkt 9", "art. 35 pkt 10", "art. 35 pkt 10 lit. a", "art. 35 pkt 10 lit. b", "art. 35 pkt 11", "art. 35 pkt 11 lit. a", "art. 35 pkt 11 lit. b", "art. 35 pkt 12", "art. 35 pkt 13", "art. 35 pkt 14", "art. 35 pkt 15", "art. 35 pkt 16", "art. 35 pkt 16 lit. a", "art. 35 pkt 16 lit. b", "art. 35 pkt 17", "art. 36", "art. 36 pkt 18", "art. 37", "art. 37 pkt 1", "art. 37 pkt 1 lit. a", "art. 37 pkt 1 lit. b", "art. 37 pkt 2", "art. 37 pkt 3", "art. 37 pkt 4", "art. 37 pkt 5", "art. 37 pkt 6", "art. 37 pkt 6 lit. a", "art. 37 pkt 6 lit. b", "art. 37 pkt 6 lit. c", "art. 37 pkt 7", "art. 37 pkt 8", "art. 37 pkt 9", "art. 37 pkt 10", "art. 37 pkt 11", "art. 37 pkt 12", "art. 37 pkt 13", "art. 37 pkt 14", "art. 38", "art. 38a", "art. 38b", "art. 39", "art. 39 ust. 1", "art. 39 ust. 1 pkt 1", "art. 39 ust. 1 pkt 2", "art. 39 ust. 2", "art. 39 ust. 3", "art. 39 ust. 4", "art. 39 ust. 5", "art. 40", "art. 40 ust. 1", "art. 40 ust. 2", "art. 40 ust. 2 pkt 1", "art. 40 ust. 2 pkt 2", "art. 40 ust. 3", "art. 41", "art. 41 ust. 1", "art. 41 ust. 2", "art. 41 ust. 3", "art. 41 ust. 4", "art. 42", "art. 43", "art. 43 pkt 1", "art. 43 pkt 2", "art. 43 pkt 3", "art. 44", "art. 45", "art. 45 ust. 1", "art. 45 ust. 2", "art. 46", "art. 46 pkt 1", "art. 46 pkt 2", "art. 46 pkt 3", "art. 46 pkt 4", "art. 47", "art. 47 pkt 1", "art. 47 pkt 2", "art. 47 pkt 3", "art. 47 pkt 4", "art. 47 pkt 5"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .art⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .lit⟩, ⟨7, .lit⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .lit⟩, ⟨11, .lit⟩, ⟨12, .art⟩, ⟨13, .pkt⟩, ⟨14, .lit⟩, ⟨15, .lit⟩, ⟨16, .lit⟩, ⟨17, .pkt⟩, ⟨18, .pkt⟩, ⟨19, .pkt⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .art⟩, ⟨23, .pkt⟩, ⟨24, .lit⟩, ⟨25, .lit⟩, ⟨26, .lit⟩, ⟨27, .pkt⟩, ⟨28, .lit⟩, ⟨29, .lit⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .pkt⟩, ⟨34, .art⟩, ⟨35, .art⟩, ⟨36, .pkt⟩, ⟨37, .pkt⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .pkt⟩, ⟨43, .art⟩, ⟨44, .art⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .pkt⟩, ⟨48, .pkt⟩, ⟨49, .art⟩, ⟨50, .pkt⟩, ⟨51, .pkt⟩, ⟨52, .pkt⟩, ⟨53, .pkt⟩, ⟨54, .lit⟩, ⟨55, .lit⟩, ⟨56, .pkt⟩, ⟨57, .lit⟩, ⟨58, .lit⟩, ⟨59, .pkt⟩, ⟨60, .pkt⟩, ⟨61, .pkt⟩, ⟨62, .lit⟩, ⟨63, .lit⟩, ⟨64, .pkt⟩, ⟨65, .pkt⟩, ⟨66, .lit⟩, ⟨67, .lit⟩, ⟨68, .pkt⟩, ⟨69, .pkt⟩, ⟨70, .lit⟩, ⟨71, .lit⟩, ⟨72, .pkt⟩, ⟨73, .pkt⟩, ⟨74, .pkt⟩, ⟨75, .pkt⟩, ⟨76, .pkt⟩, ⟨77, .pkt⟩, ⟨78, .pkt⟩, ⟨79, .pkt⟩, ⟨80, .art⟩, ⟨81, .pkt⟩, ⟨82, .pkt⟩, ⟨83, .art⟩, ⟨84, .art⟩, ⟨85, .art⟩, ⟨86, .pkt⟩, ⟨87, .pkt⟩, ⟨88, .pkt⟩, ⟨89, .art⟩, ⟨90, .pkt⟩, ⟨91, .pkt⟩, ⟨92, .pkt⟩, ⟨93, .pkt⟩, ⟨94, .pkt⟩, ⟨95, .pkt⟩, ⟨96, .pkt⟩, ⟨97, .art⟩, ⟨98, .pkt⟩, ⟨99, .pkt⟩, ⟨100, .art⟩, ⟨101, .pkt⟩, ⟨102, .pkt⟩, ⟨103, .pkt⟩, ⟨104, .art⟩, ⟨105, .art⟩, ⟨106, .art⟩, ⟨107, .pkt⟩, ⟨108, .pkt⟩, ⟨109, .pkt⟩, ⟨110, .pkt⟩, ⟨111, .pkt⟩, ⟨112, .art⟩, ⟨113, .art⟩, ⟨114, .pkt⟩, ⟨115, .pkt⟩, ⟨116, .pkt⟩, ⟨117, .pkt⟩, ⟨118, .pkt⟩, ⟨119, .pkt⟩, ⟨120, .art⟩, ⟨121, .art⟩, ⟨122, .pkt⟩, ⟨123, .pkt⟩, ⟨124, .art⟩, ⟨125, .pkt⟩, ⟨126, .pkt⟩, ⟨127, .lit⟩, ⟨128, .lit⟩, ⟨129, .art⟩, ⟨130, .art⟩, ⟨131, .art⟩, ⟨132, .pkt⟩, ⟨133, .pkt⟩, ⟨134, .pkt⟩, ⟨135, .art⟩, ⟨136, .pkt⟩, ⟨137, .pkt⟩, ⟨138, .art⟩, ⟨139, .art⟩, ⟨140, .art⟩, ⟨141, .art⟩, ⟨142, .art⟩, ⟨143, .art⟩, ⟨144, .pkt⟩, ⟨145, .pkt⟩, ⟨146, .art⟩, ⟨147, .pkt⟩, ⟨148, .pkt⟩, ⟨149, .pkt⟩, ⟨150, .lit⟩, ⟨151, .lit⟩, ⟨152, .pkt⟩, ⟨153, .pkt⟩, ⟨154, .pkt⟩, ⟨155, .pkt⟩, ⟨156, .pkt⟩, ⟨157, .pkt⟩, ⟨158, .art⟩, ⟨159, .pkt⟩, ⟨160, .lit⟩, ⟨161, .lit⟩, ⟨162, .pkt⟩, ⟨163, .pkt⟩, ⟨164, .pkt⟩, ⟨165, .lit⟩, ⟨166, .lit⟩, ⟨167, .pkt⟩, ⟨168, .pkt⟩, ⟨169, .pkt⟩, ⟨170, .pkt⟩, ⟨171, .pkt⟩, ⟨172, .pkt⟩, ⟨173, .lit⟩, ⟨174, .lit⟩, ⟨175, .pkt⟩, ⟨176, .lit⟩, ⟨177, .lit⟩, ⟨178, .pkt⟩, ⟨179, .pkt⟩, ⟨180, .pkt⟩, ⟨181, .pkt⟩, ⟨182, .pkt⟩, ⟨183, .lit⟩, ⟨184, .lit⟩, ⟨185, .pkt⟩, ⟨186, .art⟩, ⟨187, .pkt⟩, ⟨188, .art⟩, ⟨189, .pkt⟩, ⟨190, .lit⟩, ⟨191, .lit⟩, ⟨192, .pkt⟩, ⟨193, .pkt⟩, ⟨194, .pkt⟩, ⟨195, .pkt⟩, ⟨196, .pkt⟩, ⟨197, .lit⟩, ⟨198, .lit⟩, ⟨199, .lit⟩, ⟨200, .pkt⟩, ⟨201, .pkt⟩, ⟨202, .pkt⟩, ⟨203, .pkt⟩, ⟨204, .pkt⟩, ⟨205, .pkt⟩, ⟨206, .pkt⟩, ⟨207, .pkt⟩, ⟨208, .art⟩, ⟨209, .art⟩, ⟨210, .art⟩, ⟨211, .art⟩, ⟨212, .ust⟩, ⟨213, .pkt⟩, ⟨214, .pkt⟩, ⟨215, .ust⟩, ⟨216, .ust⟩, ⟨217, .ust⟩, ⟨218, .ust⟩, ⟨219, .art⟩, ⟨220, .ust⟩, ⟨221, .ust⟩, ⟨222, .pkt⟩, ⟨223, .pkt⟩, ⟨224, .ust⟩, ⟨225, .art⟩, ⟨226, .ust⟩, ⟨227, .ust⟩, ⟨228, .ust⟩, ⟨229, .ust⟩, ⟨230, .art⟩, ⟨231, .art⟩, ⟨232, .pkt⟩, ⟨233, .pkt⟩, ⟨234, .pkt⟩, ⟨235, .art⟩, ⟨236, .art⟩, ⟨237, .ust⟩, ⟨238, .ust⟩, ⟨239, .art⟩, ⟨240, .pkt⟩, ⟨241, .pkt⟩, ⟨242, .pkt⟩, ⟨243, .pkt⟩, ⟨244, .art⟩, ⟨245, .pkt⟩, ⟨246, .pkt⟩, ⟨247, .pkt⟩, ⟨248, .pkt⟩, ⟨249, .pkt⟩]
  refs := [⟨240, 12⟩, ⟨245, 17⟩, ⟨245, 30⟩, ⟨241, 35⟩, ⟨245, 37⟩, ⟨242, 146⟩, ⟨243, 158⟩, ⟨243, 158⟩, ⟨246, 208⟩, ⟨246, 211⟩, ⟨226, 213⟩, ⟨220, 214⟩, ⟨230, 214⟩]
  repealed := [58, 68]
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214, 215, 216, 217, 218, 219, 220, 221, 222, 223, 224, 225, 226, 227, 228, 229, 230, 231, 232, 233, 234, 235, 236, 237, 238, 239, 240, 241, 242, 243, 244, 245, 246, 247, 248, 249]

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

end PlLaw.Acts.DU_2018_730

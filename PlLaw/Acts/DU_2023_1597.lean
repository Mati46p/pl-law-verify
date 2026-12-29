import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2023/1597: Ustawa z dnia 13 lipca 2023 r. o ułatwieniach w przygotowaniu i realizacji inwestycji w zakresie biogazowni rolniczych, a także ich funkcjonowaniu (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (pdf_u, wersja 2026-12-19), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2023_1597
open PlLaw

def act : Act where
  eli := "DU/2023/1597"
  title := "Ustawa z dnia 13 lipca 2023 r. o ułatwieniach w przygotowaniu i realizacji inwestycji w zakresie biogazowni rolniczych, a także ich funkcjonowaniu"
  addrs := #["art. 1", "art. 1 ust. 1", "art. 1 ust. 2", "art. 1 ust. 2 pkt 1", "art. 1 ust. 2 pkt 2", "art. 1 ust. 2 pkt 3", "art. 1 ust. 2 pkt 4", "art. 1 ust. 2 pkt 4 lit. a", "art. 1 ust. 2 pkt 4 lit. b", "art. 1 ust. 2 pkt 4 lit. c", "art. 1 ust. 2 pkt 5", "art. 1 ust. 2 pkt 6", "art. 2", "art. 2 pkt 1", "art. 2 pkt 2", "art. 2 pkt 3", "art. 3", "art. 3 ust. 1", "art. 3 ust. 1 pkt 1", "art. 3 ust. 1 pkt 2", "art. 3 ust. 1 pkt 3", "art. 3 ust. 1 pkt 4", "art. 3 ust. 1 pkt 5", "art. 3 ust. 1 pkt 6", "art. 3 ust. 1 pkt 7", "art. 3 ust. 1 pkt 8", "art. 3 ust. 1 pkt 9", "art. 3 ust. 2", "art. 4", "art. 4 ust. 1", "art. 4 ust. 1 pkt 1", "art. 4 ust. 1 pkt 1 lit. a", "art. 4 ust. 1 pkt 1 lit. b", "art. 4 ust. 1 pkt 2", "art. 4 ust. 1 pkt 2 lit. a", "art. 4 ust. 1 pkt 2 lit. b", "art. 4 ust. 1 pkt 2 lit. c", "art. 4 ust. 1 pkt 2 lit. d", "art. 4 ust. 1 pkt 3", "art. 4 ust. 1 pkt 3 lit. a", "art. 4 ust. 1 pkt 3 lit. b", "art. 4 ust. 1 pkt 3 lit. c", "art. 4 ust. 1 pkt 3 lit. d", "art. 4 ust. 2", "art. 4 ust. 3", "art. 4 ust. 3 pkt 1", "art. 4 ust. 3 pkt 2", "art. 5", "art. 5 ust. 1", "art. 5 ust. 1 pkt 1", "art. 5 ust. 1 pkt 2", "art. 5 ust. 2", "art. 5 ust. 3", "art. 5 ust. 4", "art. 6", "art. 6 ust. 1", "art. 6 ust. 1 pkt 1", "art. 6 ust. 1 pkt 2", "art. 6 ust. 1 pkt 3", "art. 6 ust. 2", "art. 6 ust. 3", "art. 6 ust. 3 pkt 1", "art. 6 ust. 3 pkt 2", "art. 6 ust. 3 pkt 3", "art. 6 ust. 3 pkt 4", "art. 7", "art. 7 ust. 1", "art. 7 ust. 2", "art. 7 ust. 2 pkt 1", "art. 7 ust. 2 pkt 2", "art. 7 ust. 2 pkt 3", "art. 7 ust. 3", "art. 7 ust. 3 pkt 1", "art. 7 ust. 3 pkt 2", "art. 7 ust. 4", "art. 7 ust. 5", "art. 8", "art. 8 ust. 1", "art. 8 ust. 2", "art. 8 ust. 3", "art. 9", "art. 10", "art. 11", "art. 12", "art. 13", "art. 14", "art. 15", "art. 16", "art. 17", "art. 18", "art. 18 pkt 1", "art. 18 pkt 2", "art. 18 pkt 3", "art. 18 pkt 4", "art. 18 pkt 5", "art. 18 pkt 6", "art. 18 pkt 7", "art. 18 pkt 8", "art. 18 pkt 9", "art. 18 pkt 10", "art. 18 pkt 11", "art. 18 pkt 12", "art. 18 pkt 13", "art. 19", "art. 19 ust. 1", "art. 19 ust. 2", "art. 19 ust. 3", "art. 19 ust. 4", "art. 19 ust. 5", "art. 20", "art. 20 ust. 1", "art. 20 ust. 2", "art. 20 ust. 3", "art. 20 ust. 4", "art. 20 ust. 5", "art. 20 ust. 6", "art. 20 ust. 6 pkt 1", "art. 20 ust. 6 pkt 1 lit. a", "art. 20 ust. 6 pkt 1 lit. b", "art. 20 ust. 6 pkt 2", "art. 20 ust. 6 pkt 3", "art. 20 ust. 6 pkt 3 lit. a", "art. 20 ust. 6 pkt 3 lit. b", "art. 20 ust. 6 pkt 3 lit. c", "art. 20 ust. 6 pkt 3 lit. d", "art. 20 ust. 6 pkt 4", "art. 20 ust. 6 pkt 5", "art. 20 ust. 6 pkt 6", "art. 20 ust. 6 pkt 6 lit. a", "art. 20 ust. 6 pkt 6 lit. b", "art. 20 ust. 6 pkt 6 lit. c", "art. 20 ust. 6 pkt 7", "art. 20 ust. 6 pkt 8", "art. 20 ust. 6 pkt 9", "art. 20 ust. 7", "art. 20 ust. 7 pkt 1", "art. 20 ust. 7 pkt 2", "art. 20 ust. 7 pkt 3", "art. 20 ust. 7 pkt 4", "art. 20 ust. 8", "art. 20 ust. 9", "art. 20 ust. 10", "art. 20 ust. 11", "art. 20 ust. 12", "art. 20 ust. 12 pkt 1", "art. 20 ust. 12 pkt 2", "art. 20 ust. 12 pkt 3", "art. 20 ust. 12 pkt 4", "art. 20 ust. 12 pkt 5", "art. 20 ust. 12 pkt 6", "art. 20 ust. 12 pkt 7", "art. 20 ust. 12 pkt 8", "art. 20 ust. 12 pkt 9", "art. 20 ust. 12 pkt 10", "art. 20 ust. 12 pkt 11", "art. 20 ust. 12 pkt 12", "art. 20 ust. 12 pkt 13", "art. 20 ust. 12 pkt 14", "art. 20 ust. 12 pkt 15", "art. 20 ust. 12 pkt 16", "art. 20 ust. 12 pkt 17", "art. 20 ust. 12 pkt 18", "art. 20 ust. 12 pkt 19", "art. 20 ust. 12 pkt 20", "art. 20 ust. 12 pkt 21", "art. 20 ust. 12 pkt 22", "art. 20 ust. 13", "art. 20 ust. 14", "art. 20 ust. 14 pkt 1", "art. 20 ust. 14 pkt 2", "art. 20 ust. 14 pkt 3", "art. 20 ust. 15", "art. 20 ust. 16", "art. 20 ust. 17", "art. 20 ust. 18", "art. 20 ust. 19", "art. 21", "art. 21 ust. 1", "art. 21 ust. 1 pkt 1", "art. 21 ust. 1 pkt 2", "art. 21 ust. 1 pkt 3", "art. 21 ust. 1 pkt 3 lit. a", "art. 21 ust. 1 pkt 3 lit. b", "art. 21 ust. 1 pkt 3 lit. c", "art. 21 ust. 1 pkt 3 lit. d", "art. 21 ust. 1 pkt 4", "art. 21 ust. 1 pkt 5", "art. 21 ust. 1 pkt 5 lit. a", "art. 21 ust. 1 pkt 5 lit. b", "art. 21 ust. 1 pkt 5 lit. c", "art. 21 ust. 1 pkt 6", "art. 21 ust. 1 pkt 7", "art. 21 ust. 2", "art. 21 ust. 3", "art. 22", "art. 22 ust. 1", "art. 22 ust. 2", "art. 22 ust. 3", "art. 22 ust. 4", "art. 22 ust. 5", "art. 22 ust. 6", "art. 23", "art. 23 pkt 1", "art. 23 pkt 2", "art. 23 pkt 3", "art. 23 pkt 4", "art. 24", "art. 24 ust. 1", "art. 24 ust. 2", "art. 25", "art. 25 ust. 1", "art. 25 ust. 2", "art. 25 ust. 3", "art. 25 ust. 3 pkt 1", "art. 25 ust. 3 pkt 1 lit. a", "art. 25 ust. 3 pkt 1 lit. b", "art. 25 ust. 3 pkt 2", "art. 25 ust. 4", "art. 25 ust. 5", "art. 26", "art. 27", "art. 28", "art. 29", "art. 30"]
  units := [⟨0, .art⟩, ⟨1, .ust⟩, ⟨2, .ust⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .lit⟩, ⟨8, .lit⟩, ⟨9, .lit⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .art⟩, ⟨13, .pkt⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .art⟩, ⟨17, .ust⟩, ⟨18, .pkt⟩, ⟨19, .pkt⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .ust⟩, ⟨28, .art⟩, ⟨29, .ust⟩, ⟨30, .pkt⟩, ⟨31, .lit⟩, ⟨32, .lit⟩, ⟨33, .pkt⟩, ⟨34, .lit⟩, ⟨35, .lit⟩, ⟨36, .lit⟩, ⟨37, .lit⟩, ⟨38, .pkt⟩, ⟨39, .lit⟩, ⟨40, .lit⟩, ⟨41, .lit⟩, ⟨42, .lit⟩, ⟨43, .ust⟩, ⟨44, .ust⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .art⟩, ⟨48, .ust⟩, ⟨49, .pkt⟩, ⟨50, .pkt⟩, ⟨51, .ust⟩, ⟨52, .ust⟩, ⟨53, .ust⟩, ⟨54, .art⟩, ⟨55, .ust⟩, ⟨56, .pkt⟩, ⟨57, .pkt⟩, ⟨58, .pkt⟩, ⟨59, .ust⟩, ⟨60, .ust⟩, ⟨61, .pkt⟩, ⟨62, .pkt⟩, ⟨63, .pkt⟩, ⟨64, .pkt⟩, ⟨65, .art⟩, ⟨66, .ust⟩, ⟨67, .ust⟩, ⟨68, .pkt⟩, ⟨69, .pkt⟩, ⟨70, .pkt⟩, ⟨71, .ust⟩, ⟨72, .pkt⟩, ⟨73, .pkt⟩, ⟨74, .ust⟩, ⟨75, .ust⟩, ⟨76, .art⟩, ⟨77, .ust⟩, ⟨78, .ust⟩, ⟨79, .ust⟩, ⟨80, .art⟩, ⟨81, .art⟩, ⟨82, .art⟩, ⟨83, .art⟩, ⟨84, .art⟩, ⟨85, .art⟩, ⟨86, .art⟩, ⟨87, .art⟩, ⟨88, .art⟩, ⟨89, .art⟩, ⟨90, .pkt⟩, ⟨91, .pkt⟩, ⟨92, .pkt⟩, ⟨93, .pkt⟩, ⟨94, .pkt⟩, ⟨95, .pkt⟩, ⟨96, .pkt⟩, ⟨97, .pkt⟩, ⟨98, .pkt⟩, ⟨99, .pkt⟩, ⟨100, .pkt⟩, ⟨101, .pkt⟩, ⟨102, .pkt⟩, ⟨103, .art⟩, ⟨104, .ust⟩, ⟨105, .ust⟩, ⟨106, .ust⟩, ⟨107, .ust⟩, ⟨108, .ust⟩, ⟨109, .art⟩, ⟨110, .ust⟩, ⟨111, .ust⟩, ⟨112, .ust⟩, ⟨113, .ust⟩, ⟨114, .ust⟩, ⟨115, .ust⟩, ⟨116, .pkt⟩, ⟨117, .lit⟩, ⟨118, .lit⟩, ⟨119, .pkt⟩, ⟨120, .pkt⟩, ⟨121, .lit⟩, ⟨122, .lit⟩, ⟨123, .lit⟩, ⟨124, .lit⟩, ⟨125, .pkt⟩, ⟨126, .pkt⟩, ⟨127, .pkt⟩, ⟨128, .lit⟩, ⟨129, .lit⟩, ⟨130, .lit⟩, ⟨131, .pkt⟩, ⟨132, .pkt⟩, ⟨133, .pkt⟩, ⟨134, .ust⟩, ⟨135, .pkt⟩, ⟨136, .pkt⟩, ⟨137, .pkt⟩, ⟨138, .pkt⟩, ⟨139, .ust⟩, ⟨140, .ust⟩, ⟨141, .ust⟩, ⟨142, .ust⟩, ⟨143, .ust⟩, ⟨144, .pkt⟩, ⟨145, .pkt⟩, ⟨146, .pkt⟩, ⟨147, .pkt⟩, ⟨148, .pkt⟩, ⟨149, .pkt⟩, ⟨150, .pkt⟩, ⟨151, .pkt⟩, ⟨152, .pkt⟩, ⟨153, .pkt⟩, ⟨154, .pkt⟩, ⟨155, .pkt⟩, ⟨156, .pkt⟩, ⟨157, .pkt⟩, ⟨158, .pkt⟩, ⟨159, .pkt⟩, ⟨160, .pkt⟩, ⟨161, .pkt⟩, ⟨162, .pkt⟩, ⟨163, .pkt⟩, ⟨164, .pkt⟩, ⟨165, .pkt⟩, ⟨166, .ust⟩, ⟨167, .ust⟩, ⟨168, .pkt⟩, ⟨169, .pkt⟩, ⟨170, .pkt⟩, ⟨171, .ust⟩, ⟨172, .ust⟩, ⟨173, .ust⟩, ⟨174, .ust⟩, ⟨175, .ust⟩, ⟨176, .art⟩, ⟨177, .ust⟩, ⟨178, .pkt⟩, ⟨179, .pkt⟩, ⟨180, .pkt⟩, ⟨181, .lit⟩, ⟨182, .lit⟩, ⟨183, .lit⟩, ⟨184, .lit⟩, ⟨185, .pkt⟩, ⟨186, .pkt⟩, ⟨187, .lit⟩, ⟨188, .lit⟩, ⟨189, .lit⟩, ⟨190, .pkt⟩, ⟨191, .pkt⟩, ⟨192, .ust⟩, ⟨193, .ust⟩, ⟨194, .art⟩, ⟨195, .ust⟩, ⟨196, .ust⟩, ⟨197, .ust⟩, ⟨198, .ust⟩, ⟨199, .ust⟩, ⟨200, .ust⟩, ⟨201, .art⟩, ⟨202, .pkt⟩, ⟨203, .pkt⟩, ⟨204, .pkt⟩, ⟨205, .pkt⟩, ⟨206, .art⟩, ⟨207, .ust⟩, ⟨208, .ust⟩, ⟨209, .art⟩, ⟨210, .ust⟩, ⟨211, .ust⟩, ⟨212, .ust⟩, ⟨213, .pkt⟩, ⟨214, .lit⟩, ⟨215, .lit⟩, ⟨216, .pkt⟩, ⟨217, .ust⟩, ⟨218, .ust⟩, ⟨219, .art⟩, ⟨220, .art⟩, ⟨221, .art⟩, ⟨222, .art⟩, ⟨223, .art⟩]
  refs := [⟨49, 17⟩, ⟨52, 17⟩, ⟨53, 17⟩, ⟨53, 17⟩, ⟨71, 17⟩, ⟨77, 17⟩, ⟨104, 17⟩, ⟨135, 17⟩, ⟨31, 21⟩, ⟨55, 21⟩, ⟨60, 21⟩, ⟨70, 26⟩, ⟨52, 29⟩, ⟨53, 29⟩, ⟨55, 29⟩, ⟨60, 29⟩, ⟨71, 29⟩, ⟨207, 29⟩, ⟨208, 29⟩, ⟨210, 29⟩, ⟨220, 29⟩, ⟨207, 50⟩, ⟨210, 50⟩, ⟨77, 72⟩, ⟨207, 80⟩, ⟨208, 80⟩, ⟨210, 81⟩, ⟨219, 84⟩, ⟨222, 86⟩, ⟨222, 86⟩, ⟨137, 89⟩, ⟨201, 89⟩, ⟨201, 103⟩, ⟨110, 107⟩, ⟨111, 107⟩, ⟨113, 107⟩, ⟨113, 107⟩, ⟨114, 107⟩, ⟨172, 107⟩, ⟨173, 107⟩, ⟨174, 107⟩, ⟨175, 107⟩, ⟨177, 107⟩, ⟨192, 107⟩, ⟨193, 107⟩, ⟨195, 107⟩, ⟨196, 107⟩, ⟨197, 107⟩, ⟨198, 107⟩, ⟨198, 107⟩, ⟨199, 107⟩, ⟨200, 107⟩, ⟨201, 109⟩, ⟨201, 176⟩, ⟨201, 194⟩]
  repealed := []
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214, 215, 216, 217, 218, 219, 220, 221, 222, 223]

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

end PlLaw.Acts.DU_2023_1597

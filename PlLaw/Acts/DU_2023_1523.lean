import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2023/1523: Ustawa z dnia 28 lipca 2023 r. o delegowaniu kierowców w transporcie drogowym (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2025-06-11), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2023_1523
open PlLaw

def act : Act where
  eli := "DU/2023/1523"
  title := "Ustawa z dnia 28 lipca 2023 r. o delegowaniu kierowców w transporcie drogowym"
  addrs := #["art. 1", "art. 1 ust. 1", "art. 1 ust. 1 pkt 1", "art. 1 ust. 1 pkt 2", "art. 1 ust. 1 pkt 3", "art. 1 ust. 1 pkt 4", "art. 1 ust. 1 pkt 5", "art. 1 ust. 1 pkt 6", "art. 1 ust. 2", "art. 2", "art. 2 ust. 1", "art. 2 ust. 1 pkt 1", "art. 2 ust. 1 pkt 1 lit. a", "art. 2 ust. 1 pkt 1 lit. b", "art. 2 ust. 1 pkt 1 lit. c", "art. 2 ust. 1 pkt 2", "art. 2 ust. 1 pkt 2 lit. a", "art. 2 ust. 1 pkt 2 lit. b", "art. 2 ust. 1 pkt 2 lit. c", "art. 2 ust. 2", "art. 2 ust. 3", "art. 3", "art. 3 pkt 1", "art. 3 pkt 2", "art. 3 pkt 3", "art. 3 pkt 4", "art. 3 pkt 5", "art. 3 pkt 6", "art. 3 pkt 7", "art. 3 pkt 8", "art. 3 pkt 9", "art. 3 pkt 10", "art. 3 pkt 11", "art. 3 pkt 12", "art. 3 pkt 13", "art. 3 pkt 13 lit. a", "art. 3 pkt 13 lit. b", "art. 3 pkt 13 lit. c", "art. 3 pkt 14", "art. 3 pkt 15", "art. 3 pkt 16", "art. 3 pkt 17", "art. 4", "art. 4 ust. 1", "art. 4 ust. 1 pkt 1", "art. 4 ust. 1 pkt 2", "art. 4 ust. 1 pkt 3", "art. 4 ust. 1 pkt 4", "art. 4 ust. 1 pkt 5", "art. 4 ust. 1 pkt 6", "art. 4 ust. 2", "art. 4 ust. 3", "art. 5", "art. 5 ust. 1", "art. 5 ust. 2", "art. 6", "art. 7", "art. 7 ust. 1", "art. 7 ust. 2", "art. 8", "art. 8 ust. 1", "art. 8 ust. 2", "art. 9", "art. 9 ust. 1", "art. 9 ust. 2", "art. 9 ust. 2 pkt 1", "art. 9 ust. 2 pkt 2", "art. 9 ust. 2 pkt 3", "art. 9 ust. 2 pkt 4", "art. 9 ust. 2 pkt 5", "art. 9 ust. 2 pkt 6", "art. 9 ust. 2 pkt 7", "art. 9 ust. 3", "art. 9 ust. 3 pkt 1", "art. 9 ust. 3 pkt 2", "art. 9 ust. 3 pkt 3", "art. 9 ust. 4", "art. 9 ust. 5", "art. 10", "art. 11", "art. 12", "art. 12 ust. 1", "art. 12 ust. 1 pkt 1", "art. 12 ust. 1 pkt 2", "art. 12 ust. 2", "art. 12 ust. 2 pkt 1", "art. 12 ust. 2 pkt 2", "art. 12 ust. 2 pkt 3", "art. 12 ust. 3", "art. 12 ust. 3 pkt 1", "art. 12 ust. 3 pkt 2", "art. 12 ust. 3 pkt 3", "art. 12 ust. 3 pkt 4", "art. 12 ust. 3 pkt 5", "art. 12 ust. 3 pkt 6", "art. 12 ust. 3 pkt 7", "art. 12 ust. 4", "art. 12 ust. 4 pkt 1", "art. 12 ust. 4 pkt 2", "art. 12 ust. 4 pkt 3", "art. 12 ust. 4 pkt 4", "art. 12 ust. 4 pkt 5", "art. 12 ust. 5", "art. 12 ust. 6", "art. 12 ust. 7", "art. 13", "art. 14", "art. 15", "art. 15 ust. 1", "art. 15 ust. 2", "art. 15 ust. 3", "art. 16", "art. 17", "art. 17 ust. 1", "art. 17 ust. 1 pkt 1", "art. 17 ust. 1 pkt 1 lit. a", "art. 17 ust. 1 pkt 1 lit. b", "art. 17 ust. 1 pkt 1 lit. c", "art. 17 ust. 1 pkt 2", "art. 17 ust. 2", "art. 17 ust. 3", "art. 17 ust. 4", "art. 17 ust. 5", "art. 18", "art. 19", "art. 19 ust. 1", "art. 19 ust. 1 pkt 1", "art. 19 ust. 1 pkt 2", "art. 19 ust. 1 pkt 3", "art. 19 ust. 1 pkt 4", "art. 19 ust. 1 pkt 5", "art. 19 ust. 1 pkt 6", "art. 19 ust. 2", "art. 19 ust. 3", "art. 20", "art. 20 ust. 1", "art. 20 ust. 1 pkt 1", "art. 20 ust. 1 pkt 2", "art. 20 ust. 2", "art. 21", "art. 22", "art. 22 ust. 1", "art. 22 ust. 2", "art. 22 ust. 3", "art. 22 ust. 4", "art. 23", "art. 23 ust. 1", "art. 23 ust. 1 pkt 1", "art. 23 ust. 1 pkt 2", "art. 23 ust. 2", "art. 23 ust. 3", "art. 23 ust. 4", "art. 23 ust. 5", "art. 23 ust. 6", "art. 24", "art. 25", "art. 25 ust. 1", "art. 25 ust. 2", "art. 25 ust. 2 pkt 1", "art. 25 ust. 2 pkt 2", "art. 25 ust. 3", "art. 25 ust. 4", "art. 25 ust. 5", "art. 25 ust. 5 pkt 1", "art. 25 ust. 5 pkt 2", "art. 25 ust. 6", "art. 25 ust. 7", "art. 25 ust. 8", "art. 25 ust. 9", "art. 25 ust. 10", "art. 26", "art. 26 ust. 1", "art. 26 ust. 2", "art. 27", "art. 27 ust. 1", "art. 27 ust. 1 pkt 1", "art. 27 ust. 1 pkt 2", "art. 27 ust. 1 pkt 3", "art. 27 ust. 2", "art. 27 ust. 3", "art. 27 ust. 3 pkt 1", "art. 27 ust. 3 pkt 2", "art. 27 ust. 4", "art. 27 ust. 5", "art. 28", "art. 29", "art. 29 ust. 1", "art. 29 ust. 2", "art. 29 ust. 3", "art. 29 ust. 3 pkt 1", "art. 29 ust. 3 pkt 2", "art. 29 ust. 3 pkt 3", "art. 29 ust. 3 pkt 4", "art. 29 ust. 3 pkt 5", "art. 29 ust. 3 pkt 6", "art. 29 ust. 4", "art. 29 ust. 4 pkt 1", "art. 29 ust. 4 pkt 2", "art. 29 ust. 5", "art. 29 ust. 6", "art. 29 ust. 7", "art. 29 ust. 8", "art. 29 ust. 9", "art. 29 ust. 10", "art. 29 ust. 11", "art. 30", "art. 30 ust. 1", "art. 30 ust. 2", "art. 30 ust. 3", "art. 30 ust. 4", "art. 30 ust. 5", "art. 31", "art. 32", "art. 32 ust. 1", "art. 32 ust. 2", "art. 32 ust. 3", "art. 32 ust. 4", "art. 32 ust. 5", "art. 33", "art. 33 ust. 1", "art. 33 ust. 2", "art. 33 ust. 3", "art. 33 ust. 4", "art. 33 ust. 5", "art. 33 ust. 6", "art. 34", "art. 34 ust. 1", "art. 34 ust. 1 pkt 1", "art. 34 ust. 1 pkt 2", "art. 34 ust. 2", "art. 34 ust. 3", "art. 34 ust. 4", "art. 35", "art. 35 ust. 1", "art. 35 ust. 2", "art. 35 ust. 3", "art. 35 ust. 4", "art. 36", "art. 45", "art. 46", "art. 47", "art. 48", "art. 48a", "art. 48a pkt 8", "art. 49", "art. 49 pkt 1", "art. 49 pkt 2", "art. 49 pkt 3", "art. 49 pkt 4", "art. 49 pkt 5", "art. 49 pkt 6", "art. 49 pkt 7", "art. 49 pkt 8", "art. 49 pkt 9", "art. 49 pkt 10", "art. 38"]
  units := [⟨0, .art⟩, ⟨1, .ust⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .ust⟩, ⟨9, .art⟩, ⟨10, .ust⟩, ⟨11, .pkt⟩, ⟨12, .lit⟩, ⟨13, .lit⟩, ⟨14, .lit⟩, ⟨15, .pkt⟩, ⟨16, .lit⟩, ⟨17, .lit⟩, ⟨18, .lit⟩, ⟨19, .ust⟩, ⟨20, .ust⟩, ⟨21, .art⟩, ⟨22, .pkt⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .pkt⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .pkt⟩, ⟨34, .pkt⟩, ⟨35, .lit⟩, ⟨36, .lit⟩, ⟨37, .lit⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .art⟩, ⟨43, .ust⟩, ⟨44, .pkt⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .pkt⟩, ⟨48, .pkt⟩, ⟨49, .pkt⟩, ⟨50, .ust⟩, ⟨51, .ust⟩, ⟨52, .art⟩, ⟨53, .ust⟩, ⟨54, .ust⟩, ⟨55, .art⟩, ⟨56, .art⟩, ⟨57, .ust⟩, ⟨58, .ust⟩, ⟨59, .art⟩, ⟨60, .ust⟩, ⟨61, .ust⟩, ⟨62, .art⟩, ⟨63, .ust⟩, ⟨64, .ust⟩, ⟨65, .pkt⟩, ⟨66, .pkt⟩, ⟨67, .pkt⟩, ⟨68, .pkt⟩, ⟨69, .pkt⟩, ⟨70, .pkt⟩, ⟨71, .pkt⟩, ⟨72, .ust⟩, ⟨73, .pkt⟩, ⟨74, .pkt⟩, ⟨75, .pkt⟩, ⟨76, .ust⟩, ⟨77, .ust⟩, ⟨78, .art⟩, ⟨79, .art⟩, ⟨80, .art⟩, ⟨81, .ust⟩, ⟨82, .pkt⟩, ⟨83, .pkt⟩, ⟨84, .ust⟩, ⟨85, .pkt⟩, ⟨86, .pkt⟩, ⟨87, .pkt⟩, ⟨88, .ust⟩, ⟨89, .pkt⟩, ⟨90, .pkt⟩, ⟨91, .pkt⟩, ⟨92, .pkt⟩, ⟨93, .pkt⟩, ⟨94, .pkt⟩, ⟨95, .pkt⟩, ⟨96, .ust⟩, ⟨97, .pkt⟩, ⟨98, .pkt⟩, ⟨99, .pkt⟩, ⟨100, .pkt⟩, ⟨101, .pkt⟩, ⟨102, .ust⟩, ⟨103, .ust⟩, ⟨104, .ust⟩, ⟨105, .art⟩, ⟨106, .art⟩, ⟨107, .art⟩, ⟨108, .ust⟩, ⟨109, .ust⟩, ⟨110, .ust⟩, ⟨111, .art⟩, ⟨112, .art⟩, ⟨113, .ust⟩, ⟨114, .pkt⟩, ⟨115, .lit⟩, ⟨116, .lit⟩, ⟨117, .lit⟩, ⟨118, .pkt⟩, ⟨119, .ust⟩, ⟨120, .ust⟩, ⟨121, .ust⟩, ⟨122, .ust⟩, ⟨123, .art⟩, ⟨124, .art⟩, ⟨125, .ust⟩, ⟨126, .pkt⟩, ⟨127, .pkt⟩, ⟨128, .pkt⟩, ⟨129, .pkt⟩, ⟨130, .pkt⟩, ⟨131, .pkt⟩, ⟨132, .ust⟩, ⟨133, .ust⟩, ⟨134, .art⟩, ⟨135, .ust⟩, ⟨136, .pkt⟩, ⟨137, .pkt⟩, ⟨138, .ust⟩, ⟨139, .art⟩, ⟨140, .art⟩, ⟨141, .ust⟩, ⟨142, .ust⟩, ⟨143, .ust⟩, ⟨144, .ust⟩, ⟨145, .art⟩, ⟨146, .ust⟩, ⟨147, .pkt⟩, ⟨148, .pkt⟩, ⟨149, .ust⟩, ⟨150, .ust⟩, ⟨151, .ust⟩, ⟨152, .ust⟩, ⟨153, .ust⟩, ⟨154, .art⟩, ⟨155, .art⟩, ⟨156, .ust⟩, ⟨157, .ust⟩, ⟨158, .pkt⟩, ⟨159, .pkt⟩, ⟨160, .ust⟩, ⟨161, .ust⟩, ⟨162, .ust⟩, ⟨163, .pkt⟩, ⟨164, .pkt⟩, ⟨165, .ust⟩, ⟨166, .ust⟩, ⟨167, .ust⟩, ⟨168, .ust⟩, ⟨169, .ust⟩, ⟨170, .art⟩, ⟨171, .ust⟩, ⟨172, .ust⟩, ⟨173, .art⟩, ⟨174, .ust⟩, ⟨175, .pkt⟩, ⟨176, .pkt⟩, ⟨177, .pkt⟩, ⟨178, .ust⟩, ⟨179, .ust⟩, ⟨180, .pkt⟩, ⟨181, .pkt⟩, ⟨182, .ust⟩, ⟨183, .ust⟩, ⟨184, .art⟩, ⟨185, .art⟩, ⟨186, .ust⟩, ⟨187, .ust⟩, ⟨188, .ust⟩, ⟨189, .pkt⟩, ⟨190, .pkt⟩, ⟨191, .pkt⟩, ⟨192, .pkt⟩, ⟨193, .pkt⟩, ⟨194, .pkt⟩, ⟨195, .ust⟩, ⟨196, .pkt⟩, ⟨197, .pkt⟩, ⟨198, .ust⟩, ⟨199, .ust⟩, ⟨200, .ust⟩, ⟨201, .ust⟩, ⟨202, .ust⟩, ⟨203, .ust⟩, ⟨204, .ust⟩, ⟨205, .art⟩, ⟨206, .ust⟩, ⟨207, .ust⟩, ⟨208, .ust⟩, ⟨209, .ust⟩, ⟨210, .ust⟩, ⟨211, .art⟩, ⟨212, .art⟩, ⟨213, .ust⟩, ⟨214, .ust⟩, ⟨215, .ust⟩, ⟨216, .ust⟩, ⟨217, .ust⟩, ⟨218, .art⟩, ⟨219, .ust⟩, ⟨220, .ust⟩, ⟨221, .ust⟩, ⟨222, .ust⟩, ⟨223, .ust⟩, ⟨224, .ust⟩, ⟨225, .art⟩, ⟨226, .ust⟩, ⟨227, .pkt⟩, ⟨228, .pkt⟩, ⟨229, .ust⟩, ⟨230, .ust⟩, ⟨231, .ust⟩, ⟨232, .art⟩, ⟨233, .ust⟩, ⟨234, .ust⟩, ⟨235, .ust⟩, ⟨236, .ust⟩, ⟨237, .art⟩, ⟨238, .art⟩, ⟨239, .art⟩, ⟨240, .art⟩, ⟨241, .art⟩, ⟨242, .art⟩, ⟨243, .pkt⟩, ⟨244, .art⟩, ⟨245, .pkt⟩, ⟨246, .pkt⟩, ⟨247, .pkt⟩, ⟨248, .pkt⟩, ⟨249, .pkt⟩, ⟨250, .pkt⟩, ⟨251, .pkt⟩, ⟨252, .pkt⟩, ⟨253, .pkt⟩, ⟨254, .pkt⟩]
  refs := [⟨245, 50⟩, ⟨108, 63⟩, ⟨115, 63⟩, ⟨116, 63⟩, ⟨78, 72⟩, ⟨117, 72⟩, ⟨119, 72⟩, ⟨79, 73⟩, ⟨109, 73⟩, ⟨125, 73⟩, ⟨213, 73⟩, ⟨125, 74⟩, ⟨142, 74⟩, ⟨141, 76⟩, ⟨118, 78⟩, ⟨108, 81⟩, ⟨111, 83⟩, ⟨214, 83⟩, ⟨105, 84⟩, ⟨106, 84⟩, ⟨147, 84⟩, ⟨149, 84⟩, ⟨109, 86⟩, ⟨148, 105⟩, ⟨110, 106⟩, ⟨153, 107⟩, ⟨123, 113⟩, ⟨125, 113⟩, ⟨125, 113⟩, ⟨135, 113⟩, ⟨153, 114⟩, ⟨132, 123⟩, ⟨152, 123⟩, ⟨139, 125⟩, ⟨144, 125⟩, ⟨238, 135⟩, ⟨144, 139⟩, ⟨223, 139⟩, ⟨66, 141⟩, ⟨76, 141⟩, ⟨153, 141⟩, ⟨135, 146⟩, ⟨156, 146⟩, ⟨90, 150⟩, ⟨106, 154⟩, ⟨223, 154⟩, ⟨227, 179⟩, ⟨229, 179⟩, ⟨228, 183⟩, ⟨20, 185⟩, ⟨222, 186⟩, ⟨123, 213⟩, ⟨223, 213⟩, ⟨123, 219⟩, ⟨237, 219⟩, ⟨163, 224⟩, ⟨237, 226⟩, ⟨237, 233⟩]
  repealed := []
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 45, 46, 47, 48, 49]
  gaps := [(36, 45)]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214, 215, 216, 217, 218, 219, 220, 221, 222, 223, 224, 225, 226, 227, 228, 229, 230, 231, 232, 233, 234, 235, 236, 237, 238, 239, 240, 241, 242, 243, 244, 245, 246, 247, 248, 249, 250, 251, 252, 253, 254]

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := [⟨241, 255⟩]
-- usterka: art. 48 -> art. 38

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
-- luka: art. 36 -> art. 45

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) ∧ (∀ g ∈ act.gaps, act.gapAt g) :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults, gaps_real⟩

end PlLaw.Acts.DU_2023_1523

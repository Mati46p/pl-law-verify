import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2014/1200: Ustawa z dnia 29 sierpnia 2014 r. o charakterystyce energetycznej budynków (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2024-01-24), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2014_1200
open PlLaw

def act : Act where
  eli := "DU/2014/1200"
  title := "Ustawa z dnia 29 sierpnia 2014 r. o charakterystyce energetycznej budynków"
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 2", "art. 1 pkt 3", "art. 1 pkt 4", "art. 2", "art. 2 pkt 1", "art. 2 pkt 2", "art. 2 pkt 3", "art. 3", "art. 3 pkt 1", "art. 3 pkt 2", "art. 3 pkt 3", "art. 3 ust. 2", "art. 3 ust. 4", "art. 3 ust. 4 pkt 1", "art. 3 ust. 4 pkt 2", "art. 3 ust. 4 pkt 3", "art. 3 ust. 4 pkt 4", "art. 3 ust. 4 pkt 5", "art. 3 ust. 4 pkt 6", "art. 4", "art. 4 ust. 1", "art. 4 ust. 2", "art. 4 ust. 3", "art. 4 ust. 3 pkt 1", "art. 4 ust. 3 pkt 2", "art. 6", "art. 7", "art. 7 ust. 1", "art. 7 ust. 2", "art. 8", "art. 8 pkt 1", "art. 8 pkt 2", "art. 8 pkt 3", "art. 9", "art. 9 ust. 1", "art. 10", "art. 10 pkt 1", "art. 10 pkt 2", "art. 10 pkt 3", "art. 11", "art. 11 pkt 1", "art. 11 pkt 2", "art. 11 ust. 2", "art. 11 ust. 3", "art. 14", "art. 14 ust. 1", "art. 14 ust. 2", "art. 15", "art. 15 ust. 1", "art. 15 ust. 2", "art. 15 ust. 2 pkt 1", "art. 15 ust. 2 pkt 2", "art. 15 ust. 2 pkt 3", "art. 15 ust. 2 pkt 4", "art. 16", "art. 17", "art. 17 pkt 1", "art. 17 pkt 2", "art. 17 pkt 3", "art. 17 pkt 3 lit. a", "art. 17 pkt 3 lit. b", "art. 17 pkt 4", "art. 18", "art. 18 ust. 1", "art. 18 ust. 2", "art. 18 ust. 2 pkt 1", "art. 18 ust. 2 pkt 2", "art. 18 ust. 2 pkt 3", "art. 18 ust. 3", "art. 18 ust. 3 pkt 1", "art. 18 ust. 3 pkt 1 lit. a", "art. 18 ust. 3 pkt 1 lit. b", "art. 18 ust. 3 pkt 1 lit. c", "art. 18 ust. 3 pkt 2", "art. 18 ust. 4", "art. 19", "art. 20", "art. 20 ust. 1", "art. 20 ust. 1 pkt 1", "art. 20 ust. 1 pkt 2", "art. 20 ust. 1 pkt 3", "art. 20 ust. 2", "art. 21", "art. 21 pkt 1", "art. 21 pkt 1 lit. a", "art. 21 pkt 1 lit. b", "art. 21 pkt 1 lit. c", "art. 21 pkt 1 lit. d", "art. 21 pkt 2", "art. 22", "art. 22 pkt 1", "art. 22 pkt 2", "art. 23", "art. 23 pkt 1", "art. 23 pkt 1 lit. a", "art. 23 pkt 1 lit. b", "art. 23 pkt 1 lit. c", "art. 23 pkt 1 lit. d", "art. 23 pkt 2", "art. 23 pkt 2 lit. a", "art. 23 pkt 2 lit. b", "art. 23 pkt 2 lit. c", "art. 23 pkt 3", "art. 23 pkt 3 lit. a", "art. 23 pkt 3 lit. b", "art. 24", "art. 24 pkt 1", "art. 24 pkt 2", "art. 24 ust. 2", "art. 24 ust. 3", "art. 24 ust. 3 pkt 1", "art. 24 ust. 3 pkt 2", "art. 24 ust. 3 pkt 3", "art. 24 ust. 4", "art. 24 ust. 4 pkt 1", "art. 24 ust. 4 pkt 2", "art. 24 ust. 5", "art. 25", "art. 26", "art. 26 pkt 1", "art. 26 pkt 2", "art. 26 pkt 3", "art. 26 pkt 4", "art. 27", "art. 27 pkt 1", "art. 27 pkt 2", "art. 28", "art. 28 ust. 1", "art. 28 ust. 2", "art. 28 ust. 2 pkt 1", "art. 28 ust. 2 pkt 2", "art. 28 ust. 4", "art. 29", "art. 29 ust. 1", "art. 29 ust. 1 pkt 1", "art. 29 ust. 1 pkt 2", "art. 29 ust. 1 pkt 3", "art. 29 ust. 1 pkt 4", "art. 29 ust. 2", "art. 30", "art. 31", "art. 31 ust. 1", "art. 31 ust. 1 pkt 1", "art. 31 ust. 1 pkt 2", "art. 31 ust. 1 pkt 3", "art. 31 ust. 1 pkt 4", "art. 31 ust. 1 pkt 5", "art. 31 ust. 2", "art. 32", "art. 32 pkt 1", "art. 32 pkt 2", "art. 32 pkt 3", "art. 32 pkt 4", "art. 32 pkt 5", "art. 32 pkt 6", "art. 32 pkt 7", "art. 32 pkt 8", "art. 32 pkt 9", "art. 33", "art. 33 ust. 1", "art. 33 ust. 1 pkt 1", "art. 33 ust. 1 pkt 2", "art. 33 ust. 2", "art. 33 ust. 2 pkt 1", "art. 33 ust. 2 pkt 2", "art. 34", "art. 34 ust. 1", "art. 34 ust. 2", "art. 34 ust. 2 pkt 1", "art. 34 ust. 2 pkt 2", "art. 34 ust. 2 pkt 3", "art. 34 ust. 3", "art. 34 ust. 3 pkt 1", "art. 34 ust. 3 pkt 2", "art. 34 ust. 4", "art. 36", "art. 36 ust. 2", "art. 36 ust. 2 pkt 1", "art. 36 ust. 2 pkt 2", "art. 36 ust. 3", "art. 37", "art. 38", "art. 38 ust. 1", "art. 38 ust. 1 pkt 1", "art. 38 ust. 1 pkt 2", "art. 38 ust. 1 pkt 3", "art. 38 ust. 2", "art. 38a", "art. 38a ust. 1", "art. 38a ust. 2", "art. 38a ust. 3", "art. 38a ust. 4", "art. 38a ust. 4 pkt 1", "art. 38a ust. 4 pkt 2", "art. 38b", "art. 38b pkt 1", "art. 38b pkt 2", "art. 38b pkt 3", "art. 38b pkt 4", "art. 39", "art. 39 ust. 1", "art. 39 ust. 2", "art. 39 ust. 2 pkt 1", "art. 39 ust. 2 pkt 2", "art. 39 ust. 2 pkt 3", "art. 39 ust. 3", "art. 39 ust. 4", "art. 39 ust. 4 pkt 1", "art. 39 ust. 4 pkt 2", "art. 39 ust. 4 pkt 3", "art. 39 ust. 4 pkt 4", "art. 39 ust. 4 pkt 5", "art. 39 ust. 4 pkt 6", "art. 39 ust. 4 pkt 7", "art. 39 ust. 4 pkt 8", "art. 39 ust. 5", "art. 40", "art. 40 ust. 1", "art. 40 ust. 1 pkt 1", "art. 40 ust. 1 pkt 2", "art. 40 ust. 1 pkt 3", "art. 40 ust. 1 pkt 4", "art. 40 ust. 1 pkt 5", "art. 40 ust. 1 pkt 6", "art. 40 ust. 1 pkt 7", "art. 40 ust. 2", "art. 42", "art. 43", "art. 44", "art. 45", "art. 46", "art. 47", "art. 48", "art. 49", "art. 49 ust. 1", "art. 49 ust. 2", "art. 49 ust. 3", "art. 49 ust. 4", "art. 50", "art. 50 ust. 1", "art. 50 ust. 2", "art. 51", "art. 52", "art. 24 ust. 1", "art. 11 ust. 1"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .art⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .art⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .pkt⟩, ⟨13, .ust⟩, ⟨14, .ust⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .pkt⟩, ⟨19, .pkt⟩, ⟨20, .pkt⟩, ⟨21, .art⟩, ⟨22, .ust⟩, ⟨23, .ust⟩, ⟨24, .ust⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .art⟩, ⟨28, .art⟩, ⟨29, .ust⟩, ⟨30, .ust⟩, ⟨31, .art⟩, ⟨32, .pkt⟩, ⟨33, .pkt⟩, ⟨34, .pkt⟩, ⟨35, .art⟩, ⟨36, .ust⟩, ⟨37, .art⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .art⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .ust⟩, ⟨45, .ust⟩, ⟨46, .art⟩, ⟨47, .ust⟩, ⟨48, .ust⟩, ⟨49, .art⟩, ⟨50, .ust⟩, ⟨51, .ust⟩, ⟨52, .pkt⟩, ⟨53, .pkt⟩, ⟨54, .pkt⟩, ⟨55, .pkt⟩, ⟨56, .art⟩, ⟨57, .art⟩, ⟨58, .pkt⟩, ⟨59, .pkt⟩, ⟨60, .pkt⟩, ⟨61, .lit⟩, ⟨62, .lit⟩, ⟨63, .pkt⟩, ⟨64, .art⟩, ⟨65, .ust⟩, ⟨66, .ust⟩, ⟨67, .pkt⟩, ⟨68, .pkt⟩, ⟨69, .pkt⟩, ⟨70, .ust⟩, ⟨71, .pkt⟩, ⟨72, .lit⟩, ⟨73, .lit⟩, ⟨74, .lit⟩, ⟨75, .pkt⟩, ⟨76, .ust⟩, ⟨77, .art⟩, ⟨78, .art⟩, ⟨79, .ust⟩, ⟨80, .pkt⟩, ⟨81, .pkt⟩, ⟨82, .pkt⟩, ⟨83, .ust⟩, ⟨84, .art⟩, ⟨85, .pkt⟩, ⟨86, .lit⟩, ⟨87, .lit⟩, ⟨88, .lit⟩, ⟨89, .lit⟩, ⟨90, .pkt⟩, ⟨91, .art⟩, ⟨92, .pkt⟩, ⟨93, .pkt⟩, ⟨94, .art⟩, ⟨95, .pkt⟩, ⟨96, .lit⟩, ⟨97, .lit⟩, ⟨98, .lit⟩, ⟨99, .lit⟩, ⟨100, .pkt⟩, ⟨101, .lit⟩, ⟨102, .lit⟩, ⟨103, .lit⟩, ⟨104, .pkt⟩, ⟨105, .lit⟩, ⟨106, .lit⟩, ⟨107, .art⟩, ⟨108, .pkt⟩, ⟨109, .pkt⟩, ⟨110, .ust⟩, ⟨111, .ust⟩, ⟨112, .pkt⟩, ⟨113, .pkt⟩, ⟨114, .pkt⟩, ⟨115, .ust⟩, ⟨116, .pkt⟩, ⟨117, .pkt⟩, ⟨118, .ust⟩, ⟨119, .art⟩, ⟨120, .art⟩, ⟨121, .pkt⟩, ⟨122, .pkt⟩, ⟨123, .pkt⟩, ⟨124, .pkt⟩, ⟨125, .art⟩, ⟨126, .pkt⟩, ⟨127, .pkt⟩, ⟨128, .art⟩, ⟨129, .ust⟩, ⟨130, .ust⟩, ⟨131, .pkt⟩, ⟨132, .pkt⟩, ⟨133, .ust⟩, ⟨134, .art⟩, ⟨135, .ust⟩, ⟨136, .pkt⟩, ⟨137, .pkt⟩, ⟨138, .pkt⟩, ⟨139, .pkt⟩, ⟨140, .ust⟩, ⟨141, .art⟩, ⟨142, .art⟩, ⟨143, .ust⟩, ⟨144, .pkt⟩, ⟨145, .pkt⟩, ⟨146, .pkt⟩, ⟨147, .pkt⟩, ⟨148, .pkt⟩, ⟨149, .ust⟩, ⟨150, .art⟩, ⟨151, .pkt⟩, ⟨152, .pkt⟩, ⟨153, .pkt⟩, ⟨154, .pkt⟩, ⟨155, .pkt⟩, ⟨156, .pkt⟩, ⟨157, .pkt⟩, ⟨158, .pkt⟩, ⟨159, .pkt⟩, ⟨160, .art⟩, ⟨161, .ust⟩, ⟨162, .pkt⟩, ⟨163, .pkt⟩, ⟨164, .ust⟩, ⟨165, .pkt⟩, ⟨166, .pkt⟩, ⟨167, .art⟩, ⟨168, .ust⟩, ⟨169, .ust⟩, ⟨170, .pkt⟩, ⟨171, .pkt⟩, ⟨172, .pkt⟩, ⟨173, .ust⟩, ⟨174, .pkt⟩, ⟨175, .pkt⟩, ⟨176, .ust⟩, ⟨177, .art⟩, ⟨178, .ust⟩, ⟨179, .pkt⟩, ⟨180, .pkt⟩, ⟨181, .ust⟩, ⟨182, .art⟩, ⟨183, .art⟩, ⟨184, .ust⟩, ⟨185, .pkt⟩, ⟨186, .pkt⟩, ⟨187, .pkt⟩, ⟨188, .ust⟩, ⟨189, .art⟩, ⟨190, .ust⟩, ⟨191, .ust⟩, ⟨192, .ust⟩, ⟨193, .ust⟩, ⟨194, .pkt⟩, ⟨195, .pkt⟩, ⟨196, .art⟩, ⟨197, .pkt⟩, ⟨198, .pkt⟩, ⟨199, .pkt⟩, ⟨200, .pkt⟩, ⟨201, .art⟩, ⟨202, .ust⟩, ⟨203, .ust⟩, ⟨204, .pkt⟩, ⟨205, .pkt⟩, ⟨206, .pkt⟩, ⟨207, .ust⟩, ⟨208, .ust⟩, ⟨209, .pkt⟩, ⟨210, .pkt⟩, ⟨211, .pkt⟩, ⟨212, .pkt⟩, ⟨213, .pkt⟩, ⟨214, .pkt⟩, ⟨215, .pkt⟩, ⟨216, .pkt⟩, ⟨217, .ust⟩, ⟨218, .art⟩, ⟨219, .ust⟩, ⟨220, .pkt⟩, ⟨221, .pkt⟩, ⟨222, .pkt⟩, ⟨223, .pkt⟩, ⟨224, .pkt⟩, ⟨225, .pkt⟩, ⟨226, .pkt⟩, ⟨227, .ust⟩, ⟨228, .art⟩, ⟨229, .art⟩, ⟨230, .art⟩, ⟨231, .art⟩, ⟨232, .art⟩, ⟨233, .art⟩, ⟨234, .art⟩, ⟨235, .art⟩, ⟨236, .ust⟩, ⟨237, .ust⟩, ⟨238, .ust⟩, ⟨239, .ust⟩, ⟨240, .art⟩, ⟨241, .ust⟩, ⟨242, .ust⟩, ⟨243, .art⟩, ⟨244, .art⟩]
  refs := [⟨148, 13⟩, ⟨232, 13⟩, ⟨90, 24⟩, ⟨221, 24⟩, ⟨32, 30⟩, ⟨22, 49⟩, ⟨45, 49⟩, ⟨87, 56⟩, ⟨65, 57⟩, ⟨77, 57⟩, ⟨162, 57⟩, ⟨165, 57⟩, ⟨199, 57⟩, ⟨220, 57⟩, ⟨89, 58⟩, ⟨74, 59⟩, ⟨88, 59⟩, ⟨75, 60⟩, ⟨163, 66⟩, ⟨166, 67⟩, ⟨223, 81⟩, ⟨93, 86⟩, ⟨92, 87⟩, ⟨93, 90⟩, ⟨199, 91⟩, ⟨224, 94⟩, ⟨199, 107⟩, ⟨163, 111⟩, ⟨166, 112⟩, ⟨126, 121⟩, ⟨127, 121⟩, ⟨127, 122⟩, ⟨199, 125⟩, ⟨124, 130⟩, ⟨226, 130⟩, ⟨56, 144⟩, ⟨57, 144⟩, ⟨65, 144⟩, ⟨76, 144⟩, ⟨76, 144⟩, ⟨77, 144⟩, ⟨84, 144⟩, ⟨91, 144⟩, ⟨93, 144⟩, ⟨150, 144⟩, ⟨176, 144⟩, ⟨176, 144⟩, ⟨220, 144⟩, ⟨237, 144⟩, ⟨239, 144⟩, ⟨107, 145⟩, ⟨110, 145⟩, ⟨118, 145⟩, ⟨118, 145⟩, ⟨118, 145⟩, ⟨119, 145⟩, ⟨120, 145⟩, ⟨125, 145⟩, ⟨127, 145⟩, ⟨225, 145⟩, ⟨241, 145⟩, ⟨154, 146⟩, ⟨176, 146⟩, ⟨184, 148⟩, ⟨188, 148⟩, ⟨176, 160⟩, ⟨57, 167⟩, ⟨107, 167⟩, ⟨199, 167⟩, ⟨82, 177⟩, ⟨90, 177⟩, ⟨121, 177⟩, ⟨200, 177⟩, ⟨231, 202⟩, ⟨234, 229⟩, ⟨236, 229⟩, ⟨237, 229⟩, ⟨238, 229⟩, ⟨239, 229⟩, ⟨241, 229⟩, ⟨242, 229⟩]
  repealed := []
  artNums := [1, 2, 3, 4, 6, 7, 8, 9, 10, 11, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 36, 37, 38, 39, 40, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52]
  gaps := [(4, 6), (11, 14), (34, 36), (40, 42)]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214, 215, 216, 217, 218, 219, 220, 221, 222, 223, 224, 225, 226, 227, 228, 229, 230, 231, 232, 233, 234, 235, 236, 237, 238, 239, 240, 241, 242, 243, 244]

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := [⟨119, 245⟩, ⟨162, 245⟩, ⟨165, 245⟩, ⟨225, 245⟩, ⟨222, 246⟩]
-- usterka: art. 25 -> art. 24 ust. 1
-- usterka: art. 33 ust. 1 pkt 1 -> art. 24 ust. 1
-- usterka: art. 33 ust. 2 pkt 1 -> art. 24 ust. 1
-- usterka: art. 40 ust. 1 pkt 6 -> art. 24 ust. 1
-- usterka: art. 40 ust. 1 pkt 3 -> art. 11 ust. 1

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
-- luka: art. 4 -> art. 6
-- luka: art. 11 -> art. 14
-- luka: art. 34 -> art. 36
-- luka: art. 40 -> art. 42

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) ∧ (∀ g ∈ act.gaps, act.gapAt g) :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults, gaps_real⟩

end PlLaw.Acts.DU_2014_1200

import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2001/639: Ustawa z dnia 11 maja 2001 r. o obowiązkach przedsiębiorców w zakresie gospodarowania niektórymi odpadami oraz o opłacie produktowej (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2024-03-11), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2001_639
open PlLaw

def act : Act where
  eli := "DU/2001/639"
  title := "Ustawa z dnia 11 maja 2001 r. o obowiązkach przedsiębiorców w zakresie gospodarowania niektórymi odpadami oraz o opłacie produktowej"
  addrs := #["art. 1", "art. 1 ust. 1", "art. 1 ust. 1 pkt 2", "art. 1 ust. 1 pkt 3", "art. 1 ust. 2", "art. 1 ust. 3", "art. 2", "art. 2 pkt 1", "art. 2 pkt 2", "art. 2 pkt 3a", "art. 2 pkt 4", "art. 2 pkt 5", "art. 2 pkt 6", "art. 2 pkt 7", "art. 2 pkt 7a", "art. 2 pkt 8", "art. 2 pkt 9", "art. 2 pkt 9 lit. a", "art. 2 pkt 9 lit. b", "art. 2 pkt 9 lit. c", "art. 2 pkt 10", "art. 2 pkt 11a", "art. 2 pkt 11b", "art. 2 pkt 11c", "art. 2 pkt 11d", "art. 2 pkt 11e", "art. 2 pkt 11g", "art. 2 pkt 12", "art. 2 pkt 13", "art. 2 ust. 1", "art. 2 ust. 1 pkt 1", "art. 2 ust. 1 pkt 2", "art. 2 ust. 1 pkt 3", "art. 2 ust. 2", "art. 2 ust. 3", "art. 3", "art. 3 ust. 2", "art. 3 ust. 2a", "art. 3 ust. 2b", "art. 3 ust. 3a", "art. 3 ust. 3b", "art. 3 ust. 5", "art. 3 ust. 6", "art. 3 ust. 6a", "art. 3 ust. 7", "art. 3 ust. 8", "art. 3 ust. 8 pkt 1", "art. 3 ust. 8 pkt 2", "art. 3 ust. 11", "art. 3 ust. 11b", "art. 3 ust. 11c", "art. 3 ust. 12", "art. 3 ust. 12 pkt 1", "art. 3 ust. 12 pkt 2", "art. 3 ust. 12 pkt 3", "art. 3 ust. 13", "art. 3 ust. 13 pkt 1", "art. 3 ust. 13 pkt 2", "art. 3 ust. 13 pkt 3", "art. 3a", "art. 3a ust. 4", "art. 3a ust. 2", "art. 3a ust. 1", "art. 3a ust. 3", "art. 3a ust. 3 pkt 1", "art. 3a ust. 3 pkt 2", "art. 4", "art. 4 ust. 1", "art. 4 ust. 1 pkt 1", "art. 4 ust. 1 pkt 2", "art. 4 ust. 1a", "art. 4 ust. 1b", "art. 4 ust. 2", "art. 4 ust. 3", "art. 4 ust. 4", "art. 4 ust. 5", "art. 5", "art. 5 ust. 1", "art. 5 ust. 2", "art. 5 ust. 3", "art. 5 ust. 4", "art. 6", "art. 6 ust. 1", "art. 6 ust. 2", "art. 6 ust. 3", "art. 6 ust. 4", "art. 6 ust. 4a", "art. 6 ust. 5", "art. 6 ust. 6", "art. 7", "art. 7a", "art. 8", "art. 8 ust. 1", "art. 8 ust. 2", "art. 8 ust. 3", "art. 8 ust. 4", "art. 8 ust. 5", "art. 8 ust. 5 pkt 1", "art. 8 ust. 5 pkt 2", "art. 8 ust. 5 pkt 3", "art. 8 ust. 5 pkt 4", "art. 8 ust. 5 pkt 5", "art. 8 ust. 5 pkt 6", "art. 8 ust. 5 pkt 7", "art. 8 ust. 6", "art. 8 ust. 7", "art. 8 ust. 8", "art. 8 ust. 8 pkt 1", "art. 8 ust. 8 pkt 2", "art. 8 ust. 9", "art. 8 ust. 10", "art. 8 ust. 11", "art. 8 ust. 12", "art. 8 ust. 13", "art. 8 ust. 13 pkt 1", "art. 8 ust. 13 pkt 2", "art. 8 ust. 13 pkt 3", "art. 8 ust. 13 pkt 3 lit. a", "art. 8 ust. 13 pkt 3 lit. b", "art. 8 ust. 13 pkt 3 lit. c", "art. 8 ust. 13 pkt 3 lit. d", "art. 8 ust. 13 pkt 4", "art. 8 ust. 13 pkt 5", "art. 8 ust. 13 pkt 6", "art. 11", "art. 11 pkt 1", "art. 11 pkt 2", "art. 11 ust. 2", "art. 11 ust. 2 pkt 1", "art. 11 ust. 2 pkt 2", "art. 11 ust. 3", "art. 11 ust. 4", "art. 11 ust. 5", "art. 11 ust. 6", "art. 11 ust. 6a", "art. 11 ust. 6a pkt 1", "art. 11 ust. 6a pkt 2", "art. 11 ust. 6a pkt 3", "art. 11 ust. 7", "art. 11 ust. 8", "art. 11 ust. 8a", "art. 11 ust. 9", "art. 11 ust. 10", "art. 11a", "art. 11a ust. 1", "art. 11a ust. 1 pkt 1", "art. 11a ust. 1 pkt 2", "art. 11a ust. 2", "art. 11a ust. 3", "art. 11a ust. 3 pkt 1", "art. 11a ust. 3 pkt 2", "art. 11a ust. 3 pkt 3", "art. 11a ust. 3 pkt 4", "art. 11a ust. 4", "art. 11a ust. 4 pkt 1", "art. 11a ust. 4 pkt 2", "art. 11a ust. 5", "art. 11a ust. 6", "art. 11a ust. 7", "art. 11a ust. 7 pkt 1", "art. 11a ust. 7 pkt 2", "art. 11a ust. 7 pkt 3", "art. 11a ust. 8", "art. 11a ust. 9", "art. 11a ust. 10", "art. 11a ust. 11", "art. 11a ust. 12", "art. 11a ust. 13", "art. 11a ust. 14", "art. 11a ust. 15", "art. 12", "art. 12 pkt 1", "art. 12 pkt 2", "art. 12 pkt 3", "art. 12 ust. 2a", "art. 12 ust. 3a", "art. 12 ust. 4", "art. 12 ust. 5", "art. 13", "art. 14", "art. 14 ust. 1", "art. 14 ust. 1 pkt 1", "art. 14 ust. 1 pkt 2", "art. 14 ust. 1 pkt 3", "art. 14 ust. 1 pkt 4", "art. 14 ust. 1 pkt 5", "art. 14 ust. 1 pkt 6", "art. 14 ust. 1 pkt 7", "art. 14 ust. 1 pkt 8", "art. 14 ust. 1 pkt 9", "art. 14 ust. 1 pkt 10", "art. 14 ust. 2", "art. 14 ust. 3", "art. 14 ust. 4", "art. 16", "art. 16 ust. 1", "art. 16 ust. 2", "art. 17", "art. 17 ust. 1", "art. 17 ust. 2", "art. 17 ust. 3", "art. 18", "art. 19", "art. 24", "art. 24 ust. 1", "art. 24 ust. 2", "art. 26", "art. 27", "art. 27 ust. 1", "art. 27 ust. 2", "art. 27 ust. 3", "art. 28", "art. 29", "art. 30", "art. 31", "art. 34", "art. 34a", "art. 35", "art. 36", "art. 37", "art. 37a", "art. 37a pkt 1", "art. 37a pkt 2", "art. 37b", "art. 38", "art. 39", "art. 40", "art. 40 pkt 4", "art. 40 pkt 5", "art. 40 pkt 6", "art. 40 pkt 7", "art. 40 pkt 8", "art. 40 pkt 9", "art. 40 pkt 10", "art. 40 pkt 11", "art. 40 pkt 14", "art. 40 ust. 1", "art. 40 ust. 1 pkt 1", "art. 40 ust. 1 pkt 2", "art. 40 ust. 1 pkt 3", "art. 40 ust. 2", "art. 40 ust. 3", "art. 40 ust. 4", "art. 40 ust. 5", "art. 40 ust. 6", "art. 41", "art. 42", "art. 43", "art. 44", "art. 45", "art. 46", "art. 46 pkt 1", "art. 46 pkt 2", "art. 46 pkt 2 lit. a", "art. 46 pkt 2 lit. b", "art. 46 pkt 2 lit. c", "art. 46 pkt 3", "art. 46 pkt 4", "art. 46 pkt 5", "art. 46 pkt 6", "art. 46 pkt 7", "art. 46 pkt 7 lit. a", "art. 46 pkt 7 lit. b", "art. 46 pkt 7 lit. c", "art. 46 pkt 8", "art. 46 pkt 9", "art. 46 pkt 9 lit. a", "art. 46 pkt 9 lit. b", "art. 46 pkt 9 lit. c", "art. 8a"]
  units := [⟨0, .art⟩, ⟨1, .ust⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .ust⟩, ⟨5, .ust⟩, ⟨6, .art⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .pkt⟩, ⟨13, .pkt⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .lit⟩, ⟨18, .lit⟩, ⟨19, .lit⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .ust⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .ust⟩, ⟨34, .ust⟩, ⟨35, .art⟩, ⟨36, .ust⟩, ⟨37, .ust⟩, ⟨38, .ust⟩, ⟨39, .ust⟩, ⟨40, .ust⟩, ⟨41, .ust⟩, ⟨42, .ust⟩, ⟨43, .ust⟩, ⟨44, .ust⟩, ⟨45, .ust⟩, ⟨46, .pkt⟩, ⟨47, .pkt⟩, ⟨48, .ust⟩, ⟨49, .ust⟩, ⟨50, .ust⟩, ⟨51, .ust⟩, ⟨52, .pkt⟩, ⟨53, .pkt⟩, ⟨54, .pkt⟩, ⟨55, .ust⟩, ⟨56, .pkt⟩, ⟨57, .pkt⟩, ⟨58, .pkt⟩, ⟨59, .art⟩, ⟨60, .ust⟩, ⟨61, .ust⟩, ⟨62, .ust⟩, ⟨63, .ust⟩, ⟨64, .pkt⟩, ⟨65, .pkt⟩, ⟨66, .art⟩, ⟨67, .ust⟩, ⟨68, .pkt⟩, ⟨69, .pkt⟩, ⟨70, .ust⟩, ⟨71, .ust⟩, ⟨72, .ust⟩, ⟨73, .ust⟩, ⟨74, .ust⟩, ⟨75, .ust⟩, ⟨76, .art⟩, ⟨77, .ust⟩, ⟨78, .ust⟩, ⟨79, .ust⟩, ⟨80, .ust⟩, ⟨81, .art⟩, ⟨82, .ust⟩, ⟨83, .ust⟩, ⟨84, .ust⟩, ⟨85, .ust⟩, ⟨86, .ust⟩, ⟨87, .ust⟩, ⟨88, .ust⟩, ⟨89, .art⟩, ⟨90, .art⟩, ⟨91, .art⟩, ⟨92, .ust⟩, ⟨93, .ust⟩, ⟨94, .ust⟩, ⟨95, .ust⟩, ⟨96, .ust⟩, ⟨97, .pkt⟩, ⟨98, .pkt⟩, ⟨99, .pkt⟩, ⟨100, .pkt⟩, ⟨101, .pkt⟩, ⟨102, .pkt⟩, ⟨103, .pkt⟩, ⟨104, .ust⟩, ⟨105, .ust⟩, ⟨106, .ust⟩, ⟨107, .pkt⟩, ⟨108, .pkt⟩, ⟨109, .ust⟩, ⟨110, .ust⟩, ⟨111, .ust⟩, ⟨112, .ust⟩, ⟨113, .ust⟩, ⟨114, .pkt⟩, ⟨115, .pkt⟩, ⟨116, .pkt⟩, ⟨117, .lit⟩, ⟨118, .lit⟩, ⟨119, .lit⟩, ⟨120, .lit⟩, ⟨121, .pkt⟩, ⟨122, .pkt⟩, ⟨123, .pkt⟩, ⟨124, .art⟩, ⟨125, .pkt⟩, ⟨126, .pkt⟩, ⟨127, .ust⟩, ⟨128, .pkt⟩, ⟨129, .pkt⟩, ⟨130, .ust⟩, ⟨131, .ust⟩, ⟨132, .ust⟩, ⟨133, .ust⟩, ⟨134, .ust⟩, ⟨135, .pkt⟩, ⟨136, .pkt⟩, ⟨137, .pkt⟩, ⟨138, .ust⟩, ⟨139, .ust⟩, ⟨140, .ust⟩, ⟨141, .ust⟩, ⟨142, .ust⟩, ⟨143, .art⟩, ⟨144, .ust⟩, ⟨145, .pkt⟩, ⟨146, .pkt⟩, ⟨147, .ust⟩, ⟨148, .ust⟩, ⟨149, .pkt⟩, ⟨150, .pkt⟩, ⟨151, .pkt⟩, ⟨152, .pkt⟩, ⟨153, .ust⟩, ⟨154, .pkt⟩, ⟨155, .pkt⟩, ⟨156, .ust⟩, ⟨157, .ust⟩, ⟨158, .ust⟩, ⟨159, .pkt⟩, ⟨160, .pkt⟩, ⟨161, .pkt⟩, ⟨162, .ust⟩, ⟨163, .ust⟩, ⟨164, .ust⟩, ⟨165, .ust⟩, ⟨166, .ust⟩, ⟨167, .ust⟩, ⟨168, .ust⟩, ⟨169, .ust⟩, ⟨170, .art⟩, ⟨171, .pkt⟩, ⟨172, .pkt⟩, ⟨173, .pkt⟩, ⟨174, .ust⟩, ⟨175, .ust⟩, ⟨176, .ust⟩, ⟨177, .ust⟩, ⟨178, .art⟩, ⟨179, .art⟩, ⟨180, .ust⟩, ⟨181, .pkt⟩, ⟨182, .pkt⟩, ⟨183, .pkt⟩, ⟨184, .pkt⟩, ⟨185, .pkt⟩, ⟨186, .pkt⟩, ⟨187, .pkt⟩, ⟨188, .pkt⟩, ⟨189, .pkt⟩, ⟨190, .pkt⟩, ⟨191, .ust⟩, ⟨192, .ust⟩, ⟨193, .ust⟩, ⟨194, .art⟩, ⟨195, .ust⟩, ⟨196, .ust⟩, ⟨197, .art⟩, ⟨198, .ust⟩, ⟨199, .ust⟩, ⟨200, .ust⟩, ⟨201, .art⟩, ⟨202, .art⟩, ⟨203, .art⟩, ⟨204, .ust⟩, ⟨205, .ust⟩, ⟨206, .art⟩, ⟨207, .art⟩, ⟨208, .ust⟩, ⟨209, .ust⟩, ⟨210, .ust⟩, ⟨211, .art⟩, ⟨212, .art⟩, ⟨213, .art⟩, ⟨214, .art⟩, ⟨215, .art⟩, ⟨216, .art⟩, ⟨217, .art⟩, ⟨218, .art⟩, ⟨219, .art⟩, ⟨220, .art⟩, ⟨221, .pkt⟩, ⟨222, .pkt⟩, ⟨223, .art⟩, ⟨224, .art⟩, ⟨225, .art⟩, ⟨226, .art⟩, ⟨227, .pkt⟩, ⟨228, .pkt⟩, ⟨229, .pkt⟩, ⟨230, .pkt⟩, ⟨231, .pkt⟩, ⟨232, .pkt⟩, ⟨233, .pkt⟩, ⟨234, .pkt⟩, ⟨235, .pkt⟩, ⟨236, .ust⟩, ⟨237, .pkt⟩, ⟨238, .pkt⟩, ⟨239, .pkt⟩, ⟨240, .ust⟩, ⟨241, .ust⟩, ⟨242, .ust⟩, ⟨243, .ust⟩, ⟨244, .ust⟩, ⟨245, .art⟩, ⟨246, .art⟩, ⟨247, .art⟩, ⟨248, .art⟩, ⟨249, .art⟩, ⟨250, .art⟩, ⟨251, .pkt⟩, ⟨252, .pkt⟩, ⟨253, .lit⟩, ⟨254, .lit⟩, ⟨255, .lit⟩, ⟨256, .pkt⟩, ⟨257, .pkt⟩, ⟨258, .pkt⟩, ⟨259, .pkt⟩, ⟨260, .pkt⟩, ⟨261, .lit⟩, ⟨262, .lit⟩, ⟨263, .lit⟩, ⟨264, .pkt⟩, ⟨265, .pkt⟩, ⟨266, .lit⟩, ⟨267, .lit⟩, ⟨268, .lit⟩]
  refs := [⟨170, 35⟩, ⟨170, 35⟩, ⟨174, 67⟩, ⟨121, 68⟩, ⟨128, 68⟩, ⟨141, 68⟩, ⟨170, 68⟩, ⟨193, 68⟩, ⟨204, 68⟩, ⟨90, 89⟩, ⟨40, 124⟩, ⟨220, 124⟩, ⟨195, 170⟩, ⟨209, 199⟩, ⟨226, 220⟩, ⟨226, 223⟩, ⟨82, 247⟩]
  repealed := [7, 9, 11, 12, 14, 22, 23, 24, 26, 37, 39, 70, 71, 75, 138, 175, 181, 182, 183, 184, 185, 186, 187, 191, 192, 201, 211, 212, 213, 215, 216, 217, 219, 224, 225]
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 11, 12, 13, 14, 16, 17, 18, 19, 24, 26, 27, 28, 29, 30, 31, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46]
  gaps := [(8, 11), (14, 16), (19, 24), (24, 26), (31, 34)]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214, 215, 216, 217, 218, 219, 220, 221, 222, 223, 224, 225, 226, 227, 228, 229, 230, 231, 232, 233, 234, 235, 236, 237, 238, 239, 240, 241, 242, 243, 244, 245, 246, 247, 248, 249, 250, 251, 252, 253, 254, 255, 256, 257, 258, 259, 260, 261, 262, 263, 264, 265, 266, 267, 268]

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := [⟨204, 269⟩]
-- usterka: art. 24 ust. 1 -> art. 8a ust. 1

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
-- luka: art. 8 -> art. 11
-- luka: art. 14 -> art. 16
-- luka: art. 19 -> art. 24
-- luka: art. 24 -> art. 26
-- luka: art. 31 -> art. 34

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) ∧ (∀ g ∈ act.gaps, act.gapAt g) :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults, gaps_real⟩

end PlLaw.Acts.DU_2001_639

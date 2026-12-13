import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2015/1925: Ustawa z dnia 9 października 2015 r. o wsparciu kredytobiorców, którzy zaciągnęli kredyt mieszkaniowy i znajdują się w trudnej sytuacji finansowej (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2024-09-11), aktualnosc: tj_nieaktualny.

namespace PlLaw.Acts.DU_2015_1925
open PlLaw

def act : Act where
  eli := "DU/2015/1925"
  title := "Ustawa z dnia 9 października 2015 r. o wsparciu kredytobiorców, którzy zaciągnęli kredyt mieszkaniowy i znajdują się w trudnej sytuacji finansowej"
  addrs := #["art. 1", "art. 1 ust. 1", "art. 1 ust. 1 pkt 1", "art. 1 ust. 1 pkt 2", "art. 1 ust. 2", "art. 1 ust. 3", "art. 2", "art. 2 ust. 1", "art. 2 ust. 1 pkt 1", "art. 2 ust. 1 pkt 2", "art. 2 ust. 1 pkt 3", "art. 2 ust. 1 pkt 4", "art. 2 ust. 1 pkt 5", "art. 2 ust. 1 pkt 6", "art. 2 ust. 1 pkt 7", "art. 2 ust. 2", "art. 2 ust. 2 pkt 1", "art. 2 ust. 2 pkt 2", "art. 2 ust. 2 pkt 3", "art. 2 ust. 2 pkt 4", "art. 2 ust. 2 pkt 5", "art. 2 ust. 2 pkt 6", "art. 2 ust. 2 pkt 7", "art. 2 ust. 3", "art. 2 ust. 3 pkt 1", "art. 2 ust. 3 pkt 2", "art. 3", "art. 3 ust. 1", "art. 3 ust. 1 pkt 1", "art. 3 ust. 1 pkt 3", "art. 3 ust. 2", "art. 3 ust. 4", "art. 3 ust. 5", "art. 4", "art. 4 pkt 1", "art. 4 pkt 2", "art. 4 pkt 3", "art. 5", "art. 5 ust. 4", "art. 5 ust. 5", "art. 5 ust. 6", "art. 5 ust. 7", "art. 5a", "art. 5a ust. 1", "art. 5a ust. 2", "art. 5a ust. 4", "art. 5a ust. 5", "art. 5b", "art. 5b ust. 1", "art. 5b ust. 2", "art. 5b ust. 3", "art. 5b ust. 4", "art. 5b ust. 5", "art. 5b ust. 6", "art. 5b ust. 7", "art. 5b ust. 8", "art. 5b ust. 9", "art. 6", "art. 6 ust. 1", "art. 6 ust. 1a", "art. 6 ust. 2", "art. 6 ust. 2 pkt 1", "art. 6 ust. 2 pkt 2", "art. 6 ust. 2 pkt 2 lit. a", "art. 6 ust. 2 pkt 2 lit. b", "art. 6 ust. 2 pkt 2 lit. c", "art. 6 ust. 2 pkt 2 lit. d", "art. 6 ust. 2 pkt 3", "art. 6 ust. 2a", "art. 6 ust. 3", "art. 6a", "art. 7", "art. 8", "art. 8 ust. 1", "art. 8 ust. 2", "art. 8 ust. 2a", "art. 8 ust. 2b", "art. 8 ust. 2c", "art. 8 ust. 2d", "art. 8 ust. 2e", "art. 8 ust. 3", "art. 8 ust. 4", "art. 8 ust. 5", "art. 8 ust. 5 pkt 1", "art. 8 ust. 5 pkt 2", "art. 8 ust. 5 pkt 3", "art. 8 ust. 5 pkt 4", "art. 8 ust. 5 pkt 5", "art. 8 ust. 5 pkt 6", "art. 8 ust. 5 pkt 7", "art. 8 ust. 5 pkt 8", "art. 8 ust. 6", "art. 8a", "art. 8a ust. 1", "art. 8a ust. 2", "art. 8a ust. 3", "art. 8a ust. 4", "art. 8a ust. 5", "art. 8a ust. 6", "art. 8a ust. 7", "art. 8a ust. 7 pkt 1", "art. 8a ust. 7 pkt 2", "art. 8a ust. 8", "art. 8a ust. 8 pkt 1", "art. 8a ust. 8 pkt 2", "art. 8a ust. 9", "art. 8a ust. 10", "art. 8a ust. 10 pkt 1", "art. 8a ust. 10 pkt 2", "art. 8a ust. 11", "art. 9", "art. 10", "art. 11", "art. 11 ust. 1", "art. 11 ust. 1 pkt 1", "art. 11 ust. 1 pkt 2", "art. 11 ust. 1 pkt 2 lit. a", "art. 11 ust. 1 pkt 2 lit. b", "art. 11 ust. 1 pkt 2 lit. c", "art. 11 ust. 1 pkt 2 lit. d", "art. 11 ust. 1 pkt 2 lit. e", "art. 11 ust. 1a", "art. 11 ust. 2", "art. 11 ust. 2 pkt 1", "art. 11 ust. 2 pkt 2", "art. 11 ust. 2 pkt 3", "art. 11 ust. 2 pkt 4", "art. 11 ust. 2 pkt 5", "art. 12", "art. 12 ust. 1", "art. 12 ust. 1 pkt 1", "art. 12 ust. 1 pkt 2", "art. 12 ust. 1 pkt 3", "art. 12 ust. 1 pkt 4", "art. 12 ust. 1 pkt 5", "art. 12 ust. 1 pkt 6", "art. 12 ust. 1 pkt 7", "art. 12 ust. 2", "art. 12 ust. 3", "art. 13", "art. 13 ust. 1", "art. 13 ust. 2", "art. 14", "art. 14 ust. 1", "art. 14 ust. 2", "art. 14 ust. 2 pkt 1", "art. 14 ust. 2 pkt 2", "art. 14 ust. 2 pkt 3", "art. 14 ust. 2 pkt 4", "art. 14 ust. 3", "art. 14 ust. 4", "art. 14 ust. 5", "art. 14 ust. 5 pkt 1", "art. 14 ust. 5 pkt 2", "art. 14 ust. 5 pkt 3", "art. 14 ust. 5 pkt 4", "art. 14 ust. 5a", "art. 14 ust. 5b", "art. 14 ust. 5c", "art. 14 ust. 5d", "art. 14 ust. 6", "art. 14 ust. 6 pkt 1", "art. 14 ust. 6 pkt 2", "art. 14 ust. 7", "art. 14 ust. 8", "art. 15", "art. 15 ust. 1", "art. 15 ust. 2", "art. 15 ust. 2 pkt 1", "art. 15 ust. 2 pkt 2", "art. 15 ust. 2 pkt 3", "art. 15 ust. 2 pkt 4", "art. 15 ust. 2 pkt 5", "art. 15 ust. 3", "art. 15 ust. 4", "art. 15 ust. 5", "art. 16", "art. 16 ust. 1", "art. 16 ust. 2", "art. 16 ust. 3", "art. 16 ust. 4", "art. 16 ust. 5", "art. 16 ust. 6", "art. 16 ust. 7", "art. 16a", "art. 16a ust. 1", "art. 16a ust. 2", "art. 16a ust. 2a", "art. 16a ust. 2a pkt 1", "art. 16a ust. 2a pkt 1 lit. a", "art. 16a ust. 2a pkt 1 lit. b", "art. 16a ust. 2a pkt 2", "art. 16a ust. 2b", "art. 16a ust. 2c", "art. 16a ust. 3", "art. 16a ust. 4", "art. 16a ust. 5", "art. 16a ust. 6", "art. 16a ust. 6 pkt 1", "art. 16a ust. 6 pkt 2", "art. 16a ust. 7", "art. 16a ust. 8", "art. 16a ust. 9", "art. 17", "art. 17a", "art. 17a ust. 1", "art. 17a ust. 2", "art. 17a ust. 3", "art. 17a ust. 4", "art. 17a ust. 5", "art. 17a ust. 6", "art. 17a ust. 7", "art. 17a ust. 8", "art. 18", "art. 18 ust. 1", "art. 18 ust. 2", "art. 18 ust. 3", "art. 19", "art. 19 ust. 2", "art. 20", "art. 21", "art. 21 ust. 1", "art. 21 ust. 2", "art. 22", "art. 22 ust. 1", "art. 22 ust. 2", "art. 22 ust. 2 pkt 1", "art. 22 ust. 2 pkt 2", "art. 22 ust. 2a", "art. 22 ust. 3", "art. 22a", "art. 23", "art. 23 ust. 1", "art. 23 ust. 2", "art. 23 ust. 3", "art. 23 ust. 4", "art. 23 ust. 4 pkt 1", "art. 23 ust. 4 pkt 2", "art. 23 ust. 4 pkt 2 lit. a", "art. 23 ust. 4 pkt 2 lit. b", "art. 23 ust. 5", "art. 23 ust. 5 pkt 1", "art. 23 ust. 5 pkt 2", "art. 23a", "art. 23a ust. 1", "art. 23a ust. 1 pkt 1", "art. 23a ust. 1 pkt 2", "art. 23a ust. 1 pkt 3", "art. 23a ust. 2", "art. 23a ust. 3", "art. 23a ust. 4", "art. 24", "art. 25", "art. 26", "art. 3 ust. 1 pkt 2", "art. 19 ust. 1"]
  units := [⟨0, .art⟩, ⟨1, .ust⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .ust⟩, ⟨5, .ust⟩, ⟨6, .art⟩, ⟨7, .ust⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .pkt⟩, ⟨13, .pkt⟩, ⟨14, .pkt⟩, ⟨15, .ust⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .pkt⟩, ⟨19, .pkt⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .ust⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .art⟩, ⟨27, .ust⟩, ⟨28, .pkt⟩, ⟨29, .pkt⟩, ⟨30, .ust⟩, ⟨31, .ust⟩, ⟨32, .ust⟩, ⟨33, .art⟩, ⟨34, .pkt⟩, ⟨35, .pkt⟩, ⟨36, .pkt⟩, ⟨37, .art⟩, ⟨38, .ust⟩, ⟨39, .ust⟩, ⟨40, .ust⟩, ⟨41, .ust⟩, ⟨42, .art⟩, ⟨43, .ust⟩, ⟨44, .ust⟩, ⟨45, .ust⟩, ⟨46, .ust⟩, ⟨47, .art⟩, ⟨48, .ust⟩, ⟨49, .ust⟩, ⟨50, .ust⟩, ⟨51, .ust⟩, ⟨52, .ust⟩, ⟨53, .ust⟩, ⟨54, .ust⟩, ⟨55, .ust⟩, ⟨56, .ust⟩, ⟨57, .art⟩, ⟨58, .ust⟩, ⟨59, .ust⟩, ⟨60, .ust⟩, ⟨61, .pkt⟩, ⟨62, .pkt⟩, ⟨63, .lit⟩, ⟨64, .lit⟩, ⟨65, .lit⟩, ⟨66, .lit⟩, ⟨67, .pkt⟩, ⟨68, .ust⟩, ⟨69, .ust⟩, ⟨70, .art⟩, ⟨71, .art⟩, ⟨72, .art⟩, ⟨73, .ust⟩, ⟨74, .ust⟩, ⟨75, .ust⟩, ⟨76, .ust⟩, ⟨77, .ust⟩, ⟨78, .ust⟩, ⟨79, .ust⟩, ⟨80, .ust⟩, ⟨81, .ust⟩, ⟨82, .ust⟩, ⟨83, .pkt⟩, ⟨84, .pkt⟩, ⟨85, .pkt⟩, ⟨86, .pkt⟩, ⟨87, .pkt⟩, ⟨88, .pkt⟩, ⟨89, .pkt⟩, ⟨90, .pkt⟩, ⟨91, .ust⟩, ⟨92, .art⟩, ⟨93, .ust⟩, ⟨94, .ust⟩, ⟨95, .ust⟩, ⟨96, .ust⟩, ⟨97, .ust⟩, ⟨98, .ust⟩, ⟨99, .ust⟩, ⟨100, .pkt⟩, ⟨101, .pkt⟩, ⟨102, .ust⟩, ⟨103, .pkt⟩, ⟨104, .pkt⟩, ⟨105, .ust⟩, ⟨106, .ust⟩, ⟨107, .pkt⟩, ⟨108, .pkt⟩, ⟨109, .ust⟩, ⟨110, .art⟩, ⟨111, .art⟩, ⟨112, .art⟩, ⟨113, .ust⟩, ⟨114, .pkt⟩, ⟨115, .pkt⟩, ⟨116, .lit⟩, ⟨117, .lit⟩, ⟨118, .lit⟩, ⟨119, .lit⟩, ⟨120, .lit⟩, ⟨121, .ust⟩, ⟨122, .ust⟩, ⟨123, .pkt⟩, ⟨124, .pkt⟩, ⟨125, .pkt⟩, ⟨126, .pkt⟩, ⟨127, .pkt⟩, ⟨128, .art⟩, ⟨129, .ust⟩, ⟨130, .pkt⟩, ⟨131, .pkt⟩, ⟨132, .pkt⟩, ⟨133, .pkt⟩, ⟨134, .pkt⟩, ⟨135, .pkt⟩, ⟨136, .pkt⟩, ⟨137, .ust⟩, ⟨138, .ust⟩, ⟨139, .art⟩, ⟨140, .ust⟩, ⟨141, .ust⟩, ⟨142, .art⟩, ⟨143, .ust⟩, ⟨144, .ust⟩, ⟨145, .pkt⟩, ⟨146, .pkt⟩, ⟨147, .pkt⟩, ⟨148, .pkt⟩, ⟨149, .ust⟩, ⟨150, .ust⟩, ⟨151, .ust⟩, ⟨152, .pkt⟩, ⟨153, .pkt⟩, ⟨154, .pkt⟩, ⟨155, .pkt⟩, ⟨156, .ust⟩, ⟨157, .ust⟩, ⟨158, .ust⟩, ⟨159, .ust⟩, ⟨160, .ust⟩, ⟨161, .pkt⟩, ⟨162, .pkt⟩, ⟨163, .ust⟩, ⟨164, .ust⟩, ⟨165, .art⟩, ⟨166, .ust⟩, ⟨167, .ust⟩, ⟨168, .pkt⟩, ⟨169, .pkt⟩, ⟨170, .pkt⟩, ⟨171, .pkt⟩, ⟨172, .pkt⟩, ⟨173, .ust⟩, ⟨174, .ust⟩, ⟨175, .ust⟩, ⟨176, .art⟩, ⟨177, .ust⟩, ⟨178, .ust⟩, ⟨179, .ust⟩, ⟨180, .ust⟩, ⟨181, .ust⟩, ⟨182, .ust⟩, ⟨183, .ust⟩, ⟨184, .art⟩, ⟨185, .ust⟩, ⟨186, .ust⟩, ⟨187, .ust⟩, ⟨188, .pkt⟩, ⟨189, .lit⟩, ⟨190, .lit⟩, ⟨191, .pkt⟩, ⟨192, .ust⟩, ⟨193, .ust⟩, ⟨194, .ust⟩, ⟨195, .ust⟩, ⟨196, .ust⟩, ⟨197, .ust⟩, ⟨198, .pkt⟩, ⟨199, .pkt⟩, ⟨200, .ust⟩, ⟨201, .ust⟩, ⟨202, .ust⟩, ⟨203, .art⟩, ⟨204, .art⟩, ⟨205, .ust⟩, ⟨206, .ust⟩, ⟨207, .ust⟩, ⟨208, .ust⟩, ⟨209, .ust⟩, ⟨210, .ust⟩, ⟨211, .ust⟩, ⟨212, .ust⟩, ⟨213, .art⟩, ⟨214, .ust⟩, ⟨215, .ust⟩, ⟨216, .ust⟩, ⟨217, .art⟩, ⟨218, .ust⟩, ⟨219, .art⟩, ⟨220, .art⟩, ⟨221, .ust⟩, ⟨222, .ust⟩, ⟨223, .art⟩, ⟨224, .ust⟩, ⟨225, .ust⟩, ⟨226, .pkt⟩, ⟨227, .pkt⟩, ⟨228, .ust⟩, ⟨229, .ust⟩, ⟨230, .art⟩, ⟨231, .art⟩, ⟨232, .ust⟩, ⟨233, .ust⟩, ⟨234, .ust⟩, ⟨235, .ust⟩, ⟨236, .pkt⟩, ⟨237, .pkt⟩, ⟨238, .lit⟩, ⟨239, .lit⟩, ⟨240, .ust⟩, ⟨241, .pkt⟩, ⟨242, .pkt⟩, ⟨243, .art⟩, ⟨244, .ust⟩, ⟨245, .pkt⟩, ⟨246, .pkt⟩, ⟨247, .pkt⟩, ⟨248, .ust⟩, ⟨249, .ust⟩, ⟨250, .ust⟩, ⟨251, .art⟩, ⟨252, .art⟩, ⟨253, .art⟩]
  refs := [⟨74, 26⟩, ⟨78, 26⟩, ⟨78, 26⟩, ⟨98, 26⟩, ⟨51, 27⟩, ⟨63, 27⟩, ⟨137, 27⟩, ⟨126, 28⟩, ⟨140, 28⟩, ⟨66, 29⟩, ⟨119, 29⟩, ⟨127, 29⟩, ⟨136, 29⟩, ⟨51, 33⟩, ⟨74, 33⟩, ⟨78, 33⟩, ⟨78, 33⟩, ⟨98, 33⟩, ⟨74, 55⟩, ⟨31, 58⟩, ⟨33, 58⟩, ⟨51, 58⟩, ⟨70, 58⟩, ⟨74, 58⟩, ⟨100, 58⟩, ⟨137, 58⟩, ⟨245, 58⟩, ⟨246, 58⟩, ⟨247, 58⟩, ⟨83, 61⟩, ⟨40, 64⟩, ⟨38, 73⟩, ⟨44, 73⟩, ⟨45, 73⟩, ⟨98, 73⟩, ⟨111, 73⟩, ⟨192, 73⟩, ⟨211, 73⟩, ⟨93, 78⟩, ⟨78, 92⟩, ⟨70, 93⟩, ⟨91, 129⟩, ⟨226, 129⟩, ⟨252, 142⟩, ⟨252, 165⟩, ⟨211, 177⟩, ⟨145, 185⟩, ⟨206, 185⟩, ⟨207, 185⟩, ⟨205, 202⟩, ⟨110, 217⟩, ⟨146, 217⟩, ⟨110, 219⟩, ⟨146, 219⟩, ⟨221, 219⟩, ⟨230, 219⟩, ⟨232, 219⟩, ⟨233, 219⟩, ⟨240, 219⟩, ⟨110, 223⟩, ⟨146, 223⟩, ⟨232, 224⟩, ⟨233, 224⟩, ⟨240, 224⟩, ⟨230, 229⟩]
  repealed := [69, 179, 180, 181, 182, 183, 194, 200, 203]
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214, 215, 216, 217, 218, 219, 220, 221, 222, 223, 224, 225, 226, 227, 228, 229, 230, 231, 232, 233, 234, 235, 236, 237, 238, 239, 240, 241, 242, 243, 244, 245, 246, 247, 248, 249, 250, 251, 252, 253]

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := [⟨65, 254⟩, ⟨117, 254⟩, ⟨124, 254⟩, ⟨135, 254⟩, ⟨221, 255⟩, ⟨230, 255⟩, ⟨232, 255⟩, ⟨233, 255⟩, ⟨240, 255⟩]
-- usterka: art. 6 ust. 2 pkt 2 lit. c -> art. 3 ust. 1 pkt 2
-- usterka: art. 11 ust. 1 pkt 2 lit. b -> art. 3 ust. 1 pkt 2
-- usterka: art. 11 ust. 2 pkt 2 -> art. 3 ust. 1 pkt 2
-- usterka: art. 12 ust. 1 pkt 6 -> art. 3 ust. 1 pkt 2
-- usterka: art. 21 ust. 1 -> art. 19 ust. 1
-- usterka: art. 22a -> art. 19 ust. 1
-- usterka: art. 23 ust. 1 -> art. 19 ust. 1
-- usterka: art. 23 ust. 2 -> art. 19 ust. 1
-- usterka: art. 23 ust. 5 -> art. 19 ust. 1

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

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults⟩

end PlLaw.Acts.DU_2015_1925

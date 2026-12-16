import PlLaw.Ext

/-! DU/1990/171: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1990_171
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1967/220" => .uchylony
  | "DU/1974/141" => .obowiazujacy
  | "DU/1985/170" => .uchylony
  | "DU/1985/181" => .uchylony
  | "DU/1989/163" => .obowiazujacy
  | "DU/1990/180" => .uchylony
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/883" => .uchylony
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/549" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2003/1176" => .obowiazujacy
  | "DU/2004/177" => .uchylony
  | "DU/2004/1800" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2005/1365" => .uchylony
  | "DU/2005/1411" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2010/857" => .obowiazujacy
  | "DU/2011/1371" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2013/1635" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2013/628" => .obowiazujacy
  | "DU/2014/24" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨65, "DU/1998/578"⟩, ⟨66, "DU/1998/578"⟩, ⟨145, "DU/2013/1650"⟩, ⟨145, "DU/2003/1176"⟩, ⟨147, "DU/1999/549"⟩, ⟨192, "DU/2010/1228"⟩, ⟨194, "DU/1997/602"⟩, ⟨204, "DU/2014/24"⟩, ⟨238, "DU/2013/628"⟩, ⟨240, "DU/2013/628"⟩, ⟨241, "DU/2013/628"⟩, ⟨277, "DU/2010/857"⟩, ⟨283, "DU/1997/554"⟩, ⟨284, "DU/2005/1411"⟩, ⟨351, "DU/2011/1371"⟩, ⟨381, "DU/1964/93"⟩, ⟨432, "DU/2012/1529"⟩, ⟨434, "DU/2013/1635"⟩, ⟨468, "DU/2014/24"⟩, ⟨476, "DU/1989/163"⟩, ⟨823, "DU/1998/887"⟩, ⟨829, "DU/1998/1118"⟩, ⟨867, "DU/1974/141"⟩, ⟨1029, "DU/1974/141"⟩, ⟨1030, "DU/1974/141"⟩, ⟨1031, "DU/1999/636"⟩, ⟨1116, "DU/1974/141"⟩, ⟨1117, "DU/1974/141"⟩, ⟨1124, "DU/1999/636"⟩, ⟨1154, "DU/1999/636"⟩, ⟨1560, "DU/1974/141"⟩, ⟨1571, "DU/2004/2135"⟩, ⟨1592, "DU/2011/1371"⟩, ⟨1593, "DU/2011/1371"⟩, ⟨1596, "DU/2011/1371"⟩, ⟨1597, "DU/2011/1371"⟩, ⟨1599, "DU/1997/602"⟩, ⟨1600, "DU/2011/1371"⟩, ⟨1601, "DU/2011/1371"⟩, ⟨1608, "DU/2011/1371"⟩, ⟨1633, "DU/2010/618"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨25, "DU/2005/1365"⟩, ⟨26, "DU/1985/170"⟩, ⟨191, "DU/1997/883"⟩, ⟨353, "DU/1997/883"⟩, ⟨387, "DU/1997/883"⟩, ⟨411, "DU/2004/1800"⟩, ⟨444, "DU/1997/883"⟩, ⟨475, "DU/2004/1800"⟩, ⟨479, "DU/1997/883"⟩, ⟨482, "DU/1997/883"⟩, ⟨567, "DU/1967/220"⟩, ⟨575, "DU/1967/220"⟩, ⟨803, "DU/2004/177"⟩, ⟨1627, "DU/1985/181"⟩, ⟨1659, "DU/1990/180"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1990_171

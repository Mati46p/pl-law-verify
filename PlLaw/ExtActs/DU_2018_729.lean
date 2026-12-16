import PlLaw.Ext

/-! DU/2018/729: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_729
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/724" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2011/235" => .obowiazujacy
  | "DU/2013/628" => .obowiazujacy
  | "DU/2014/1822" => .obowiazujacy
  | "DU/2014/616" => .obowiazujacy
  | "DU/2018/730" => .obowiazujacy
  | "DU/2024/1871" => .obowiazujacy
  | "DU/2025/179" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨38, "DU/1982/214"⟩, ⟨39, "DU/1982/214"⟩, ⟨107, "DU/1997/555"⟩, ⟨113, "DU/1997/555"⟩, ⟨114, "DU/1997/555"⟩, ⟨170, "DU/2013/628"⟩, ⟨171, "DU/2013/628"⟩, ⟨172, "DU/2013/628"⟩, ⟨188, "DU/2006/1592"⟩, ⟨196, "DU/2014/1822"⟩, ⟨340, "DU/2010/1228"⟩, ⟨368, "DU/1997/679"⟩, ⟨376, "DU/1997/679"⟩, ⟨476, "DU/1997/679"⟩, ⟨515, "DU/1982/230"⟩, ⟨574, "DU/1974/141"⟩, ⟨575, "DU/1974/141"⟩, ⟨576, "DU/1974/141"⟩, ⟨578, "DU/1974/141"⟩, ⟨579, "DU/1974/141"⟩, ⟨582, "DU/1974/141"⟩, ⟨586, "DU/1974/141"⟩, ⟨606, "DU/1974/141"⟩, ⟨621, "DU/1997/553"⟩, ⟨623, "DU/1994/214"⟩, ⟨623, "DU/1998/887"⟩, ⟨624, "DU/1998/887"⟩, ⟨626, "DU/1998/1118"⟩, ⟨627, "DU/1998/887"⟩, ⟨633, "DU/1998/1118"⟩, ⟨636, "DU/1974/141"⟩, ⟨685, "DU/1974/141"⟩, ⟨689, "DU/1974/141"⟩, ⟨867, "DU/1994/214"⟩, ⟨887, "DU/1974/141"⟩, ⟨888, "DU/1974/141"⟩, ⟨889, "DU/1974/141"⟩, ⟨890, "DU/1974/141"⟩, ⟨891, "DU/1974/141"⟩, ⟨892, "DU/1974/141"⟩, ⟨896, "DU/2003/2255"⟩, ⟨900, "DU/1999/636"⟩, ⟨905, "DU/2011/235"⟩, ⟨927, "DU/2014/616"⟩, ⟨930, "DU/1964/296"⟩, ⟨932, "DU/1999/636"⟩, ⟨933, "DU/1999/636"⟩, ⟨1172, "DU/1997/555"⟩, ⟨1291, "DU/1997/555"⟩, ⟨1313, "DU/1997/555"⟩, ⟨1342, "DU/1994/214"⟩, ⟨1361, "DU/1997/724"⟩, ⟨1383, "DU/1997/724"⟩, ⟨1386, "DU/1964/93"⟩, ⟨1394, "DU/1997/724"⟩, ⟨1415, "DU/2002/1679"⟩, ⟨1416, "DU/2018/730"⟩, ⟨1417, "DU/2025/179"⟩, ⟨1419, "DU/2024/1871"⟩, ⟨1424, "DU/2018/730"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_729

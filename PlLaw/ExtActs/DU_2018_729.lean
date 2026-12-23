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
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨38, "DU/1982/214"⟩, ⟨39, "DU/1982/214"⟩, ⟨106, "DU/1997/555"⟩, ⟨112, "DU/1997/555"⟩, ⟨113, "DU/1997/555"⟩, ⟨168, "DU/2013/628"⟩, ⟨169, "DU/2013/628"⟩, ⟨170, "DU/2013/628"⟩, ⟨186, "DU/2006/1592"⟩, ⟨194, "DU/2014/1822"⟩, ⟨338, "DU/2010/1228"⟩, ⟨366, "DU/1997/679"⟩, ⟨369, "DU/2010/1228"⟩, ⟨374, "DU/1997/679"⟩, ⟨473, "DU/1997/679"⟩, ⟨512, "DU/1982/230"⟩, ⟨569, "DU/1974/141"⟩, ⟨570, "DU/1974/141"⟩, ⟨571, "DU/1974/141"⟩, ⟨573, "DU/1974/141"⟩, ⟨574, "DU/1974/141"⟩, ⟨577, "DU/1974/141"⟩, ⟨581, "DU/1974/141"⟩, ⟨599, "DU/1974/141"⟩, ⟨614, "DU/1997/553"⟩, ⟨616, "DU/1994/214"⟩, ⟨616, "DU/1998/887"⟩, ⟨617, "DU/1998/887"⟩, ⟨619, "DU/1998/1118"⟩, ⟨620, "DU/1998/887"⟩, ⟨626, "DU/1998/1118"⟩, ⟨629, "DU/1974/141"⟩, ⟨678, "DU/1974/141"⟩, ⟨682, "DU/1974/141"⟩, ⟨830, "DU/1994/214"⟩, ⟨857, "DU/1994/214"⟩, ⟨875, "DU/1998/1118"⟩, ⟨878, "DU/1974/141"⟩, ⟨879, "DU/1974/141"⟩, ⟨880, "DU/1974/141"⟩, ⟨881, "DU/1974/141"⟩, ⟨882, "DU/1974/141"⟩, ⟨883, "DU/1974/141"⟩, ⟨884, "DU/1974/141"⟩, ⟨888, "DU/2003/2255"⟩, ⟨892, "DU/1999/636"⟩, ⟨897, "DU/2011/235"⟩, ⟨918, "DU/2014/616"⟩, ⟨921, "DU/1964/296"⟩, ⟨923, "DU/1999/636"⟩, ⟨924, "DU/1999/636"⟩, ⟨928, "DU/1999/636"⟩, ⟨1159, "DU/1997/555"⟩, ⟨1278, "DU/1997/555"⟩, ⟨1300, "DU/1997/555"⟩, ⟨1329, "DU/1994/214"⟩, ⟨1348, "DU/1997/724"⟩, ⟨1370, "DU/1997/724"⟩, ⟨1373, "DU/1964/93"⟩, ⟨1381, "DU/1997/724"⟩, ⟨1401, "DU/2002/1679"⟩, ⟨1402, "DU/2018/730"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_729

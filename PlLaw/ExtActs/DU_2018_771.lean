import PlLaw.Ext

/-! DU/2018/771: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_771
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/124" => .obowiazujacy
  | "DU/1982/145" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/882" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2004/1843" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2015/1220" => .obowiazujacy
  | "DU/2015/539" => .obowiazujacy
  | "DU/2016/177" => .obowiazujacy
  | "DU/2018/770" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2019/55" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨16, "DU/1964/296"⟩, ⟨22, "DU/1964/296"⟩, ⟨26, "DU/1964/296"⟩, ⟨30, "DU/1964/296"⟩, ⟨32, "DU/1964/296"⟩, ⟨36, "DU/1964/296"⟩, ⟨37, "DU/1964/296"⟩, ⟨66, "DU/1964/296"⟩, ⟨69, "DU/1964/296"⟩, ⟨89, "DU/1964/296"⟩, ⟨91, "DU/1964/296"⟩, ⟨117, "DU/1982/124"⟩, ⟨117, "DU/1982/145"⟩, ⟨139, "DU/2006/1592"⟩, ⟨163, "DU/1997/555"⟩, ⟨166, "DU/1997/555"⟩, ⟨242, "DU/1964/296"⟩, ⟨251, "DU/2005/1538"⟩, ⟨260, "DU/2010/1228"⟩, ⟨268, "DU/1991/350"⟩, ⟨268, "DU/1998/887"⟩, ⟨268, "DU/2004/2135"⟩, ⟨285, "DU/2001/1070"⟩, ⟨300, "DU/1974/141"⟩, ⟨309, "DU/1974/141"⟩, ⟨437, "DU/2002/1679"⟩, ⟨440, "DU/1960/168"⟩, ⟨465, "DU/2019/2019"⟩, ⟨538, "DU/1960/168"⟩, ⟨609, "DU/1964/296"⟩, ⟨619, "DU/1997/555"⟩, ⟨669, "DU/2019/2019"⟩, ⟨709, "DU/1982/124"⟩, ⟨709, "DU/1982/145"⟩, ⟨730, "DU/1964/296"⟩, ⟨794, "DU/1960/168"⟩, ⟨849, "DU/1964/296"⟩, ⟨852, "DU/1964/296"⟩, ⟨853, "DU/1964/296"⟩, ⟨868, "DU/1997/555"⟩, ⟨904, "DU/2018/770"⟩, ⟨905, "DU/2009/1240"⟩, ⟨906, "DU/2018/770"⟩, ⟨909, "DU/1997/926"⟩, ⟨928, "DU/2018/770"⟩, ⟨930, "DU/2018/770"⟩, ⟨943, "DU/2018/770"⟩, ⟨992, "DU/1983/173"⟩, ⟨1001, "DU/1964/296"⟩, ⟨1002, "DU/1964/296"⟩, ⟨1003, "DU/1964/296"⟩, ⟨1008, "DU/1964/296"⟩, ⟨1010, "DU/1964/296"⟩, ⟨1012, "DU/1964/296"⟩, ⟨1037, "DU/1964/296"⟩, ⟨1052, "DU/2001/1070"⟩, ⟨1052, "DU/2016/177"⟩, ⟨1073, "DU/1964/296"⟩, ⟨1074, "DU/1964/296"⟩, ⟨1079, "DU/1964/296"⟩, ⟨1090, "DU/1964/296"⟩, ⟨1117, "DU/1964/296"⟩, ⟨1373, "DU/2019/55"⟩, ⟨1374, "DU/2019/55"⟩, ⟨1384, "DU/1964/296"⟩, ⟨1386, "DU/1964/296"⟩, ⟨1391, "DU/1997/553"⟩, ⟨1392, "DU/1997/555"⟩, ⟨1530, "DU/2004/1843"⟩, ⟨1574, "DU/1964/296"⟩, ⟨1609, "DU/2015/1220"⟩, ⟨1640, "DU/2015/539"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1665, "DU/1997/882"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_771

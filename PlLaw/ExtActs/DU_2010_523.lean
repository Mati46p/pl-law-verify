import PlLaw.Ext

/-! DU/2010/523: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2010_523
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1967/220" => .uchylony
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/124" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1991/234" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1996/283" => .uchylony
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1997/593" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1998/94" => .uchylony
  | "DU/1999/95" => .uchylony
  | "DU/2000/1071" => .uchylony
  | "DU/2000/580" => .obowiazujacy
  | "DU/2001/1403" => .uchylony
  | "DU/2001/854" => .uchylony
  | "DU/2001/953" => .uchylony
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2002/1761" => .uchylony
  | "DU/2004/1317" => .uchylony
  | "DU/2004/177" => .uchylony
  | "DU/2004/2416" => .uchylony
  | "DU/2004/67" => .uchylony
  | "DU/2005/1631" => .uchylony
  | "DU/2006/1011" => .obowiazujacy
  | "DU/2006/1584" => .uchylony
  | "DU/2007/1655" => .uchylony
  | "DU/2008/1458" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2008/292" => .uchylony
  | "DU/2009/1188" => .uchylony
  | "DU/2009/1227" => .uchylony
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/1323" => .uchylony
  | "DU/2009/1375" => .obowiazujacy
  | "DU/2009/1585" => .uchylony
  | "DU/2010/146" => .obowiazujacy
  | "DU/2010/512" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/1997/557"⟩, ⟨46, "DU/2009/1240"⟩, ⟨46, "DU/2010/146"⟩, ⟨227, "DU/2009/432"⟩, ⟨227, "DU/2000/580"⟩, ⟨248, "DU/1997/553"⟩, ⟨249, "DU/1982/124"⟩, ⟨254, "DU/1982/214"⟩, ⟨265, "DU/1991/234"⟩, ⟨588, "DU/1991/234"⟩, ⟨708, "DU/1994/214"⟩, ⟨760, "DU/2006/1011"⟩, ⟨760, "DU/2008/1416"⟩, ⟨760, "DU/2008/1570"⟩, ⟨760, "DU/1997/593"⟩, ⟨781, "DU/1974/141"⟩, ⟨782, "DU/1974/141"⟩, ⟨954, "DU/1991/234"⟩, ⟨975, "DU/1974/141"⟩, ⟨1014, "DU/1974/141"⟩, ⟨1015, "DU/1997/553"⟩, ⟨1029, "DU/2008/1458"⟩, ⟨1029, "DU/2009/1375"⟩, ⟨1029, "DU/1997/679"⟩, ⟨1041, "DU/1997/553"⟩, ⟨1043, "DU/1982/124"⟩, ⟨1044, "DU/1974/141"⟩, ⟨1052, "DU/2009/1690"⟩, ⟨1052, "DU/1998/887"⟩, ⟨1055, "DU/2010/224"⟩, ⟨1055, "DU/1998/1118"⟩, ⟨1176, "DU/1997/553"⟩, ⟨1346, "DU/1960/168"⟩, ⟨1347, "DU/2002/1270"⟩, ⟨1520, "DU/1997/555"⟩, ⟨1658, "DU/1997/555"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨227, "DU/2008/292"⟩, ⟨227, "DU/2009/1323"⟩, ⟨244, "DU/2005/1631"⟩, ⟨244, "DU/1999/95"⟩, ⟨249, "DU/2009/1188"⟩, ⟨254, "DU/2001/953"⟩, ⟨265, "DU/2001/854"⟩, ⟨466, "DU/2004/2416"⟩, ⟨466, "DU/1967/220"⟩, ⟨708, "DU/2004/67"⟩, ⟨760, "DU/2004/1317"⟩, ⟨781, "DU/1998/94"⟩, ⟨953, "DU/2001/1403"⟩, ⟨975, "DU/2010/512"⟩, ⟨1029, "DU/2006/1584"⟩, ⟨1033, "DU/2007/1655"⟩, ⟨1033, "DU/2004/177"⟩, ⟨1052, "DU/2009/1585"⟩, ⟨1055, "DU/2009/1227"⟩, ⟨1346, "DU/2000/1071"⟩, ⟨1722, "DU/2002/1761"⟩, ⟨1722, "DU/1996/283"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_523

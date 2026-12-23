import PlLaw.Ext

/-! DU/2023/412: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_412
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1982/210" => .obowiazujacy
  | "DU/1989/104" => .obowiazujacy
  | "DU/1991/27" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2002/1386" => .obowiazujacy
  | "DU/2003/2273" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/386" => .obowiazujacy
  | "DU/2005/1249" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2005/759" => .obowiazujacy
  | "DU/2007/1033" => .obowiazujacy
  | "DU/2007/427" => .obowiazujacy
  | "DU/2007/589" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2008/634" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2013/455" => .obowiazujacy
  | "DU/2015/308" => .uchylony
  | "DU/2015/349" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2022/1370" => .obowiazujacy
  | "DU/2022/2727" => .obowiazujacy
  | "DU/2023/332" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨58, "DU/1960/168"⟩, ⟨84, "DU/2005/759"⟩, ⟨85, "DU/2003/873"⟩, ⟨97, "DU/2002/1386"⟩, ⟨97, "DU/1960/168"⟩, ⟨154, "DU/2009/1240"⟩, ⟨155, "DU/2009/1240"⟩, ⟨167, "DU/2019/2019"⟩, ⟨221, "DU/1982/210"⟩, ⟨248, "DU/2022/2727"⟩, ⟨259, "DU/2022/2727"⟩, ⟨260, "DU/1964/93"⟩, ⟨277, "DU/2013/455"⟩, ⟨281, "DU/2007/1033"⟩, ⟨293, "DU/2022/2727"⟩, ⟨299, "DU/2022/2727"⟩, ⟨318, "DU/2004/386"⟩, ⟨320, "DU/2004/386"⟩, ⟨329, "DU/2004/386"⟩, ⟨356, "DU/2022/1370"⟩, ⟨358, "DU/2022/1370"⟩, ⟨364, "DU/2015/349"⟩, ⟨365, "DU/2015/349"⟩, ⟨366, "DU/2003/2273"⟩, ⟨367, "DU/2003/2273"⟩, ⟨368, "DU/2007/427"⟩, ⟨369, "DU/2015/349"⟩, ⟨372, "DU/2015/349"⟩, ⟨384, "DU/2022/2727"⟩, ⟨428, "DU/1960/168"⟩, ⟨429, "DU/2008/634"⟩, ⟨436, "DU/2008/634"⟩, ⟨467, "DU/2008/634"⟩, ⟨506, "DU/1960/168"⟩, ⟨508, "DU/1960/168"⟩, ⟨522, "DU/1960/168"⟩, ⟨529, "DU/1960/168"⟩, ⟨531, "DU/1960/168"⟩, ⟨532, "DU/1960/168"⟩, ⟨540, "DU/1960/168"⟩, ⟨586, "DU/2005/565"⟩, ⟨587, "DU/2005/565"⟩, ⟨607, "DU/1964/93"⟩, ⟨607, "DU/2005/1249"⟩, ⟨613, "DU/2008/634"⟩, ⟨615, "DU/2008/634"⟩, ⟨620, "DU/1960/168"⟩, ⟨629, "DU/1960/168"⟩, ⟨633, "DU/1960/168"⟩, ⟨644, "DU/2001/1198"⟩, ⟨644, "DU/2008/1227"⟩, ⟨645, "DU/2001/1198"⟩, ⟨678, "DU/2002/1270"⟩, ⟨689, "DU/2002/1270"⟩, ⟨699, "DU/2002/1270"⟩, ⟨712, "DU/2023/332"⟩, ⟨714, "DU/1964/93"⟩, ⟨717, "DU/2019/2019"⟩, ⟨726, "DU/2002/1270"⟩, ⟨744, "DU/2008/634"⟩, ⟨795, "DU/2022/2727"⟩, ⟨806, "DU/2007/589"⟩, ⟨811, "DU/2007/589"⟩, ⟨815, "DU/2007/589"⟩, ⟨842, "DU/1997/484"⟩, ⟨893, "DU/1991/27"⟩, ⟨1069, "DU/1989/104"⟩, ⟨1072, "DU/1960/168"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1095, "DU/2015/308"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_412

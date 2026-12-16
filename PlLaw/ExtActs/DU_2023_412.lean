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
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/386" => .obowiazujacy
  | "DU/2005/1249" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2005/759" => .obowiazujacy
  | "DU/2007/427" => .obowiazujacy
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
def okRefs : List ExtRef := [⟨58, "DU/1960/168"⟩, ⟨84, "DU/2005/759"⟩, ⟨85, "DU/2003/873"⟩, ⟨96, "DU/2002/1386"⟩, ⟨96, "DU/1960/168"⟩, ⟨144, "DU/2009/1240"⟩, ⟨145, "DU/2009/1240"⟩, ⟨157, "DU/2019/2019"⟩, ⟨213, "DU/1982/210"⟩, ⟨241, "DU/2022/2727"⟩, ⟨253, "DU/2022/2727"⟩, ⟨254, "DU/1964/93"⟩, ⟨270, "DU/2013/455"⟩, ⟨284, "DU/2022/2727"⟩, ⟨290, "DU/2022/2727"⟩, ⟨310, "DU/2004/386"⟩, ⟨312, "DU/2004/386"⟩, ⟨321, "DU/2004/386"⟩, ⟨346, "DU/2022/1370"⟩, ⟨348, "DU/2022/1370"⟩, ⟨354, "DU/2015/349"⟩, ⟨355, "DU/2015/349"⟩, ⟨358, "DU/2015/349"⟩, ⟨370, "DU/2022/2727"⟩, ⟨414, "DU/1960/168"⟩, ⟨421, "DU/2008/634"⟩, ⟨481, "DU/1960/168"⟩, ⟨483, "DU/1960/168"⟩, ⟨497, "DU/1960/168"⟩, ⟨498, "DU/2015/349"⟩, ⟨498, "DU/2007/427"⟩, ⟨504, "DU/1960/168"⟩, ⟨506, "DU/1960/168"⟩, ⟨507, "DU/1960/168"⟩, ⟨516, "DU/1960/168"⟩, ⟨564, "DU/2005/565"⟩, ⟨565, "DU/2005/565"⟩, ⟨586, "DU/1964/93"⟩, ⟨586, "DU/2005/1249"⟩, ⟨592, "DU/2008/634"⟩, ⟨594, "DU/2008/634"⟩, ⟨599, "DU/1960/168"⟩, ⟨609, "DU/1960/168"⟩, ⟨613, "DU/1960/168"⟩, ⟨624, "DU/2001/1198"⟩, ⟨624, "DU/2008/1227"⟩, ⟨625, "DU/2001/1198"⟩, ⟨658, "DU/2002/1270"⟩, ⟨669, "DU/2002/1270"⟩, ⟨679, "DU/2002/1270"⟩, ⟨692, "DU/2023/332"⟩, ⟨694, "DU/1964/93"⟩, ⟨697, "DU/2019/2019"⟩, ⟨706, "DU/2002/1270"⟩, ⟨725, "DU/2008/634"⟩, ⟨776, "DU/2022/2727"⟩, ⟨812, "DU/1997/484"⟩, ⟨863, "DU/1991/27"⟩, ⟨1015, "DU/1989/104"⟩, ⟨1018, "DU/1960/168"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1044, "DU/2015/308"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_412

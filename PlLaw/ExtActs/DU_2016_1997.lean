import PlLaw.Ext

/-! DU/2016/1997: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_1997
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1982/210" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/117" => .uchylony
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/883" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/938" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1216" => .uchylony
  | "DU/2001/1351" => .obowiazujacy
  | "DU/2002/1178" => .obowiazujacy
  | "DU/2004/1807" => .uchylony
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2008/1109" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2011/715" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨18, "DU/1997/939"⟩, ⟨37, "DU/1994/591"⟩, ⟨47, "DU/2011/715"⟩, ⟨72, "DU/2001/1351"⟩, ⟨119, "DU/2012/855"⟩, ⟨124, "DU/2008/1109"⟩, ⟨136, "DU/1997/938"⟩, ⟨170, "DU/2006/1119"⟩, ⟨183, "DU/1964/93"⟩, ⟨252, "DU/1966/151"⟩, ⟨328, "DU/1960/168"⟩, ⟨619, "DU/1997/926"⟩, ⟨623, "DU/1998/1118"⟩, ⟨625, "DU/1998/887"⟩, ⟨678, "DU/1997/553"⟩, ⟨787, "DU/1964/93"⟩, ⟨964, "DU/2002/1178"⟩, ⟨1052, "DU/2000/1037"⟩, ⟨1052, "DU/1982/210"⟩, ⟨1061, "DU/1960/168"⟩, ⟨1179, "DU/1960/168"⟩, ⟨1208, "DU/1966/151"⟩, ⟨1255, "DU/2011/1175"⟩, ⟨1366, "DU/2000/1037"⟩, ⟨1372, "DU/2000/1037"⟩, ⟨1403, "DU/2002/1178"⟩, ⟨1450, "DU/1960/168"⟩, ⟨1769, "DU/1997/939"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨51, "DU/2004/1807"⟩, ⟨205, "DU/1997/883"⟩, ⟨619, "DU/1997/117"⟩, ⟨689, "DU/2000/1216"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_1997

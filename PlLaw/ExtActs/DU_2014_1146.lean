import PlLaw.Ext

/-! DU/2014/1146: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2014_1146
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2003/1608" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2005/759" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2015/1240" => .obowiazujacy
  | "DU/2015/378" => .obowiazujacy
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/2006/1658"⟩, ⟨23, "DU/2006/1658"⟩, ⟨25, "DU/2006/1658"⟩, ⟨35, "DU/2009/1240"⟩, ⟨36, "DU/2009/1240"⟩, ⟨42, "DU/2009/1240"⟩, ⟨44, "DU/2009/1240"⟩, ⟨73, "DU/2005/759"⟩, ⟨74, "DU/2015/1240"⟩, ⟨75, "DU/2003/873"⟩, ⟨93, "DU/2009/1240"⟩, ⟨98, "DU/2009/1240"⟩, ⟨99, "DU/2009/1240"⟩, ⟨100, "DU/2009/1240"⟩, ⟨107, "DU/2009/1240"⟩, ⟨108, "DU/2009/1240"⟩, ⟨111, "DU/2009/1240"⟩, ⟨112, "DU/2009/1240"⟩, ⟨144, "DU/2005/759"⟩, ⟨145, "DU/2015/1240"⟩, ⟨152, "DU/2003/873"⟩, ⟨157, "DU/2003/873"⟩, ⟨158, "DU/2003/873"⟩, ⟨177, "DU/1960/168"⟩, ⟨205, "DU/1960/168"⟩, ⟨214, "DU/1960/168"⟩, ⟨215, "DU/1960/168"⟩, ⟨271, "DU/2004/535"⟩, ⟨283, "DU/1960/168"⟩, ⟨290, "DU/2009/1240"⟩, ⟨324, "DU/2004/1291"⟩, ⟨339, "DU/2006/1658"⟩, ⟨345, "DU/1997/484"⟩, ⟨352, "DU/2006/1658"⟩, ⟨373, "DU/2006/1658"⟩, ⟨384, "DU/1990/95"⟩, ⟨400, "DU/2006/1658"⟩, ⟨404, "DU/2015/378"⟩, ⟨411, "DU/2019/2019"⟩, ⟨418, "DU/2019/2019"⟩, ⟨467, "DU/2001/1198"⟩, ⟨468, "DU/2001/1198"⟩, ⟨473, "DU/2019/2019"⟩, ⟨476, "DU/2019/2019"⟩, ⟨477, "DU/2019/2019"⟩, ⟨525, "DU/1960/168"⟩, ⟨534, "DU/2003/1608"⟩, ⟨543, "DU/1960/168"⟩, ⟨578, "DU/1960/168"⟩, ⟨648, "DU/1960/168"⟩, ⟨650, "DU/2002/1270"⟩, ⟨677, "DU/2002/1270"⟩, ⟨684, "DU/1960/168"⟩, ⟨700, "DU/1960/168"⟩, ⟨723, "DU/2016/1579"⟩, ⟨727, "DU/1998/887"⟩, ⟨728, "DU/2005/565"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2014_1146

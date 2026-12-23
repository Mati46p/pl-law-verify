import PlLaw.Ext

/-! DU/2009/340: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_340
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1995/78" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2005/1399" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2015/1322" => .obowiazujacy
  | "DU/2015/1777" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨5, "DU/2015/1322"⟩, ⟨8, "DU/2002/1112"⟩, ⟨9, "DU/2002/1112"⟩, ⟨10, "DU/2002/1112"⟩, ⟨28, "DU/1994/414"⟩, ⟨29, "DU/1991/131"⟩, ⟨30, "DU/2008/1227"⟩, ⟨31, "DU/2008/1227"⟩, ⟨32, "DU/2002/1112"⟩, ⟨37, "DU/2005/1399"⟩, ⟨47, "DU/2002/1112"⟩, ⟨50, "DU/2017/1566"⟩, ⟨79, "DU/1997/741"⟩, ⟨85, "DU/2008/1227"⟩, ⟨88, "DU/1966/151"⟩, ⟨95, "DU/1960/168"⟩, ⟨96, "DU/1960/168"⟩, ⟨99, "DU/2008/1227"⟩, ⟨100, "DU/2008/1227"⟩, ⟨101, "DU/1994/414"⟩, ⟨103, "DU/1991/444"⟩, ⟨103, "DU/2002/1112"⟩, ⟨105, "DU/2002/1112"⟩, ⟨106, "DU/2002/1112"⟩, ⟨106, "DU/2004/880"⟩, ⟨107, "DU/1995/78"⟩, ⟨109, "DU/1966/151"⟩, ⟨112, "DU/2003/717"⟩, ⟨112, "DU/2015/1777"⟩, ⟨113, "DU/1960/168"⟩, ⟨114, "DU/1997/741"⟩, ⟨124, "DU/1997/741"⟩, ⟨135, "DU/2002/1112"⟩, ⟨140, "DU/1994/414"⟩, ⟨152, "DU/2002/1112"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_340

import PlLaw.Ext

/-! DU/2016/1165: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_1165
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1985/49" => .obowiazujacy
  | "DU/1991/442" => .uchylony
  | "DU/1994/414" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/2000/1321" => .obowiazujacy
  | "DU/2002/1661" => .obowiazujacy
  | "DU/2004/1807" => .uchylony
  | "DU/2006/1199" => .obowiazujacy
  | "DU/2006/1200" => .obowiazujacy
  | "DU/2007/343" => .obowiazujacy
  | "DU/2007/589" => .obowiazujacy
  | "DU/2009/1323" => .uchylony
  | "DU/2011/1367" => .obowiazujacy
  | "DU/2016/1052" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/348"⟩, ⟨85, "DU/1985/49"⟩, ⟨87, "DU/1994/414"⟩, ⟨92, "DU/2000/1321"⟩, ⟨95, "DU/2002/1661"⟩, ⟨102, "DU/2006/1199"⟩, ⟨112, "DU/2006/1200"⟩, ⟨118, "DU/2007/343"⟩, ⟨211, "DU/2007/589"⟩, ⟨213, "DU/2011/1367"⟩, ⟨214, "DU/2016/1052"⟩, ⟨222, "DU/1960/168"⟩, ⟨245, "DU/1960/168"⟩, ⟨270, "DU/1960/168"⟩, ⟨282, "DU/2016/1052"⟩, ⟨283, "DU/2016/1052"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨86, "DU/1991/442"⟩, ⟨96, "DU/2004/1807"⟩, ⟨212, "DU/2009/1323"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_1165

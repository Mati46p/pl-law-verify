import PlLaw.Ext

/-! DU/2011/1208: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_1208
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/348" => .obowiazujacy
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2004/386" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2006/1199" => .obowiazujacy
  | "DU/2006/625" => .uchylony
  | "DU/2007/1702" => .uchylony
  | "DU/2007/343" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2010/284" => .uchylony
  | "DU/2011/1016" => .obowiazujacy
  | "DU/2011/626" => .uchylony
  | "DU/2011/690" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/348"⟩, ⟨42, "DU/2000/1099"⟩, ⟨43, "DU/2004/386"⟩, ⟨44, "DU/2006/1119"⟩, ⟨45, "DU/2006/1199"⟩, ⟨49, "DU/2007/343"⟩, ⟨50, "DU/2011/1016"⟩, ⟨50, "DU/2009/11"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2006/625"⟩, ⟨42, "DU/2010/284"⟩, ⟨43, "DU/2007/1702"⟩, ⟨50, "DU/2011/626"⟩, ⟨50, "DU/2011/690"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_1208

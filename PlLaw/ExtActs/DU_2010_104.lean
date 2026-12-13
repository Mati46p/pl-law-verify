import PlLaw.Ext

/-! DU/2010/104: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2010_104
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/348" => .obowiazujacy
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2005/1019" => .uchylony
  | "DU/2006/1199" => .obowiazujacy
  | "DU/2006/625" => .uchylony
  | "DU/2007/217" => .uchylony
  | "DU/2007/666" => .obowiazujacy
  | "DU/2008/150" => .uchylony
  | "DU/2009/11" => .obowiazujacy
  | "DU/2009/1323" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/348"⟩, ⟨110, "DU/2000/1099"⟩, ⟨124, "DU/2001/627"⟩, ⟨127, "DU/2006/1199"⟩, ⟨127, "DU/2007/666"⟩, ⟨127, "DU/2009/11"⟩, ⟨128, "DU/2009/11"⟩, ⟨128, "DU/2009/819"⟩, ⟨128, "DU/2009/1667"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2006/625"⟩, ⟨110, "DU/2005/1019"⟩, ⟨124, "DU/2008/150"⟩, ⟨127, "DU/2007/217"⟩, ⟨128, "DU/2009/1323"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_104

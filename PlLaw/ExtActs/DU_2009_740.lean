import PlLaw.Ext

/-! DU/2009/740: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_740
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/1409" => .uchylony
  | "DU/2001/473" => .uchylony
  | "DU/2001/636" => .obowiazujacy
  | "DU/2001/638" => .uchylony
  | "DU/2003/2275" => .uchylony
  | "DU/2004/1807" => .uchylony
  | "DU/2004/2441" => .uchylony
  | "DU/2007/1095" => .uchylony
  | "DU/2008/1344" => .obowiazujacy
  | "DU/2008/1651" => .obowiazujacy
  | "DU/2008/848" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨30, "DU/2001/636"⟩, ⟨105, "DU/2001/636"⟩, ⟨181, "DU/2008/1344"⟩, ⟨181, "DU/2008/1651"⟩, ⟨181, "DU/2001/1148"⟩, ⟨184, "DU/2001/636"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨7, "DU/2003/2275"⟩, ⟨8, "DU/2001/638"⟩, ⟨11, "DU/2007/1095"⟩, ⟨11, "DU/2004/1807"⟩, ⟨30, "DU/2004/2441"⟩, ⟨181, "DU/2008/848"⟩, ⟨183, "DU/2001/473"⟩, ⟨184, "DU/2004/2441"⟩, ⟨197, "DU/2001/1409"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_740

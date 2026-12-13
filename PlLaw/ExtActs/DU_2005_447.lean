import PlLaw.Ext

/-! DU/2005/447: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_447
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2000/960" => .uchylony
  | "DU/2003/1151" => .uchylony
  | "DU/2003/1152" => .obowiazujacy
  | "DU/2003/1153" => .obowiazujacy
  | "DU/2003/1154" => .uchylony
  | "DU/2003/1651" => .obowiazujacy
  | "DU/2004/2532" => .uchylony
  | "DU/2004/870" => .obowiazujacy
  | "DU/2004/891" => .obowiazujacy
  | "DU/2004/959" => .obowiazujacy
  | "DU/2005/115" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2004/959"⟩, ⟨72, "DU/2005/115"⟩, ⟨73, "DU/2004/870"⟩, ⟨73, "DU/2004/959"⟩, ⟨74, "DU/2003/1153"⟩, ⟨74, "DU/2003/1651"⟩, ⟨74, "DU/2004/891"⟩, ⟨74, "DU/2004/959"⟩, ⟨74, "DU/2003/1152"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2003/1154"⟩, ⟨72, "DU/2004/2532"⟩, ⟨72, "DU/2000/960"⟩, ⟨73, "DU/2003/1151"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_447

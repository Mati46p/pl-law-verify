import PlLaw.Ext

/-! DU/2014/1133: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2014_1133
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/464" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2004/1807" => .uchylony
  | "DU/2004/880" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2011/981"⟩, ⟨159, "DU/1991/464"⟩, ⟨163, "DU/2011/981"⟩, ⟨164, "DU/1994/414"⟩, ⟨168, "DU/1997/939"⟩, ⟨170, "DU/2011/981"⟩, ⟨171, "DU/2003/717"⟩, ⟨180, "DU/2008/1227"⟩, ⟨183, "DU/2004/880"⟩, ⟨187, "DU/2011/981"⟩, ⟨199, "DU/2011/981"⟩, ⟨381, "DU/1991/464"⟩, ⟨381, "DU/2003/717"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨179, "DU/2004/1807"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2014_1133

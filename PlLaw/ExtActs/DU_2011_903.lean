import PlLaw.Ext

/-! DU/2011/903: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_903
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1993/34" => .obowiazujacy
  | "DU/1994/83" => .obowiazujacy
  | "DU/2000/271" => .uchylony
  | "DU/2024/1221" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨5, "DU/2024/1221"⟩, ⟨6, "DU/1993/34"⟩, ⟨7, "DU/2024/1221"⟩, ⟨9, "DU/2024/1221"⟩, ⟨10, "DU/2024/1221"⟩, ⟨17, "DU/1993/34"⟩, ⟨23, "DU/1994/83"⟩, ⟨25, "DU/2024/1221"⟩, ⟨35, "DU/2024/1221"⟩, ⟨36, "DU/2024/1221"⟩, ⟨39, "DU/2024/1221"⟩, ⟨48, "DU/2024/1221"⟩, ⟨49, "DU/2024/1221"⟩, ⟨50, "DU/2024/1221"⟩, ⟨62, "DU/1993/34"⟩, ⟨99, "DU/1960/168"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨27, "DU/2000/271"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_903

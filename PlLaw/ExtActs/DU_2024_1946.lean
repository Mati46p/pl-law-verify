import PlLaw.Ext

/-! DU/2024/1946: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2024_1946
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/627" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2006/1199" => .obowiazujacy
  | "DU/2006/1200" => .obowiazujacy
  | "DU/2016/831" => .obowiazujacy
  | "DU/2024/1047" => .uchylony
  | "DU/2024/1209" => .uchylony
  | "DU/2024/1940" => .obowiazujacy
  | "DU/2024/20" => .uchylony
  | "DU/2024/321" => .uchylony
  | "DU/2024/54" => .uchylony
  | "DU/2024/834" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1994/627"⟩, ⟨1, "DU/2001/627"⟩, ⟨2, "DU/2024/834"⟩, ⟨2, "DU/2006/1199"⟩, ⟨3, "DU/2024/1940"⟩, ⟨3, "DU/2006/1200"⟩, ⟨4, "DU/2016/831"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2024/321"⟩, ⟨1, "DU/2024/54"⟩, ⟨2, "DU/2024/20"⟩, ⟨3, "DU/2024/1209"⟩, ⟨4, "DU/2024/1047"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_1946

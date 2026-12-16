import PlLaw.Ext

/-! DU/1999/884: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1999_884
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1999/884" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2005/1365" => .uchylony
  | "DU/2017/1523" => .uchylony
  | "DU/2017/2183" => .uchylony
  | "DU/2018/1669" => .obowiazujacy
  | "DU/2018/2243" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2018/2243"⟩, ⟨0, "DU/1999/884"⟩, ⟨0, "DU/2000/718"⟩, ⟨1, "DU/2018/1397"⟩, ⟨2, "DU/2018/1669"⟩, ⟨4, "DU/2018/1397"⟩, ⟨5, "DU/2018/1669"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/1523"⟩, ⟨12, "DU/2017/2183"⟩, ⟨12, "DU/2005/1365"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1999_884

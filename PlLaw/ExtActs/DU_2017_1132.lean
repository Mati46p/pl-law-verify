import PlLaw.Ext

/-! DU/2017/1132: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_1132
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1993/211" => .obowiazujacy
  | "DU/2007/331" => .obowiazujacy
  | "DU/2017/1132" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/2007/331"⟩, ⟨3, "DU/2007/331"⟩, ⟨7, "DU/2007/331"⟩, ⟨29, "DU/1964/93"⟩, ⟨31, "DU/1964/93"⟩, ⟨36, "DU/1964/93"⟩, ⟨42, "DU/1964/93"⟩, ⟨109, "DU/1964/296"⟩, ⟨110, "DU/1964/93"⟩, ⟨111, "DU/1993/211"⟩, ⟨112, "DU/2017/1132"⟩, ⟨113, "DU/1964/93"⟩, ⟨113, "DU/2017/1132"⟩, ⟨114, "DU/2007/331"⟩, ⟨115, "DU/2017/1132"⟩, ⟨116, "DU/2017/1132"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_1132

import PlLaw.Ext

/-! DU/1995/78: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1995_78
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/79" => .uchylony
  | "DU/1984/185" => .uchylony
  | "DU/1988/169" => .uchylony
  | "DU/1990/198" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/446" => .uchylony
  | "DU/1991/494" => .obowiazujacy
  | "DU/1994/96" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨276, "DU/1990/198"⟩, ⟨276, "DU/1991/444"⟩, ⟨276, "DU/1991/494"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨256, "DU/1982/79"⟩, ⟨276, "DU/1982/79"⟩, ⟨276, "DU/1984/185"⟩, ⟨276, "DU/1988/169"⟩, ⟨276, "DU/1991/446"⟩, ⟨276, "DU/1994/96"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1995_78

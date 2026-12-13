import PlLaw.Ext

/-! DU/1995/480: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1995_480
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1946/17" => .obowiazujacy
  | "DU/1946/389" => .uchylony
  | "DU/1946/394" => .obowiazujacy
  | "DU/1958/224" => .uchylony
  | "DU/1969/95" => .uchylony
  | "DU/1990/191" => .obowiazujacy
  | "DU/1990/253" => .obowiazujacy
  | "DU/1990/541" => .obowiazujacy
  | "DU/1991/151" => .obowiazujacy
  | "DU/1992/20" => .obowiazujacy
  | "DU/1993/180" => .obowiazujacy
  | "DU/1993/34" => .obowiazujacy
  | "DU/1994/285" => .obowiazujacy
  | "DU/1994/3" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨126, "DU/1993/34"⟩, ⟨126, "DU/1995/335"⟩, ⟨179, "DU/1946/17"⟩, ⟨179, "DU/1946/394"⟩, ⟨181, "DU/1990/191"⟩, ⟨181, "DU/1990/253"⟩, ⟨181, "DU/1990/541"⟩, ⟨181, "DU/1991/151"⟩, ⟨181, "DU/1992/20"⟩, ⟨181, "DU/1993/180"⟩, ⟨181, "DU/1994/3"⟩, ⟨181, "DU/1994/285"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨179, "DU/1946/389"⟩, ⟨179, "DU/1958/224"⟩, ⟨179, "DU/1969/95"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1995_480

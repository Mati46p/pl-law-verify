import PlLaw.Ext

/-! DU/1996/32: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1996_32
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/210" => .obowiazujacy
  | "DU/1989/440" => .obowiazujacy
  | "DU/1992/85" => .obowiazujacy
  | "DU/1993/181" => .obowiazujacy
  | "DU/1994/509" => .uchylony
  | "DU/1995/288" => .uchylony
  | "DU/1995/433" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨39, "DU/1995/433"⟩, ⟨39, "DU/1995/654"⟩, ⟨47, "DU/1995/654"⟩, ⟨47, "DU/1982/210"⟩, ⟨48, "DU/1989/440"⟩, ⟨48, "DU/1992/85"⟩, ⟨48, "DU/1993/181"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨39, "DU/1994/509"⟩, ⟨47, "DU/1995/288"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1996_32

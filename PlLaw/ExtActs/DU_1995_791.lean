import PlLaw.Ext

/-! DU/1995/791: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1995_791
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1981/122" => .obowiazujacy
  | "DU/1989/10" => .obowiazujacy
  | "DU/1991/329" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/1991/80" => .uchylony
  | "DU/1992/27" => .uchylony
  | "DU/1993/82" => .obowiazujacy
  | "DU/1994/3" => .obowiazujacy
  | "DU/1994/368" => .uchylony
  | "DU/1994/547" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1995/2" => .uchylony
  | "DU/1995/474" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1993/82"⟩, ⟨0, "DU/1994/591"⟩, ⟨0, "DU/1989/10"⟩, ⟨10, "DU/1991/329"⟩, ⟨10, "DU/1991/444"⟩, ⟨10, "DU/1991/464"⟩, ⟨10, "DU/1993/82"⟩, ⟨10, "DU/1993/280"⟩, ⟨10, "DU/1994/3"⟩, ⟨10, "DU/1994/547"⟩, ⟨10, "DU/1981/122"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1992/27"⟩, ⟨10, "DU/1991/80"⟩, ⟨10, "DU/1994/368"⟩, ⟨10, "DU/1995/2"⟩, ⟨10, "DU/1995/474"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1995_791

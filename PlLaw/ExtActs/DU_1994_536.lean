import PlLaw.Ext

/-! DU/1994/536: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1994_536
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/52" => .uchylony
  | "DU/1984/272" => .obowiazujacy
  | "DU/1988/195" => .uchylony
  | "DU/1990/198" => .obowiazujacy
  | "DU/1991/442" => .uchylony
  | "DU/1991/462" => .obowiazujacy
  | "DU/1993/50" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1984/272"⟩, ⟨0, "DU/1991/462"⟩, ⟨42, "DU/1990/198"⟩, ⟨46, "DU/1984/272"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨42, "DU/1988/195"⟩, ⟨42, "DU/1991/442"⟩, ⟨42, "DU/1993/50"⟩, ⟨42, "DU/1982/52"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1994_536

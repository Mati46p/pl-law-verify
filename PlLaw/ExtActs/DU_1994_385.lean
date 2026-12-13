import PlLaw.Ext

/-! DU/1994/385: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1994_385
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1983/32" => .uchylony
  | "DU/1986/202" => .uchylony
  | "DU/1989/137" => .uchylony
  | "DU/1989/192" => .obowiazujacy
  | "DU/1989/441" => .uchylony
  | "DU/1990/206" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/450" => .uchylony
  | "DU/1991/474" => .obowiazujacy
  | "DU/1992/84" => .obowiazujacy
  | "DU/1993/202" => .uchylony
  | "DU/1993/583" => .uchylony
  | "DU/1993/602" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1989/192"⟩, ⟨0, "DU/1990/206"⟩, ⟨15, "DU/1992/84"⟩, ⟨15, "DU/1993/602"⟩, ⟨38, "DU/1990/206"⟩, ⟨38, "DU/1991/24"⟩, ⟨38, "DU/1991/474"⟩, ⟨39, "DU/1992/84"⟩, ⟨39, "DU/1993/602"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1983/32"⟩, ⟨0, "DU/1991/450"⟩, ⟨15, "DU/1991/450"⟩, ⟨15, "DU/1993/583"⟩, ⟨38, "DU/1989/137"⟩, ⟨38, "DU/1989/441"⟩, ⟨38, "DU/1991/450"⟩, ⟨38, "DU/1986/202"⟩, ⟨39, "DU/1991/450"⟩, ⟨39, "DU/1993/583"⟩, ⟨43, "DU/1993/202"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1994_385

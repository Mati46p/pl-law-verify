import PlLaw.Ext

/-! DU/1995/443: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1995_443
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1972/166" => .uchylony
  | "DU/1973/152" => .obowiazujacy
  | "DU/1982/228" => .uchylony
  | "DU/1983/223" => .uchylony
  | "DU/1989/436" => .uchylony
  | "DU/1991/491" => .uchylony
  | "DU/1992/101" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨110, "DU/1973/152"⟩, ⟨115, "DU/1992/101"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨101, "DU/1972/166"⟩, ⟨101, "DU/1989/436"⟩, ⟨101, "DU/1991/491"⟩, ⟨110, "DU/1983/223"⟩, ⟨115, "DU/1982/228"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1995_443

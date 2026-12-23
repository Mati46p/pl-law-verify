import PlLaw.Ext

/-! DU/1991/514: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1991_514
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1976/36" => .uchylony
  | "DU/1980/81" => .uchylony
  | "DU/1982/83" => .uchylony
  | "DU/1983/175" => .uchylony
  | "DU/1987/82" => .uchylony
  | "DU/1988/129" => .uchylony
  | "DU/1989/101" => .uchylony
  | "DU/1989/444" => .uchylony
  | "DU/1990/171" => .obowiazujacy
  | "DU/1990/397" => .uchylony
  | "DU/1990/94" => .uchylony
  | "DU/1991/176" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1990/171"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1976/36"⟩, ⟨0, "DU/1980/81"⟩, ⟨0, "DU/1982/83"⟩, ⟨0, "DU/1983/175"⟩, ⟨0, "DU/1987/82"⟩, ⟨0, "DU/1988/129"⟩, ⟨0, "DU/1989/101"⟩, ⟨0, "DU/1989/444"⟩, ⟨0, "DU/1990/94"⟩, ⟨0, "DU/1990/397"⟩, ⟨0, "DU/1991/176"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1991_514

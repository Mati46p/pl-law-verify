import PlLaw.Ext

/-! DU/1990/505: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1990_505
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/51" => .uchylony
  | "DU/1984/185" => .uchylony
  | "DU/1987/181" => .obowiazujacy
  | "DU/1987/26" => .uchylony
  | "DU/1988/134" => .uchylony
  | "DU/1988/327" => .uchylony
  | "DU/1989/178" => .obowiazujacy
  | "DU/1989/192" => .obowiazujacy
  | "DU/1989/22" => .uchylony
  | "DU/1989/439" => .uchylony
  | "DU/1989/99" => .uchylony
  | "DU/1990/198" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1987/181"⟩, ⟨0, "DU/1989/192"⟩, ⟨8, "DU/1989/178"⟩, ⟨8, "DU/1989/192"⟩, ⟨8, "DU/1990/198"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1987/26"⟩, ⟨0, "DU/1988/134"⟩, ⟨0, "DU/1988/327"⟩, ⟨0, "DU/1989/22"⟩, ⟨0, "DU/1989/439"⟩, ⟨0, "DU/1982/51"⟩, ⟨7, "DU/1988/327"⟩, ⟨8, "DU/1989/99"⟩, ⟨8, "DU/1984/185"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1990_505

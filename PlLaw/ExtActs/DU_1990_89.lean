import PlLaw.Ext

/-! DU/1990/89: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1990_89
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1978/12" => .uchylony
  | "DU/1984/186" => .uchylony
  | "DU/1984/96" => .uchylony
  | "DU/1987/180" => .obowiazujacy
  | "DU/1987/183" => .uchylony
  | "DU/1987/184" => .uchylony
  | "DU/1988/132" => .obowiazujacy
  | "DU/1988/324" => .uchylony
  | "DU/1989/192" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨17, "DU/1987/180"⟩, ⟨17, "DU/1989/192"⟩, ⟨18, "DU/1987/180"⟩, ⟨18, "DU/1988/132"⟩, ⟨18, "DU/1989/192"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1987/183"⟩, ⟨0, "DU/1987/184"⟩, ⟨17, "DU/1978/12"⟩, ⟨17, "DU/1984/186"⟩, ⟨17, "DU/1988/324"⟩, ⟨18, "DU/1984/96"⟩, ⟨20, "DU/1987/183"⟩, ⟨21, "DU/1987/184"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1990_89

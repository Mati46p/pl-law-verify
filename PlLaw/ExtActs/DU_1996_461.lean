import PlLaw.Ext

/-! DU/1996/461: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1996_461
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1973/225" => .uchylony
  | "DU/1975/105" => .uchylony
  | "DU/1975/232" => .uchylony
  | "DU/1976/235" => .uchylony
  | "DU/1982/267" => .uchylony
  | "DU/1989/156" => .uchylony
  | "DU/1991/201" => .uchylony
  | "DU/1991/450" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := []

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1982/267"⟩, ⟨17, "DU/1973/225"⟩, ⟨23, "DU/1975/105"⟩, ⟨26, "DU/1975/232"⟩, ⟨34, "DU/1976/235"⟩, ⟨42, "DU/1989/156"⟩, ⟨45, "DU/1991/201"⟩, ⟨52, "DU/1991/450"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1996_461

import PlLaw.Ext

/-! DU/1989/10: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1989_10
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/54" => .uchylony
  | "DU/1983/165" => .uchylony
  | "DU/1986/192" => .uchylony
  | "DU/1986/226" => .obowiazujacy
  | "DU/1986/44" => .uchylony
  | "DU/1986/46" => .uchylony
  | "DU/1987/181" => .obowiazujacy
  | "DU/1988/167" => .uchylony
  | "DU/1988/207" => .uchylony
  | "DU/1988/254" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨94, "DU/1986/226"⟩, ⟨94, "DU/1987/181"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨27, "DU/1988/207"⟩, ⟨61, "DU/1986/46"⟩, ⟨61, "DU/1983/165"⟩, ⟨90, "DU/1986/46"⟩, ⟨90, "DU/1983/165"⟩, ⟨94, "DU/1986/44"⟩, ⟨94, "DU/1986/192"⟩, ⟨94, "DU/1988/167"⟩, ⟨94, "DU/1988/254"⟩, ⟨94, "DU/1982/54"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1989_10

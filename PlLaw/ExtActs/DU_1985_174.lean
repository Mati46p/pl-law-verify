import PlLaw.Ext

/-! DU/1985/174: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1985_174
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/51" => .uchylony
  | "DU/1982/52" => .uchylony
  | "DU/1982/54" => .uchylony
  | "DU/1982/55" => .uchylony
  | "DU/1983/165" => .uchylony
  | "DU/1983/318" => .uchylony
  | "DU/1983/334" => .uchylony
  | "DU/1984/129" => .uchylony
  | "DU/1984/181" => .uchylony
  | "DU/1984/275" => .uchylony
  | "DU/1984/59" => .uchylony
  | "DU/1984/74" => .uchylony
  | "DU/1984/75" => .uchylony
  | "DU/1985/50" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := []

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1984/59"⟩, ⟨0, "DU/1982/52"⟩, ⟨27, "DU/1984/75"⟩, ⟨27, "DU/1985/50"⟩, ⟨27, "DU/1982/55"⟩, ⟨51, "DU/1984/74"⟩, ⟨51, "DU/1984/129"⟩, ⟨51, "DU/1984/181"⟩, ⟨51, "DU/1984/275"⟩, ⟨51, "DU/1982/54"⟩, ⟨52, "DU/1982/55"⟩, ⟨69, "DU/1982/51"⟩, ⟨69, "DU/1983/318"⟩, ⟨76, "DU/1983/165"⟩, ⟨81, "DU/1983/334"⟩, ⟨88, "DU/1982/52"⟩, ⟨90, "DU/1982/54"⟩, ⟨91, "DU/1982/55"⟩, ⟨92, "DU/1983/165"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1985_174

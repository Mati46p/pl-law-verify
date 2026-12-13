import PlLaw.Ext

/-! DU/1985/60: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1985_60
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1962/90" => .uchylony
  | "DU/1971/114" => .obowiazujacy
  | "DU/1971/115" => .obowiazujacy
  | "DU/1975/229" => .uchylony
  | "DU/1982/55" => .uchylony
  | "DU/1983/185" => .uchylony
  | "DU/1983/286" => .uchylony
  | "DU/1983/35" => .uchylony
  | "DU/1984/100" => .uchylony
  | "DU/1985/50" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨259, "DU/1971/114"⟩, ⟨267, "DU/1984/173"⟩, ⟨273, "DU/1971/115"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨260, "DU/1975/229"⟩, ⟨260, "DU/1982/55"⟩, ⟨260, "DU/1983/35"⟩, ⟨260, "DU/1985/50"⟩, ⟨267, "DU/1983/185"⟩, ⟨267, "DU/1983/286"⟩, ⟨267, "DU/1984/100"⟩, ⟨273, "DU/1962/90"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1985_60

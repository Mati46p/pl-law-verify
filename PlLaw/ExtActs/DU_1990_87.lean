import PlLaw.Ext

/-! DU/1990/87: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1990_87
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1934/834" => .uchylony
  | "DU/1935/129" => .obowiazujacy
  | "DU/1946/197" => .uchylony
  | "DU/1949/240" => .uchylony
  | "DU/1950/349" => .uchylony
  | "DU/1982/210" => .obowiazujacy
  | "DU/1983/176" => .uchylony
  | "DU/1986/192" => .uchylony
  | "DU/1987/181" => .obowiazujacy
  | "DU/1988/324" => .uchylony
  | "DU/1989/12" => .uchylony
  | "DU/1989/33" => .uchylony
  | "DU/1990/36" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1935/129"⟩, ⟨63, "DU/1982/210"⟩, ⟨63, "DU/1987/181"⟩, ⟨63, "DU/1990/36"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1934/834"⟩, ⟨0, "DU/1946/197"⟩, ⟨0, "DU/1949/240"⟩, ⟨0, "DU/1950/349"⟩, ⟨63, "DU/1983/176"⟩, ⟨63, "DU/1986/192"⟩, ⟨63, "DU/1988/324"⟩, ⟨63, "DU/1989/12"⟩, ⟨63, "DU/1989/33"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1990_87

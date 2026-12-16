import PlLaw.Ext

/-! DU/1987/20: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1987_20
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1973/225" => .uchylony
  | "DU/1974/117" => .obowiazujacy
  | "DU/1975/105" => .uchylony
  | "DU/1975/232" => .uchylony
  | "DU/1982/113" => .uchylony
  | "DU/1982/19" => .obowiazujacy
  | "DU/1982/267" => .uchylony
  | "DU/1982/268" => .uchylony
  | "DU/1983/135" => .uchylony
  | "DU/1983/139" => .uchylony
  | "DU/1983/144" => .uchylony
  | "DU/1983/145" => .uchylony
  | "DU/1983/146" => .uchylony
  | "DU/1983/147" => .uchylony
  | "DU/1983/210" => .uchylony
  | "DU/1983/32" => .uchylony
  | "DU/1983/33" => .obowiazujacy
  | "DU/1983/68" => .uchylony
  | "DU/1983/99" => .uchylony
  | "DU/1984/268" => .obowiazujacy
  | "DU/1984/269" => .uchylony
  | "DU/1984/270" => .uchylony
  | "DU/1985/181" => .uchylony
  | "DU/1985/201" => .uchylony
  | "DU/1985/85" => .obowiazujacy
  | "DU/1986/1" => .uchylony
  | "DU/1986/202" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1984/268"⟩, ⟨20, "DU/1974/117"⟩, ⟨25, "DU/1982/19"⟩, ⟨25, "DU/1982/187"⟩, ⟨25, "DU/1983/33"⟩, ⟨28, "DU/1985/85"⟩, ⟨34, "DU/1985/85"⟩, ⟨35, "DU/1985/85"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1982/267"⟩, ⟨0, "DU/1986/1"⟩, ⟨19, "DU/1983/145"⟩, ⟨19, "DU/1986/202"⟩, ⟨19, "DU/1973/225"⟩, ⟨20, "DU/1983/68"⟩, ⟨21, "DU/1983/144"⟩, ⟨21, "DU/1975/105"⟩, ⟨22, "DU/1983/146"⟩, ⟨22, "DU/1975/232"⟩, ⟨23, "DU/1983/135"⟩, ⟨24, "DU/1983/147"⟩, ⟨24, "DU/1986/202"⟩, ⟨26, "DU/1985/201"⟩, ⟨26, "DU/1982/113"⟩, ⟨27, "DU/1983/32"⟩, ⟨28, "DU/1983/99"⟩, ⟨34, "DU/1983/139"⟩, ⟨34, "DU/1984/270"⟩, ⟨35, "DU/1983/210"⟩, ⟨35, "DU/1985/181"⟩, ⟨36, "DU/1982/268"⟩, ⟨36, "DU/1984/269"⟩, ⟨36, "DU/1986/202"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1987_20

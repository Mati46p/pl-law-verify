import PlLaw.Ext

/-! DU/1989/190: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1989_190
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1959/70" => .uchylony
  | "DU/1972/341" => .uchylony
  | "DU/1973/225" => .uchylony
  | "DU/1975/232" => .uchylony
  | "DU/1982/267" => .uchylony
  | "DU/1982/268" => .uchylony
  | "DU/1983/135" => .uchylony
  | "DU/1983/139" => .uchylony
  | "DU/1983/145" => .uchylony
  | "DU/1983/146" => .uchylony
  | "DU/1983/210" => .uchylony
  | "DU/1984/268" => .obowiazujacy
  | "DU/1984/270" => .uchylony
  | "DU/1985/181" => .uchylony
  | "DU/1985/85" => .obowiazujacy
  | "DU/1985/98" => .uchylony
  | "DU/1986/1" => .uchylony
  | "DU/1986/202" => .uchylony
  | "DU/1987/123" => .obowiazujacy
  | "DU/1989/133" => .uchylony
  | "DU/1989/169" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1984/268"⟩, ⟨15, "DU/1985/85"⟩, ⟨25, "DU/1985/85"⟩, ⟨36, "DU/1989/169"⟩, ⟨48, "DU/1987/123"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1982/267"⟩, ⟨0, "DU/1986/1"⟩, ⟨15, "DU/1983/210"⟩, ⟨15, "DU/1985/181"⟩, ⟨15, "DU/1959/70"⟩, ⟨25, "DU/1983/139"⟩, ⟨25, "DU/1984/270"⟩, ⟨25, "DU/1972/341"⟩, ⟨32, "DU/1983/145"⟩, ⟨32, "DU/1986/202"⟩, ⟨32, "DU/1973/225"⟩, ⟨36, "DU/1983/146"⟩, ⟨36, "DU/1975/232"⟩, ⟨40, "DU/1983/135"⟩, ⟨46, "DU/1989/133"⟩, ⟨46, "DU/1982/268"⟩, ⟨48, "DU/1985/98"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1989_190

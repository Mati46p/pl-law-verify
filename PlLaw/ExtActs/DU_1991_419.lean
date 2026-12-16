import PlLaw.Ext

/-! DU/1991/419: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1991_419
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1971/116" => .uchylony
  | "DU/1975/234" => .obowiazujacy
  | "DU/1975/91" => .uchylony
  | "DU/1982/125" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/1982/291" => .uchylony
  | "DU/1983/203" => .obowiazujacy
  | "DU/1983/35" => .uchylony
  | "DU/1985/100" => .obowiazujacy
  | "DU/1986/193" => .obowiazujacy
  | "DU/1987/180" => .obowiazujacy
  | "DU/1988/135" => .obowiazujacy
  | "DU/1989/180" => .obowiazujacy
  | "DU/1989/192" => .obowiazujacy
  | "DU/1990/121" => .obowiazujacy
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/251" => .obowiazujacy
  | "DU/1990/422" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1991/321" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1982/230"⟩, ⟨0, "DU/1984/184"⟩, ⟨0, "DU/1987/180"⟩, ⟨0, "DU/1989/192"⟩, ⟨0, "DU/1990/198"⟩, ⟨0, "DU/1990/431"⟩, ⟨5, "DU/1972/312"⟩, ⟨5, "DU/1975/234"⟩, ⟨5, "DU/1982/125"⟩, ⟨5, "DU/1983/203"⟩, ⟨5, "DU/1985/100"⟩, ⟨5, "DU/1986/193"⟩, ⟨5, "DU/1988/135"⟩, ⟨5, "DU/1989/180"⟩, ⟨5, "DU/1990/121"⟩, ⟨5, "DU/1990/251"⟩, ⟨5, "DU/1990/422"⟩, ⟨5, "DU/1991/131"⟩, ⟨5, "DU/1982/230"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1991/321"⟩, ⟨5, "DU/1971/116"⟩, ⟨5, "DU/1975/91"⟩, ⟨5, "DU/1982/291"⟩, ⟨5, "DU/1983/35"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1991_419

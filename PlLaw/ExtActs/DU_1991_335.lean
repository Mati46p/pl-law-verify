import PlLaw.Ext

/-! DU/1991/335: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1991_335
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/230" => .uchylony
  | "DU/1980/6" => .uchylony
  | "DU/1982/214" => .obowiazujacy
  | "DU/1983/201" => .uchylony
  | "DU/1987/180" => .obowiazujacy
  | "DU/1988/132" => .obowiazujacy
  | "DU/1989/139" => .uchylony
  | "DU/1989/178" => .obowiazujacy
  | "DU/1989/192" => .obowiazujacy
  | "DU/1989/24" => .uchylony
  | "DU/1990/121" => .obowiazujacy
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/222" => .uchylony
  | "DU/1990/300" => .uchylony
  | "DU/1991/131" => .obowiazujacy
  | "DU/1991/150" => .uchylony
  | "DU/1991/18" => .uchylony
  | "DU/1991/234" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨30, "DU/1982/214"⟩, ⟨30, "DU/1984/187"⟩, ⟨30, "DU/1988/132"⟩, ⟨30, "DU/1989/178"⟩, ⟨30, "DU/1990/121"⟩, ⟨30, "DU/1991/234"⟩, ⟨124, "DU/1989/192"⟩, ⟨124, "DU/1990/198"⟩, ⟨124, "DU/1991/131"⟩, ⟨133, "DU/1987/180"⟩, ⟨133, "DU/1989/192"⟩, ⟨133, "DU/1990/198"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨30, "DU/1989/24"⟩, ⟨30, "DU/1990/300"⟩, ⟨124, "DU/1974/230"⟩, ⟨124, "DU/1980/6"⟩, ⟨124, "DU/1983/201"⟩, ⟨124, "DU/1989/139"⟩, ⟨133, "DU/1980/6"⟩, ⟨133, "DU/1983/201"⟩, ⟨133, "DU/1989/139"⟩, ⟨133, "DU/1990/222"⟩, ⟨146, "DU/1991/18"⟩, ⟨146, "DU/1991/150"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1991_335

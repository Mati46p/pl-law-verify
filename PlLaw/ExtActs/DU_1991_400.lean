import PlLaw.Ext

/-! DU/1991/400: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1991_400
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1971/114" => .obowiazujacy
  | "DU/1974/321" => .uchylony
  | "DU/1975/106" => .uchylony
  | "DU/1982/214" => .obowiazujacy
  | "DU/1988/132" => .obowiazujacy
  | "DU/1989/178" => .obowiazujacy
  | "DU/1989/24" => .uchylony
  | "DU/1990/121" => .obowiazujacy
  | "DU/1990/19" => .uchylony
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/298" => .uchylony
  | "DU/1990/59" => .uchylony
  | "DU/1991/234" => .obowiazujacy
  | "DU/1991/372" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨512, "DU/1971/114"⟩, ⟨533, "DU/1988/132"⟩, ⟨533, "DU/1990/198"⟩, ⟨542, "DU/1988/132"⟩, ⟨542, "DU/1990/198"⟩, ⟨551, "DU/1982/214"⟩, ⟨551, "DU/1984/187"⟩, ⟨551, "DU/1988/132"⟩, ⟨551, "DU/1989/178"⟩, ⟨551, "DU/1990/121"⟩, ⟨551, "DU/1991/234"⟩, ⟨552, "DU/1988/132"⟩, ⟨552, "DU/1990/198"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨533, "DU/1974/321"⟩, ⟨533, "DU/1975/106"⟩, ⟨542, "DU/1974/321"⟩, ⟨542, "DU/1975/106"⟩, ⟨543, "DU/1990/19"⟩, ⟨543, "DU/1990/59"⟩, ⟨543, "DU/1990/298"⟩, ⟨543, "DU/1991/372"⟩, ⟨551, "DU/1989/24"⟩, ⟨552, "DU/1974/321"⟩, ⟨552, "DU/1975/106"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1991_400

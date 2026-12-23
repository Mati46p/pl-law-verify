import PlLaw.Ext

/-! DU/1990/197: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1990_197
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1961/160" => .uchylony
  | "DU/1971/115" => .obowiazujacy
  | "DU/1972/114" => .uchylony
  | "DU/1975/234" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1983/33" => .obowiazujacy
  | "DU/1984/253" => .uchylony
  | "DU/1988/132" => .obowiazujacy
  | "DU/1989/155" => .obowiazujacy
  | "DU/1989/192" => .obowiazujacy
  | "DU/1989/24" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1971/115"⟩, ⟨0, "DU/1975/234"⟩, ⟨0, "DU/1989/155"⟩, ⟨0, "DU/1989/192"⟩, ⟨4, "DU/1982/19"⟩, ⟨4, "DU/1982/187"⟩, ⟨4, "DU/1982/214"⟩, ⟨4, "DU/1983/33"⟩, ⟨4, "DU/1988/132"⟩, ⟨4, "DU/1989/192"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1961/160"⟩, ⟨0, "DU/1972/114"⟩, ⟨0, "DU/1984/253"⟩, ⟨4, "DU/1989/24"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1990_197

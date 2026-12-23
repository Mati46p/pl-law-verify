import PlLaw.Ext

/-! DU/1975/234: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1975_234
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1955/151" => .uchylony
  | "DU/1956/189" => .uchylony
  | "DU/1958/358" => .uchylony
  | "DU/1961/160" => .uchylony
  | "DU/1962/46" => .uchylony
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/297" => .obowiazujacy
  | "DU/1964/59" => .obowiazujacy
  | "DU/1964/60" => .obowiazujacy
  | "DU/1969/98" => .uchylony
  | "DU/1971/115" => .obowiazujacy
  | "DU/1971/116" => .uchylony
  | "DU/1971/260" => .uchylony
  | "DU/1972/114" => .uchylony
  | "DU/1974/157" => .uchylony
  | "DU/1974/231" => .uchylony
  | "DU/1975/91" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1964/59"⟩, ⟨30, "DU/1964/296"⟩, ⟨30, "DU/1965/113"⟩, ⟨50, "DU/1971/115"⟩, ⟨53, "DU/1964/60"⟩, ⟨53, "DU/1964/297"⟩, ⟨53, "DU/1971/115"⟩, ⟨63, "DU/1972/312"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨30, "DU/1974/157"⟩, ⟨30, "DU/1974/231"⟩, ⟨50, "DU/1961/160"⟩, ⟨50, "DU/1972/114"⟩, ⟨53, "DU/1955/151"⟩, ⟨53, "DU/1956/189"⟩, ⟨53, "DU/1958/358"⟩, ⟨53, "DU/1962/46"⟩, ⟨59, "DU/1969/98"⟩, ⟨62, "DU/1971/260"⟩, ⟨62, "DU/1975/91"⟩, ⟨63, "DU/1971/116"⟩, ⟨63, "DU/1975/91"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1975_234

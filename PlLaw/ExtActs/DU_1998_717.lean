import PlLaw.Ext

/-! DU/1998/717: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1998_717
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1971/114" => .obowiazujacy
  | "DU/1971/116" => .uchylony
  | "DU/1971/118" => .uchylony
  | "DU/1974/141" => .obowiazujacy
  | "DU/1983/163" => .obowiazujacy
  | "DU/1991/258" => .uchylony
  | "DU/1994/163" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1971/114"⟩, ⟨226, "DU/1971/114"⟩, ⟨288, "DU/1971/114"⟩, ⟨396, "DU/1974/141"⟩, ⟨398, "DU/1974/141"⟩, ⟨401, "DU/1983/163"⟩, ⟨403, "DU/1994/163"⟩, ⟨411, "DU/1971/114"⟩, ⟨413, "DU/1971/114"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨165, "DU/1971/116"⟩, ⟨381, "DU/1971/118"⟩, ⟨402, "DU/1991/258"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1998_717

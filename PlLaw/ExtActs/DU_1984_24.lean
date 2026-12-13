import PlLaw.Ext

/-! DU/1984/24: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1984_24
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1938/608" => .uchylony
  | "DU/1960/168" => .obowiazujacy
  | "DU/1972/164" => .uchylony
  | "DU/1974/158" => .uchylony
  | "DU/1981/99" => .uchylony
  | "DU/1983/193" => .uchylony
  | "DU/1983/204" => .uchylony
  | "DU/1983/40" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨11, "DU/1960/168"⟩, ⟨107, "DU/1960/168"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨239, "DU/1983/40"⟩, ⟨239, "DU/1972/164"⟩, ⟨240, "DU/1983/193"⟩, ⟨240, "DU/1974/158"⟩, ⟨245, "DU/1981/99"⟩, ⟨245, "DU/1983/204"⟩, ⟨258, "DU/1938/608"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1984_24

import PlLaw.Ext

/-! DU/1997/604: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_604
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1989/104" => .obowiazujacy
  | "DU/1990/312" => .uchylony
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2011/112" => .obowiazujacy
  | "DU/2015/1485" => .obowiazujacy
  | "DU/2016/2072" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨31, "DU/2015/1485"⟩, ⟨83, "DU/1964/296"⟩, ⟨127, "DU/2001/1198"⟩, ⟨206, "DU/1964/296"⟩, ⟨272, "DU/2011/112"⟩, ⟨287, "DU/1964/296"⟩, ⟨292, "DU/2016/2072"⟩, ⟨303, "DU/1989/104"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨336, "DU/1990/312"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_604

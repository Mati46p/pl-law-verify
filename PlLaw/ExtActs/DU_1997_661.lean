import PlLaw.Ext

/-! DU/1997/661: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_661
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1949/174" => .uchylony
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1988/324" => .uchylony
  | "DU/1991/408" => .uchylony
  | "DU/1993/250" => .uchylony
  | "DU/1995/474" => .uchylony
  | "DU/1996/110" => .obowiazujacy
  | "DU/1997/153" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨94, "DU/1964/93"⟩, ⟨184, "DU/1964/296"⟩, ⟨350, "DU/1996/110"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1991/408"⟩, ⟨28, "DU/1988/324"⟩, ⟨345, "DU/1993/250"⟩, ⟨346, "DU/1995/474"⟩, ⟨362, "DU/1997/153"⟩, ⟨373, "DU/1949/174"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_661

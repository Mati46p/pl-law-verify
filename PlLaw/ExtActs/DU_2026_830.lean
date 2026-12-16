import PlLaw.Ext

/-! DU/2026/830: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2026_830
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2011/112" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/2011/112"⟩, ⟨3, "DU/1964/296"⟩, ⟨13, "DU/1964/296"⟩, ⟨32, "DU/1964/296"⟩, ⟨37, "DU/1964/296"⟩, ⟨44, "DU/2002/1679"⟩, ⟨57, "DU/2001/1070"⟩, ⟨60, "DU/2001/1070"⟩, ⟨61, "DU/1964/296"⟩, ⟨67, "DU/1964/296"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2026_830

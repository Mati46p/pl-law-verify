import PlLaw.Ext

/-! DU/2015/397: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_397
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2021/1641" => .obowiazujacy
  | "DU/2022/2375" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨7, "DU/2022/2375"⟩, ⟨15, "DU/2002/1679"⟩, ⟨16, "DU/1964/93"⟩, ⟨32, "DU/1964/93"⟩, ⟨46, "DU/2002/1679"⟩, ⟨56, "DU/2002/1679"⟩, ⟨57, "DU/1964/93"⟩, ⟨58, "DU/2021/1641"⟩, ⟨59, "DU/2021/1641"⟩, ⟨65, "DU/1966/151"⟩, ⟨67, "DU/1964/296"⟩, ⟨75, "DU/1964/93"⟩, ⟨77, "DU/1964/93"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_397

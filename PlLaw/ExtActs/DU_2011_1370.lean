import PlLaw.Ext

/-! DU/2011/1370: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_1370
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1971/114" => .obowiazujacy
  | "DU/1982/147" => .obowiazujacy
  | "DU/2000/855" => .uchylony
  | "DU/2001/1361" => .uchylony
  | "DU/2004/959" => .obowiazujacy
  | "DU/2007/1206" => .obowiazujacy
  | "DU/2010/275" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨18, "DU/2007/1206"⟩, ⟨19, "DU/1964/93"⟩, ⟨21, "DU/1964/93"⟩, ⟨25, "DU/1964/93"⟩, ⟨68, "DU/1964/93"⟩, ⟨146, "DU/1964/93"⟩, ⟨147, "DU/1971/114"⟩, ⟨150, "DU/1982/147"⟩, ⟨154, "DU/2004/959"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨147, "DU/2010/275"⟩, ⟨150, "DU/2001/1361"⟩, ⟨154, "DU/2000/855"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_1370

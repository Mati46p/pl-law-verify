import PlLaw.Ext

/-! DU/2004/871: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2004_871
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1997/754" => .uchylony
  | "DU/1997/933" => .uchylony
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2001/1351" => .obowiazujacy
  | "DU/2002/1385" => .uchylony
  | "DU/2002/447" => .uchylony
  | "DU/2002/448" => .uchylony
  | "DU/2002/665" => .uchylony
  | "DU/2002/968" => .uchylony
  | "DU/2003/1151" => .uchylony
  | "DU/2003/2125" => .obowiazujacy
  | "DU/2003/2216" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2004/594" => .obowiazujacy
  | "DU/2004/870" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨10, "DU/1997/939"⟩, ⟨11, "DU/1997/934"⟩, ⟨12, "DU/2001/1351"⟩, ⟨12, "DU/2003/535"⟩, ⟨12, "DU/2003/2216"⟩, ⟨12, "DU/2004/594"⟩, ⟨13, "DU/2004/870"⟩, ⟨14, "DU/2004/870"⟩, ⟨62, "DU/1964/93"⟩, ⟨66, "DU/1964/296"⟩, ⟨67, "DU/1966/151"⟩, ⟨77, "DU/2003/535"⟩, ⟨77, "DU/2003/2125"⟩, ⟨77, "DU/2004/870"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨8, "DU/2002/447"⟩, ⟨8, "DU/1997/754"⟩, ⟨9, "DU/2002/448"⟩, ⟨9, "DU/1997/933"⟩, ⟨10, "DU/2002/665"⟩, ⟨13, "DU/2002/1385"⟩, ⟨14, "DU/2003/1151"⟩, ⟨21, "DU/1997/754"⟩, ⟨58, "DU/1997/933"⟩, ⟨67, "DU/2002/968"⟩, ⟨70, "DU/2002/447"⟩, ⟨70, "DU/1997/754"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_871

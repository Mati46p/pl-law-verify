import PlLaw.Ext

/-! DU/2004/870: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2004_870
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1995/18" => .uchylony
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1999/1178" => .uchylony
  | "DU/2000/1252" => .obowiazujacy
  | "DU/2000/131" => .uchylony
  | "DU/2000/543" => .uchylony
  | "DU/2000/960" => .uchylony
  | "DU/2002/1178" => .obowiazujacy
  | "DU/2002/1385" => .uchylony
  | "DU/2002/665" => .uchylony
  | "DU/2002/968" => .uchylony
  | "DU/2003/1151" => .uchylony
  | "DU/2003/1303" => .obowiazujacy
  | "DU/2003/2124" => .obowiazujacy
  | "DU/2003/2125" => .obowiazujacy
  | "DU/2003/2260" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2003/594" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/939"⟩, ⟨162, "DU/1964/93"⟩, ⟨166, "DU/1966/151"⟩, ⟨172, "DU/1997/741"⟩, ⟨177, "DU/2000/1252"⟩, ⟨184, "DU/2002/1178"⟩, ⟨184, "DU/2003/2260"⟩, ⟨198, "DU/2003/535"⟩, ⟨198, "DU/2003/2125"⟩, ⟨201, "DU/2003/594"⟩, ⟨201, "DU/2003/2124"⟩, ⟨210, "DU/2003/1303"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2002/665"⟩, ⟨166, "DU/2002/968"⟩, ⟨167, "DU/2000/131"⟩, ⟨167, "DU/1995/18"⟩, ⟨172, "DU/2000/543"⟩, ⟨173, "DU/1999/1178"⟩, ⟨174, "DU/2000/960"⟩, ⟨191, "DU/2002/1385"⟩, ⟨202, "DU/2003/1151"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_870

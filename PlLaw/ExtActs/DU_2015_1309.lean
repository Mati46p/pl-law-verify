import PlLaw.Ext

/-! DU/2015/1309: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1309
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1985/138" => .uchylony
  | "DU/1996/350" => .obowiazujacy
  | "DU/1997/883" => .uchylony
  | "DU/1998/1016" => .obowiazujacy
  | "DU/2000/69" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2011/1599" => .uchylony
  | "DU/2011/29" => .uchylony
  | "DU/2014/1075" => .uchylony
  | "DU/2014/1182" => .uchylony
  | "DU/2014/1662" => .obowiazujacy
  | "DU/2015/133" => .uchylony
  | "DU/2015/935" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/1996/350"⟩, ⟨6, "DU/2014/1662"⟩, ⟨7, "DU/2015/935"⟩, ⟨7, "DU/1998/1016"⟩, ⟨8, "DU/2000/69"⟩, ⟨11, "DU/2001/1070"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2011/1599"⟩, ⟨0, "DU/1985/138"⟩, ⟨3, "DU/2011/29"⟩, ⟨6, "DU/2014/1182"⟩, ⟨6, "DU/1997/883"⟩, ⟨7, "DU/2014/1075"⟩, ⟨11, "DU/2015/133"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1309

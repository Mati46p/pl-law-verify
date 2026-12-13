import PlLaw.Ext

/-! DU/2015/694: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_694
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1985/138" => .uchylony
  | "DU/1998/1125" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/509" => .obowiazujacy
  | "DU/2009/157" => .obowiazujacy
  | "DU/2011/1192" => .obowiazujacy
  | "DU/2011/1599" => .uchylony
  | "DU/2011/639" => .uchylony
  | "DU/2011/714" => .obowiazujacy
  | "DU/2011/925" => .uchylony
  | "DU/2012/1230" => .uchylony
  | "DU/2014/1071" => .obowiazujacy
  | "DU/2014/512" => .obowiazujacy
  | "DU/2015/133" => .uchylony
  | "DU/2015/509" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2014/1071"⟩, ⟨0, "DU/2009/157"⟩, ⟨41, "DU/1998/1125"⟩, ⟨42, "DU/2001/509"⟩, ⟨43, "DU/2015/509"⟩, ⟨43, "DU/2001/1070"⟩, ⟨59, "DU/2011/714"⟩, ⟨59, "DU/2011/1192"⟩, ⟨59, "DU/2014/512"⟩, ⟨60, "DU/2014/1071"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2012/1230"⟩, ⟨31, "DU/2011/1599"⟩, ⟨31, "DU/1985/138"⟩, ⟨41, "DU/2011/639"⟩, ⟨42, "DU/2011/925"⟩, ⟨43, "DU/2015/133"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_694

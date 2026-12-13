import PlLaw.Ext

/-! DU/2014/301: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2014_301
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/85" => .uchylony
  | "DU/1995/439" => .obowiazujacy
  | "DU/2002/558" => .obowiazujacy
  | "DU/2006/993" => .uchylony
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/1241" => .obowiazujacy
  | "DU/2009/420" => .uchylony
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2012/591" => .uchylony
  | "DU/2013/1646" => .obowiazujacy
  | "DU/2013/2" => .obowiazujacy
  | "DU/2013/885" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨6, "DU/2013/938"⟩, ⟨6, "DU/2013/1646"⟩, ⟨6, "DU/2009/1240"⟩, ⟨8, "DU/2002/558"⟩, ⟨17, "DU/2013/2"⟩, ⟨17, "DU/1995/439"⟩, ⟨53, "DU/2010/1427"⟩, ⟨58, "DU/2009/1241"⟩, ⟨58, "DU/2010/1427"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨6, "DU/2013/885"⟩, ⟨10, "DU/2006/993"⟩, ⟨10, "DU/1974/85"⟩, ⟨17, "DU/2012/591"⟩, ⟨58, "DU/2009/420"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2014_301

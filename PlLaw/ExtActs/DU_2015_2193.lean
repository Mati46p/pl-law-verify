import PlLaw.Ext

/-! DU/2015/2193: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_2193
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2004/535" => .obowiazujacy
  | "DU/2005/1365" => .uchylony
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/615" => .uchylony
  | "DU/2012/572" => .uchylony
  | "DU/2013/885" => .uchylony
  | "DU/2014/1620" => .uchylony
  | "DU/2015/1268" => .obowiazujacy
  | "DU/2015/249" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨4, "DU/2004/535"⟩, ⟨5, "DU/2009/1240"⟩, ⟨59, "DU/2015/249"⟩, ⟨59, "DU/2015/1268"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨5, "DU/2013/885"⟩, ⟨56, "DU/2012/572"⟩, ⟨56, "DU/2005/1365"⟩, ⟨57, "DU/2005/1365"⟩, ⟨59, "DU/2014/1620"⟩, ⟨59, "DU/2010/615"⟩, ⟨60, "DU/2010/615"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_2193

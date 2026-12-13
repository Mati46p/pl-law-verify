import PlLaw.Ext

/-! DU/2017/859: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_859
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2003/595" => .uchylony
  | "DU/2005/1365" => .uchylony
  | "DU/2010/615" => .uchylony
  | "DU/2016/1311" => .obowiazujacy
  | "DU/2016/1842" => .uchylony
  | "DU/2016/1933" => .obowiazujacy
  | "DU/2016/2032" => .uchylony
  | "DU/2016/2045" => .uchylony
  | "DU/2016/2048" => .obowiazujacy
  | "DU/2016/2260" => .obowiazujacy
  | "DU/2016/882" => .uchylony
  | "DU/2017/528" => .obowiazujacy
  | "DU/2017/60" => .obowiazujacy
  | "DU/2017/648" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/1311"⟩, ⟨5, "DU/2016/2048"⟩, ⟨5, "DU/2017/60"⟩, ⟨5, "DU/2017/528"⟩, ⟨5, "DU/2017/648"⟩, ⟨5, "DU/1991/350"⟩, ⟨11, "DU/2016/1933"⟩, ⟨11, "DU/2016/2260"⟩, ⟨17, "DU/2003/535"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2016/882"⟩, ⟨0, "DU/2003/595"⟩, ⟨5, "DU/2016/2032"⟩, ⟨6, "DU/2016/1842"⟩, ⟨6, "DU/2005/1365"⟩, ⟨11, "DU/2016/2045"⟩, ⟨11, "DU/2010/615"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_859

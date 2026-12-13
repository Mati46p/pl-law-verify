import PlLaw.Ext

/-! DU/2016/1941: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_1941
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2014/1146" => .obowiazujacy
  | "DU/2015/2365" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2016/1808" => .uchylony
  | "DU/2016/710" => .uchylony
  | "DU/2016/925" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨6, "DU/2015/478"⟩, ⟨6, "DU/2015/2365"⟩, ⟨6, "DU/2016/925"⟩, ⟨6, "DU/2016/1579"⟩, ⟨16, "DU/2014/1146"⟩, ⟨28, "DU/2004/535"⟩, ⟨45, "DU/2004/1291"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨28, "DU/2016/710"⟩, ⟨45, "DU/2016/1808"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_1941

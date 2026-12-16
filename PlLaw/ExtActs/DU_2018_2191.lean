import PlLaw.Ext

/-! DU/2018/2191: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_2191
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2004/535" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2009/100" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2016/1920" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2019/534" => .obowiazujacy
  | "DU/2023/1598" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨6, "DU/2005/565"⟩, ⟨7, "DU/2004/535"⟩, ⟨9, "DU/2019/2019"⟩, ⟨10, "DU/2016/1920"⟩, ⟨11, "DU/2009/100"⟩, ⟨37, "DU/2005/565"⟩, ⟨49, "DU/2010/618"⟩, ⟨49, "DU/2019/534"⟩, ⟨83, "DU/2023/1598"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_2191

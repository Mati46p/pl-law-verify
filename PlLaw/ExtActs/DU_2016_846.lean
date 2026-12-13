import PlLaw.Ext

/-! DU/2016/846: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_846
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/926" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2004/1807" => .uchylony
  | "DU/2004/535" => .obowiazujacy
  | "DU/2015/1649" => .obowiazujacy
  | "DU/2015/2183" => .obowiazujacy
  | "DU/2015/2184" => .obowiazujacy
  | "DU/2015/584" => .uchylony
  | "DU/2015/613" => .uchylony
  | "DU/2016/710" => .uchylony
  | "DU/2016/718" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/926"⟩, ⟨17, "DU/2002/1270"⟩, ⟨21, "DU/2004/535"⟩, ⟨26, "DU/2015/1649"⟩, ⟨26, "DU/2015/2183"⟩, ⟨26, "DU/2015/2184"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2015/613"⟩, ⟨17, "DU/2016/718"⟩, ⟨21, "DU/2016/710"⟩, ⟨33, "DU/2015/584"⟩, ⟨33, "DU/2004/1807"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_846

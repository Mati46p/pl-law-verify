import PlLaw.Ext

/-! DU/2019/55: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_55
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2007/850" => .obowiazujacy
  | "DU/2015/978" => .obowiazujacy
  | "DU/2025/1085" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨4, "DU/2015/978"⟩, ⟨4, "DU/2003/535"⟩, ⟨6, "DU/2003/535"⟩, ⟨8, "DU/2003/535"⟩, ⟨32, "DU/2003/535"⟩, ⟨38, "DU/2003/535"⟩, ⟨40, "DU/2007/850"⟩, ⟨54, "DU/2003/535"⟩, ⟨62, "DU/2003/535"⟩, ⟨106, "DU/2003/535"⟩, ⟨162, "DU/2025/1085"⟩, ⟨162, "DU/2003/535"⟩, ⟨162, "DU/1964/296"⟩, ⟨163, "DU/2001/1070"⟩, ⟨164, "DU/1997/769"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_55

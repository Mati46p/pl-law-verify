import PlLaw.Ext

/-! DU/2000/959: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_959
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1983/207" => .obowiazujacy
  | "DU/1989/23" => .uchylony
  | "DU/2004/535" => .obowiazujacy
  | "DU/2005/1418" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2007/1379" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨48, "DU/2004/535"⟩, ⟨69, "DU/2004/535"⟩, ⟨183, "DU/2018/723"⟩, ⟨203, "DU/2005/1538"⟩, ⟨208, "DU/1983/207"⟩, ⟨231, "DU/2005/1418"⟩, ⟨232, "DU/2007/1379"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨278, "DU/1989/23"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_959

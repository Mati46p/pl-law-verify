import PlLaw.Ext

/-! DU/2019/912: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_912
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2003/535" => .obowiazujacy
  | "DU/2007/850" => .obowiazujacy
  | "DU/2015/978" => .obowiazujacy
  | "DU/2016/883" => .uchylony
  | "DU/2019/243" => .uchylony
  | "DU/2019/326" => .obowiazujacy
  | "DU/2019/498" => .uchylony
  | "DU/2019/55" => .obowiazujacy
  | "DU/2019/730" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/55"⟩, ⟨0, "DU/2019/730"⟩, ⟨0, "DU/2007/850"⟩, ⟨17, "DU/2003/535"⟩, ⟨26, "DU/2019/326"⟩, ⟨26, "DU/2015/978"⟩, ⟨37, "DU/2019/55"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2016/883"⟩, ⟨17, "DU/2019/498"⟩, ⟨26, "DU/2019/243"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_912

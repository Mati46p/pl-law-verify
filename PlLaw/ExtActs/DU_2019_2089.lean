import PlLaw.Ext

/-! DU/2019/2089: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_2089
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/59" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2015/978" => .obowiazujacy
  | "DU/2019/1469" => .obowiazujacy
  | "DU/2019/1495" => .obowiazujacy
  | "DU/2019/1655" => .obowiazujacy
  | "DU/2019/1802" => .obowiazujacy
  | "DU/2019/2086" => .uchylony
  | "DU/2019/243" => .uchylony
  | "DU/2019/326" => .obowiazujacy
  | "DU/2019/498" => .uchylony
  | "DU/2019/912" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1964/59"⟩, ⟨13, "DU/2019/912"⟩, ⟨13, "DU/2019/1495"⟩, ⟨13, "DU/2019/1655"⟩, ⟨13, "DU/2019/1802"⟩, ⟨13, "DU/2003/535"⟩, ⟨14, "DU/2019/326"⟩, ⟨14, "DU/2019/912"⟩, ⟨14, "DU/2019/1655"⟩, ⟨14, "DU/2019/1802"⟩, ⟨14, "DU/2015/978"⟩, ⟨15, "DU/2019/1469"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/2086"⟩, ⟨13, "DU/2019/498"⟩, ⟨14, "DU/2019/243"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_2089

import PlLaw.Ext

/-! DU/2025/1172: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2025_1172
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1982/124" => .obowiazujacy
  | "DU/1982/145" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/509" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2014/827" => .obowiazujacy
  | "DU/2015/978" => .obowiazujacy
  | "DU/2016/2261" => .obowiazujacy
  | "DU/2018/771" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1964/296"⟩, ⟨66, "DU/1964/93"⟩, ⟨70, "DU/1982/124"⟩, ⟨75, "DU/1982/145"⟩, ⟨80, "DU/2001/509"⟩, ⟨83, "DU/2001/1070"⟩, ⟨87, "DU/2003/535"⟩, ⟨90, "DU/2005/1398"⟩, ⟨91, "DU/2014/827"⟩, ⟨92, "DU/2015/978"⟩, ⟨93, "DU/2016/2261"⟩, ⟨102, "DU/2001/1070"⟩, ⟨104, "DU/2018/771"⟩, ⟨129, "DU/1982/124"⟩, ⟨129, "DU/2003/535"⟩, ⟨129, "DU/2016/2261"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2025_1172

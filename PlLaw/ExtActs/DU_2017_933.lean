import PlLaw.Ext

/-! DU/2017/933: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_933
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1993/211" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2002/1661" => .obowiazujacy
  | "DU/2004/177" => .uchylony
  | "DU/2005/114" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/44" => .obowiazujacy
  | "DU/2010/530" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1964/93"⟩, ⟨1, "DU/1964/296"⟩, ⟨9, "DU/1966/151"⟩, ⟨16, "DU/1993/211"⟩, ⟨17, "DU/2001/1198"⟩, ⟨17, "DU/1966/151"⟩, ⟨18, "DU/2002/1661"⟩, ⟨19, "DU/1964/93"⟩, ⟨20, "DU/2005/114"⟩, ⟨24, "DU/2009/1240"⟩, ⟨25, "DU/2010/44"⟩, ⟨52, "DU/1964/296"⟩, ⟨54, "DU/2010/530"⟩, ⟨127, "DU/1964/93"⟩, ⟨127, "DU/1993/211"⟩, ⟨127, "DU/2010/44"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨19, "DU/2004/177"⟩, ⟨127, "DU/2004/177"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_933

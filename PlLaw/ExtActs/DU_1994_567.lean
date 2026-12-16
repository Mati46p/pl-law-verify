import PlLaw.Ext

/-! DU/1994/567: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1994_567
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1981/122" => .obowiazujacy
  | "DU/1989/10" => .obowiazujacy
  | "DU/1990/298" => .uchylony
  | "DU/1992/27" => .uchylony
  | "DU/1994/567" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1448" => .obowiazujacy
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2011/1172" => .uchylony
  | "DU/2011/1378" => .obowiazujacy
  | "DU/2012/596" => .obowiazujacy
  | "DU/2013/1384" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2011/1378"⟩, ⟨0, "DU/1994/567"⟩, ⟨0, "DU/2000/718"⟩, ⟨1, "DU/1997/32"⟩, ⟨2, "DU/2000/442"⟩, ⟨2, "DU/2001/1448"⟩, ⟨3, "DU/2005/1398"⟩, ⟨4, "DU/2008/1182"⟩, ⟨5, "DU/2012/596"⟩, ⟨7, "DU/1997/32"⟩, ⟨8, "DU/2000/442"⟩, ⟨8, "DU/2001/1448"⟩, ⟨9, "DU/2005/1398"⟩, ⟨10, "DU/2008/1182"⟩, ⟨11, "DU/2012/596"⟩, ⟨16, "DU/1964/93"⟩, ⟨22, "DU/1981/122"⟩, ⟨39, "DU/1989/10"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2011/1172"⟩, ⟨22, "DU/2013/1384"⟩, ⟨39, "DU/1992/27"⟩, ⟨52, "DU/1990/298"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1994_567

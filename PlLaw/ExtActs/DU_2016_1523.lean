import PlLaw.Ext

/-! DU/2016/1523: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_1523
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2003/2221" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/76" => .obowiazujacy
  | "DU/2009/29" => .obowiazujacy
  | "DU/2015/1419" => .obowiazujacy
  | "DU/2015/2365" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2015/807" => .uchylony
  | "DU/2016/239" => .uchylony
  | "DU/2016/58" => .uchylony
  | "DU/2016/925" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨6, "DU/2015/1419"⟩, ⟨6, "DU/2004/76"⟩, ⟨7, "DU/2004/76"⟩, ⟨55, "DU/2016/395"⟩, ⟨55, "DU/2003/2221"⟩, ⟨55, "DU/2003/873"⟩, ⟨56, "DU/2015/478"⟩, ⟨56, "DU/2015/2365"⟩, ⟨56, "DU/2016/925"⟩, ⟨56, "DU/2003/2221"⟩, ⟨57, "DU/2009/29"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨6, "DU/2015/807"⟩, ⟨55, "DU/2016/58"⟩, ⟨55, "DU/2016/239"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_1523

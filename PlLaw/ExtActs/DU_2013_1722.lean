import PlLaw.Ext

/-! DU/2013/1722: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2013_1722
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1933/162" => .uchylony
  | "DU/1991/425" => .obowiazujacy
  | "DU/1995/433" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/2001/27" => .obowiazujacy
  | "DU/2001/733" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/1800" => .uchylony
  | "DU/2004/2572" => .uchylony
  | "DU/2004/535" => .obowiazujacy
  | "DU/2005/266" => .uchylony
  | "DU/2009/11" => .obowiazujacy
  | "DU/2010/1367" => .uchylony
  | "DU/2010/1536" => .uchylony
  | "DU/2011/626" => .uchylony
  | "DU/2011/721" => .uchylony
  | "DU/2013/1222" => .uchylony
  | "DU/2013/732" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/2004/535"⟩, ⟨6, "DU/2009/11"⟩, ⟨6, "DU/2003/873"⟩, ⟨20, "DU/1991/425"⟩, ⟨21, "DU/2001/27"⟩, ⟨23, "DU/2001/733"⟩, ⟨23, "DU/1995/433"⟩, ⟨29, "DU/2009/11"⟩, ⟨34, "DU/1997/776"⟩, ⟨41, "DU/2003/873"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨6, "DU/2011/626"⟩, ⟨6, "DU/2010/1536"⟩, ⟨7, "DU/2013/732"⟩, ⟨7, "DU/1933/162"⟩, ⟨20, "DU/2004/2572"⟩, ⟨21, "DU/2013/1222"⟩, ⟨23, "DU/2005/266"⟩, ⟨23, "DU/2010/1367"⟩, ⟨24, "DU/2004/1800"⟩, ⟨34, "DU/2011/721"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2013_1722

import PlLaw.Ext

/-! DU/2007/873: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_873
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1961/61" => .uchylony
  | "DU/1974/281" => .uchylony
  | "DU/1982/210" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2001/27" => .obowiazujacy
  | "DU/2003/1116" => .uchylony
  | "DU/2003/1848" => .uchylony
  | "DU/2004/1001" => .uchylony
  | "DU/2005/1024" => .obowiazujacy
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2006/651" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2001/27"⟩, ⟨88, "DU/2005/1024"⟩, ⟨88, "DU/2006/651"⟩, ⟨95, "DU/2005/1398"⟩, ⟨121, "DU/1997/741"⟩, ⟨125, "DU/1982/210"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2003/1116"⟩, ⟨88, "DU/2003/1848"⟩, ⟨88, "DU/2004/1001"⟩, ⟨98, "DU/1961/61"⟩, ⟨98, "DU/1974/281"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_873

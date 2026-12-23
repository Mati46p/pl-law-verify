import PlLaw.Ext

/-! DU/2017/1971: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_1971
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/2001/734" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2007/1379" => .obowiazujacy
  | "DU/2016/2032" => .uchylony
  | "DU/2017/1327" => .uchylony
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2017/1769" => .uchylony
  | "DU/2017/180" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨9, "DU/2017/1566"⟩, ⟨9, "DU/2007/1379"⟩, ⟨60, "DU/2001/734"⟩, ⟨61, "DU/2004/593"⟩, ⟨65, "DU/1991/350"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨9, "DU/2017/1327"⟩, ⟨60, "DU/2017/180"⟩, ⟨61, "DU/2017/1769"⟩, ⟨65, "DU/2016/2032"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_1971

import PlLaw.Ext

/-! DU/2013/167: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2013_167
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2002/1990" => .uchylony
  | "DU/2002/1991" => .uchylony
  | "DU/2003/1951" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/2686" => .uchylony
  | "DU/2004/2687" => .uchylony
  | "DU/2005/1554" => .uchylony
  | "DU/2005/1555" => .uchylony
  | "DU/2006/1661" => .uchylony
  | "DU/2008/1027" => .uchylony
  | "DU/2012/1265" => .uchylony
  | "DU/2013/21" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨15, "DU/2013/21"⟩, ⟨15, "DU/2001/1371"⟩, ⟨97, "DU/2004/2135"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨15, "DU/2012/1265"⟩, ⟨97, "DU/2008/1027"⟩, ⟨107, "DU/2002/1990"⟩, ⟨107, "DU/2004/2686"⟩, ⟨107, "DU/2005/1554"⟩, ⟨107, "DU/2006/1661"⟩, ⟨108, "DU/2002/1991"⟩, ⟨108, "DU/2003/1951"⟩, ⟨108, "DU/2004/2687"⟩, ⟨108, "DU/2005/1555"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2013_167

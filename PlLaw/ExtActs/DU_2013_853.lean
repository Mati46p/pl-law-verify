import PlLaw.Ext

/-! DU/2013/853: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2013_853
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2001/1450" => .uchylony
  | "DU/2002/676" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/709" => .obowiazujacy
  | "DU/2008/1027" => .uchylony
  | "DU/2010/154" => .uchylony
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2012/621" => .uchylony
  | "DU/2013/217" => .uchylony
  | "DU/2013/235" => .uchylony
  | "DU/2013/262" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨10, "DU/2011/657"⟩, ⟨12, "DU/2006/709"⟩, ⟨12, "DU/2002/676"⟩, ⟨12, "DU/2006/708"⟩, ⟨15, "DU/2004/2135"⟩, ⟨16, "DU/2011/654"⟩, ⟨21, "DU/2005/565"⟩, ⟨22, "DU/2005/565"⟩, ⟨23, "DU/2005/565"⟩, ⟨24, "DU/2005/565"⟩, ⟨25, "DU/2005/565"⟩, ⟨31, "DU/2005/565"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨12, "DU/2010/154"⟩, ⟨12, "DU/2012/621"⟩, ⟨15, "DU/2008/1027"⟩, ⟨16, "DU/2013/217"⟩, ⟨21, "DU/2013/235"⟩, ⟨23, "DU/2013/262"⟩, ⟨23, "DU/2001/1450"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2013_853

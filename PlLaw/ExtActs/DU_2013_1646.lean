import PlLaw.Ext

/-! DU/2013/1646: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2013_1646
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1992/428" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1998/685" => .uchylony
  | "DU/2002/1672" => .uchylony
  | "DU/2002/1922" => .obowiazujacy
  | "DU/2003/1840" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2005/491" => .uchylony
  | "DU/2006/61" => .obowiazujacy
  | "DU/2008/1459" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2009/1240"⟩, ⟨35, "DU/1992/428"⟩, ⟨36, "DU/2009/1240"⟩, ⟨39, "DU/1994/627"⟩, ⟨51, "DU/2002/1922"⟩, ⟨52, "DU/2003/1840"⟩, ⟨53, "DU/2004/2135"⟩, ⟨59, "DU/2006/61"⟩, ⟨74, "DU/2008/1459"⟩, ⟨115, "DU/1992/428"⟩, ⟨115, "DU/2003/1840"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨42, "DU/1998/685"⟩, ⟨47, "DU/2002/1672"⟩, ⟨58, "DU/2005/491"⟩, ⟨115, "DU/2002/1672"⟩, ⟨115, "DU/2005/491"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2013_1646

import PlLaw.Ext

/-! DU/2014/850: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2014_850
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2001/1229" => .uchylony
  | "DU/2001/627" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2010/963" => .obowiazujacy
  | "DU/2011/159" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2012/145" => .uchylony
  | "DU/2012/951" => .obowiazujacy
  | "DU/2013/1232" => .uchylony
  | "DU/2013/1235" => .uchylony
  | "DU/2013/627" => .uchylony
  | "DU/2014/40" => .obowiazujacy
  | "DU/2014/587" => .obowiazujacy
  | "DU/2014/613" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨103, "DU/2004/880"⟩, ⟨108, "DU/2008/1227"⟩, ⟨111, "DU/2010/963"⟩, ⟨111, "DU/2012/951"⟩, ⟨111, "DU/2014/40"⟩, ⟨114, "DU/2011/159"⟩, ⟨117, "DU/2014/587"⟩, ⟨117, "DU/2011/981"⟩, ⟨142, "DU/2001/627"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2012/145"⟩, ⟨0, "DU/2001/1229"⟩, ⟨103, "DU/2013/627"⟩, ⟨108, "DU/2013/1235"⟩, ⟨117, "DU/2014/613"⟩, ⟨142, "DU/2013/1232"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2014_850

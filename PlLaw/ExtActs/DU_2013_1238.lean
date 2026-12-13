import PlLaw.Ext

/-! DU/2013/1238: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2013_1238
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/1007" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2004/1807" => .uchylony
  | "DU/2007/493" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2010/651" => .uchylony
  | "DU/2011/695" => .uchylony
  | "DU/2011/981" => .obowiazujacy
  | "DU/2012/1059" => .uchylony
  | "DU/2012/1329" => .uchylony
  | "DU/2012/647" => .uchylony
  | "DU/2013/1232" => .uchylony
  | "DU/2013/1235" => .uchylony
  | "DU/2013/21" => .obowiazujacy
  | "DU/2013/672" => .uchylony
  | "DU/2013/888" => .obowiazujacy
  | "DU/2013/984" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2011/981"⟩, ⟨0, "DU/2013/21"⟩, ⟨111, "DU/2013/984"⟩, ⟨111, "DU/1997/348"⟩, ⟨128, "DU/1997/741"⟩, ⟨131, "DU/2001/627"⟩, ⟨138, "DU/2013/775"⟩, ⟨138, "DU/2002/1007"⟩, ⟨139, "DU/2003/717"⟩, ⟨145, "DU/2007/493"⟩, ⟨146, "DU/2008/1227"⟩, ⟨155, "DU/2013/21"⟩, ⟨155, "DU/2013/888"⟩, ⟨157, "DU/2008/1227"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨111, "DU/2012/1059"⟩, ⟨128, "DU/2010/651"⟩, ⟨131, "DU/2013/1232"⟩, ⟨138, "DU/2012/1329"⟩, ⟨139, "DU/2012/647"⟩, ⟨142, "DU/2013/672"⟩, ⟨142, "DU/2004/1807"⟩, ⟨146, "DU/2013/1235"⟩, ⟨154, "DU/2011/695"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2013_1238

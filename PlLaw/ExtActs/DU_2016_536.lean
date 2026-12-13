import PlLaw.Ext

/-! DU/2016/536: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_536
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2001/1006" => .uchylony
  | "DU/2001/1432" => .uchylony
  | "DU/2002/1281" => .uchylony
  | "DU/2004/1617" => .uchylony
  | "DU/2007/21" => .uchylony
  | "DU/2007/921" => .uchylony
  | "DU/2008/1056" => .obowiazujacy
  | "DU/2008/985" => .uchylony
  | "DU/2009/1775" => .uchylony
  | "DU/2010/857" => .obowiazujacy
  | "DU/2011/622" => .obowiazujacy
  | "DU/2016/176" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨72, "DU/2008/1056"⟩, ⟨72, "DU/2010/857"⟩, ⟨72, "DU/2011/622"⟩, ⟨869, "DU/2010/857"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨72, "DU/2007/921"⟩, ⟨72, "DU/2009/1775"⟩, ⟨84, "DU/2007/921"⟩, ⟨183, "DU/2007/921"⟩, ⟨193, "DU/2007/921"⟩, ⟨869, "DU/2016/176"⟩, ⟨964, "DU/2001/1006"⟩, ⟨964, "DU/2001/1432"⟩, ⟨964, "DU/2002/1281"⟩, ⟨964, "DU/2004/1617"⟩, ⟨964, "DU/2007/21"⟩, ⟨964, "DU/2008/985"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_536

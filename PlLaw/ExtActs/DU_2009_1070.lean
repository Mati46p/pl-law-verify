import PlLaw.Ext

/-! DU/2009/1070: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_1070
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1985/170" => .uchylony
  | "DU/1985/311" => .obowiazujacy
  | "DU/1988/313" => .obowiazujacy
  | "DU/1991/335" => .obowiazujacy
  | "DU/1996/238" => .obowiazujacy
  | "DU/2000/443" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/1360" => .obowiazujacy
  | "DU/2002/1824" => .obowiazujacy
  | "DU/2004/2087" => .uchylony
  | "DU/2005/1684" => .obowiazujacy
  | "DU/2005/2104" => .uchylony
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2007/287" => .uchylony
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2008/150" => .uchylony
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2008/993" => .uchylony
  | "DU/2009/340" => .obowiazujacy
  | "DU/2009/700" => .obowiazujacy
  | "DU/2009/712" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨23, "DU/2001/627"⟩, ⟨30, "DU/2005/1684"⟩, ⟨36, "DU/1996/238"⟩, ⟨37, "DU/2001/627"⟩, ⟨41, "DU/2001/627"⟩, ⟨43, "DU/2001/627"⟩, ⟨44, "DU/2001/627"⟩, ⟨129, "DU/2006/1658"⟩, ⟨142, "DU/1985/311"⟩, ⟨142, "DU/1988/313"⟩, ⟨221, "DU/2000/443"⟩, ⟨221, "DU/2002/1824"⟩, ⟨347, "DU/2002/1360"⟩, ⟨415, "DU/2008/1227"⟩, ⟨415, "DU/2008/1505"⟩, ⟨415, "DU/2009/340"⟩, ⟨415, "DU/2009/700"⟩, ⟨521, "DU/1991/335"⟩, ⟨522, "DU/2001/627"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨23, "DU/2008/150"⟩, ⟨76, "DU/2008/993"⟩, ⟨76, "DU/1985/170"⟩, ⟨100, "DU/2005/2104"⟩, ⟨129, "DU/2009/712"⟩, ⟨347, "DU/2004/2087"⟩, ⟨521, "DU/2007/287"⟩, ⟨522, "DU/2008/150"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_1070

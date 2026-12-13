import PlLaw.Ext

/-! DU/2007/818: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_818
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1962/49" => .uchylony
  | "DU/1990/179" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/2000/1118" => .obowiazujacy
  | "DU/2000/353" => .uchylony
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2003/1175" => .uchylony
  | "DU/2003/1176" => .obowiazujacy
  | "DU/2003/1268" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/1807" => .uchylony
  | "DU/2004/1842" => .obowiazujacy
  | "DU/2004/2572" => .uchylony
  | "DU/2004/532" => .uchylony
  | "DU/2004/593" => .obowiazujacy
  | "DU/2005/1365" => .uchylony
  | "DU/2005/60" => .uchylony
  | "DU/2005/788" => .obowiazujacy
  | "DU/2006/1043" => .obowiazujacy
  | "DU/2006/1585" => .uchylony
  | "DU/2006/1600" => .obowiazujacy
  | "DU/2006/1694" => .uchylony
  | "DU/2006/1695" => .uchylony
  | "DU/2006/1828" => .obowiazujacy
  | "DU/2007/277" => .uchylony
  | "DU/2007/390" => .obowiazujacy
  | "DU/2007/437" => .uchylony
  | "DU/2007/732" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨91, "DU/2007/390"⟩, ⟨91, "DU/1990/179"⟩, ⟨92, "DU/1991/425"⟩, ⟨97, "DU/1997/926"⟩, ⟨98, "DU/2007/732"⟩, ⟨98, "DU/1997/943"⟩, ⟨101, "DU/2005/788"⟩, ⟨101, "DU/2006/1828"⟩, ⟨101, "DU/2000/1118"⟩, ⟨108, "DU/2006/1600"⟩, ⟨108, "DU/2001/1189"⟩, ⟨109, "DU/2002/1270"⟩, ⟨110, "DU/2003/1176"⟩, ⟨113, "DU/2003/1268"⟩, ⟨114, "DU/2004/593"⟩, ⟨118, "DU/2004/1842"⟩, ⟨127, "DU/2006/1043"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2006/1694"⟩, ⟨0, "DU/2003/1175"⟩, ⟨90, "DU/2000/353"⟩, ⟨90, "DU/1962/49"⟩, ⟨91, "DU/2007/277"⟩, ⟨92, "DU/2004/2572"⟩, ⟨97, "DU/2005/60"⟩, ⟨98, "DU/2007/437"⟩, ⟨101, "DU/2004/532"⟩, ⟨108, "DU/2006/1585"⟩, ⟨110, "DU/2006/1695"⟩, ⟨117, "DU/2004/1001"⟩, ⟨121, "DU/2004/1807"⟩, ⟨122, "DU/2005/1365"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_818

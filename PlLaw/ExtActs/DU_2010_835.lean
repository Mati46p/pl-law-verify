import PlLaw.Ext

/-! DU/2010/835: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2010_835
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1983/207" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/351" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1996/32" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/930" => .obowiazujacy
  | "DU/1999/690" => .obowiazujacy
  | "DU/2001/1229" => .uchylony
  | "DU/2001/906" => .obowiazujacy
  | "DU/2003/1966" => .uchylony
  | "DU/2004/1001" => .uchylony
  | "DU/2004/1807" => .uchylony
  | "DU/2006/1121" => .obowiazujacy
  | "DU/2006/1381" => .obowiazujacy
  | "DU/2006/1844" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2009/1035" => .uchylony
  | "DU/2009/1240" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/2001/906"⟩, ⟨8, "DU/1960/168"⟩, ⟨12, "DU/1997/741"⟩, ⟨13, "DU/1997/741"⟩, ⟨24, "DU/2008/1227"⟩, ⟨34, "DU/2008/1227"⟩, ⟨35, "DU/1960/168"⟩, ⟨54, "DU/1997/776"⟩, ⟨93, "DU/2001/906"⟩, ⟨120, "DU/2006/1121"⟩, ⟨122, "DU/2009/1240"⟩, ⟨124, "DU/1999/690"⟩, ⟨125, "DU/1999/690"⟩, ⟨127, "DU/1996/32"⟩, ⟨128, "DU/1996/32"⟩, ⟨129, "DU/1996/32"⟩, ⟨131, "DU/2006/1844"⟩, ⟨141, "DU/1983/207"⟩, ⟨145, "DU/1991/350"⟩, ⟨145, "DU/1992/86"⟩, ⟨146, "DU/1998/930"⟩, ⟨147, "DU/1991/350"⟩, ⟨148, "DU/1991/350"⟩, ⟨149, "DU/1997/926"⟩, ⟨149, "DU/2001/906"⟩, ⟨159, "DU/2001/906"⟩, ⟨160, "DU/2001/906"⟩, ⟨161, "DU/1991/351"⟩, ⟨164, "DU/2009/1240"⟩, ⟨165, "DU/2009/1240"⟩, ⟨171, "DU/1994/627"⟩, ⟨173, "DU/1994/627"⟩, ⟨178, "DU/2009/1240"⟩, ⟨179, "DU/1994/627"⟩, ⟨184, "DU/2010/351"⟩, ⟨195, "DU/2006/1381"⟩, ⟨201, "DU/2009/1240"⟩, ⟨205, "DU/2001/906"⟩, ⟨210, "DU/2006/1381"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨17, "DU/2001/1229"⟩, ⟨18, "DU/2001/1229"⟩, ⟨19, "DU/2001/1229"⟩, ⟨20, "DU/2001/1229"⟩, ⟨79, "DU/2004/1001"⟩, ⟨159, "DU/2003/1966"⟩, ⟨181, "DU/2004/1807"⟩, ⟨181, "DU/2009/1035"⟩, ⟨183, "DU/2009/1035"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_835

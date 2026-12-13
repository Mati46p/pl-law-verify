import PlLaw.Ext

/-! DU/2014/1138: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2014_1138
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1992/86" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/1807" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2008/1027" => .uchylony
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2010/679" => .uchylony
  | "DU/2011/1634" => .uchylony
  | "DU/2011/586" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2011/696" => .obowiazujacy
  | "DU/2013/1245" => .obowiazujacy
  | "DU/2013/1635" => .obowiazujacy
  | "DU/2013/217" => .uchylony
  | "DU/2013/672" => .uchylony
  | "DU/2013/757" => .uchylony
  | "DU/2013/947" => .uchylony
  | "DU/2014/1118" => .uchylony
  | "DU/2014/619" => .obowiazujacy
  | "DU/2014/851" => .uchylony
  | "DU/2014/915" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2004/2135"⟩, ⟨134, "DU/2014/915"⟩, ⟨134, "DU/1992/86"⟩, ⟨137, "DU/1997/152"⟩, ⟨138, "DU/2003/873"⟩, ⟨140, "DU/2014/619"⟩, ⟨140, "DU/2008/1570"⟩, ⟨141, "DU/2011/586"⟩, ⟨141, "DU/2011/657"⟩, ⟨144, "DU/2011/654"⟩, ⟨147, "DU/2011/657"⟩, ⟨152, "DU/2011/696"⟩, ⟨216, "DU/2013/1245"⟩, ⟨216, "DU/2013/1635"⟩, ⟨216, "DU/2006/1410"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2008/1027"⟩, ⟨134, "DU/2014/851"⟩, ⟨137, "DU/2011/1634"⟩, ⟨138, "DU/2014/1118"⟩, ⟨139, "DU/2013/672"⟩, ⟨139, "DU/2004/1807"⟩, ⟨140, "DU/2013/947"⟩, ⟨141, "DU/2010/679"⟩, ⟨144, "DU/2013/217"⟩, ⟨216, "DU/2013/757"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2014_1138

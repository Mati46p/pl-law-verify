import PlLaw.Ext

/-! DU/2012/904: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2012_904
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/351" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2007/404" => .uchylony
  | "DU/2009/1223" => .uchylony
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/1380" => .uchylony
  | "DU/2009/1585" => .uchylony
  | "DU/2010/1579" => .obowiazujacy
  | "DU/2010/311" => .obowiazujacy
  | "DU/2012/749" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/2002/1112"⟩, ⟨7, "DU/2002/1112"⟩, ⟨9, "DU/1994/591"⟩, ⟨10, "DU/1997/926"⟩, ⟨15, "DU/1998/887"⟩, ⟨21, "DU/2005/565"⟩, ⟨30, "DU/2004/1291"⟩, ⟨31, "DU/2010/311"⟩, ⟨49, "DU/2010/353"⟩, ⟨49, "DU/1991/351"⟩, ⟨78, "DU/2010/1579"⟩, ⟨88, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨9, "DU/2009/1223"⟩, ⟨10, "DU/2012/749"⟩, ⟨15, "DU/2009/1585"⟩, ⟨30, "DU/2007/404"⟩, ⟨49, "DU/2009/1380"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2012_904

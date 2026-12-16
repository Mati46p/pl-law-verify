import PlLaw.Ext

/-! DU/2012/1456: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2012_1456
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/19" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/36" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1999/1255" => .obowiazujacy
  | "DU/2000/306" => .obowiazujacy
  | "DU/2001/804" => .uchylony
  | "DU/2004/1001" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2005/1365" => .uchylony
  | "DU/2005/2104" => .uchylony
  | "DU/2005/2251" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/1241" => .obowiazujacy
  | "DU/2009/1540" => .obowiazujacy
  | "DU/2010/1652" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2011/1707" => .obowiazujacy
  | "DU/2011/585" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/903" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1994/163"⟩, ⟨1, "DU/1997/152"⟩, ⟨5, "DU/1997/776"⟩, ⟨6, "DU/1999/1255"⟩, ⟨7, "DU/2000/306"⟩, ⟨11, "DU/2009/11"⟩, ⟨41, "DU/2009/1240"⟩, ⟨57, "DU/2009/1241"⟩, ⟨60, "DU/2010/1652"⟩, ⟨63, "DU/2011/585"⟩, ⟨66, "DU/2011/903"⟩, ⟨69, "DU/2011/1039"⟩, ⟨71, "DU/1982/19"⟩, ⟨72, "DU/1982/19"⟩, ⟨73, "DU/1982/19"⟩, ⟨74, "DU/1982/19"⟩, ⟨76, "DU/2009/1240"⟩, ⟨77, "DU/2009/1240"⟩, ⟨79, "DU/2011/1707"⟩, ⟨87, "DU/2009/1240"⟩, ⟨103, "DU/2009/1240"⟩, ⟨106, "DU/2009/1240"⟩, ⟨107, "DU/2009/1240"⟩, ⟨125, "DU/2009/1240"⟩, ⟨128, "DU/2009/1240"⟩, ⟨131, "DU/2009/1240"⟩, ⟨134, "DU/2009/1240"⟩, ⟨137, "DU/2004/2135"⟩, ⟨138, "DU/2012/1016"⟩, ⟨139, "DU/2009/1240"⟩, ⟨164, "DU/1994/36"⟩, ⟨165, "DU/1994/214"⟩, ⟨167, "DU/2009/1540"⟩, ⟨174, "DU/1994/627"⟩, ⟨181, "DU/2011/654"⟩, ⟨182, "DU/2011/654"⟩, ⟨183, "DU/2011/654"⟩, ⟨184, "DU/2011/654"⟩, ⟨193, "DU/2005/2251"⟩, ⟨200, "DU/1994/163"⟩, ⟨200, "DU/1999/1255"⟩, ⟨200, "DU/2011/585"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨10, "DU/2004/1001"⟩, ⟨183, "DU/2005/2104"⟩, ⟨189, "DU/2001/804"⟩, ⟨191, "DU/2005/1365"⟩, ⟨200, "DU/2004/1001"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2012_1456

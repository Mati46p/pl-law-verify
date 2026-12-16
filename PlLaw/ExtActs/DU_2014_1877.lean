import PlLaw.Ext

/-! DU/2014/1877: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2014_1877
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/19" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/36" => .obowiazujacy
  | "DU/1996/32" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1999/1255" => .obowiazujacy
  | "DU/2000/306" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1403" => .uchylony
  | "DU/2001/804" => .uchylony
  | "DU/2001/972" => .obowiazujacy
  | "DU/2002/1922" => .obowiazujacy
  | "DU/2003/1966" => .uchylony
  | "DU/2004/1001" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2005/1365" => .uchylony
  | "DU/2005/2251" => .obowiazujacy
  | "DU/2006/1199" => .obowiazujacy
  | "DU/2008/1459" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/1540" => .obowiazujacy
  | "DU/2011/1029" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2013/1635" => .obowiazujacy
  | "DU/2014/1138" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/425"⟩, ⟨2, "DU/1997/152"⟩, ⟨14, "DU/1999/1255"⟩, ⟨15, "DU/2000/306"⟩, ⟨17, "DU/2009/11"⟩, ⟨23, "DU/2009/1240"⟩, ⟨24, "DU/2011/1039"⟩, ⟨25, "DU/2013/1635"⟩, ⟨30, "DU/1982/19"⟩, ⟨31, "DU/1982/19"⟩, ⟨32, "DU/1982/19"⟩, ⟨33, "DU/1982/19"⟩, ⟨34, "DU/1994/163"⟩, ⟨36, "DU/2009/1240"⟩, ⟨37, "DU/2009/1240"⟩, ⟨44, "DU/2009/1240"⟩, ⟨53, "DU/2011/1029"⟩, ⟨68, "DU/2014/1138"⟩, ⟨75, "DU/2009/1240"⟩, ⟨79, "DU/2009/1240"⟩, ⟨80, "DU/2009/1240"⟩, ⟨88, "DU/2004/880"⟩, ⟨90, "DU/2009/1240"⟩, ⟨92, "DU/2001/1070"⟩, ⟨100, "DU/2009/1240"⟩, ⟨102, "DU/2004/2135"⟩, ⟨103, "DU/2009/1240"⟩, ⟨106, "DU/2000/306"⟩, ⟨128, "DU/1994/36"⟩, ⟨129, "DU/1994/214"⟩, ⟨131, "DU/2009/1540"⟩, ⟨143, "DU/2008/1505"⟩, ⟨159, "DU/2008/1459"⟩, ⟨160, "DU/2002/1922"⟩, ⟨161, "DU/1996/32"⟩, ⟨163, "DU/2009/1240"⟩, ⟨165, "DU/2009/1240"⟩, ⟨167, "DU/2009/1240"⟩, ⟨172, "DU/2006/1199"⟩, ⟨174, "DU/2012/855"⟩, ⟨188, "DU/2005/2251"⟩, ⟨192, "DU/2001/972"⟩, ⟨193, "DU/2009/1240"⟩, ⟨194, "DU/2009/1240"⟩, ⟨196, "DU/2009/1240"⟩, ⟨198, "DU/1991/425"⟩, ⟨198, "DU/1999/1255"⟩, ⟨198, "DU/2011/1039"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨16, "DU/2004/1001"⟩, ⟨34, "DU/2005/1365"⟩, ⟨136, "DU/2001/1403"⟩, ⟨137, "DU/2001/1403"⟩, ⟨157, "DU/2003/1966"⟩, ⟨191, "DU/2001/804"⟩, ⟨198, "DU/2004/1001"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2014_1877

import PlLaw.Ext

/-! DU/2013/1036: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2013_1036
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1983/207" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/938" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2000/1216" => .uchylony
  | "DU/2000/1252" => .obowiazujacy
  | "DU/2001/1351" => .obowiazujacy
  | "DU/2002/1178" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2002/1385" => .uchylony
  | "DU/2004/1807" => .uchylony
  | "DU/2004/871" => .obowiazujacy
  | "DU/2005/719" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2008/1109" => .obowiazujacy
  | "DU/2009/1227" => .uchylony
  | "DU/2009/1540" => .obowiazujacy
  | "DU/2009/649" => .uchylony
  | "DU/2009/768" => .uchylony
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2010/276" => .uchylony
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2011/1707" => .obowiazujacy
  | "DU/2011/397" => .uchylony
  | "DU/2012/1149" => .uchylony
  | "DU/2012/1166" => .obowiazujacy
  | "DU/2012/1232" => .uchylony
  | "DU/2012/1376" => .uchylony
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2012/361" => .uchylony
  | "DU/2012/749" => .uchylony
  | "DU/2012/826" => .uchylony
  | "DU/2012/855" => .obowiazujacy
  | "DU/2012/942" => .uchylony
  | "DU/2013/186" => .uchylony
  | "DU/2013/246" => .uchylony
  | "DU/2013/613" => .obowiazujacy
  | "DU/2013/672" => .uchylony
  | "DU/2013/675" => .obowiazujacy
  | "DU/2013/908" => .uchylony
  | "DU/2013/983" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2011/1175"⟩, ⟨0, "DU/2011/1707"⟩, ⟨0, "DU/2012/1166"⟩, ⟨141, "DU/1983/207"⟩, ⟨142, "DU/1991/350"⟩, ⟨143, "DU/1992/86"⟩, ⟨144, "DU/1997/553"⟩, ⟨145, "DU/1997/926"⟩, ⟨146, "DU/1997/938"⟩, ⟨147, "DU/1997/939"⟩, ⟨159, "DU/1998/1118"⟩, ⟨165, "DU/1999/930"⟩, ⟨172, "DU/2000/1252"⟩, ⟨175, "DU/2001/1351"⟩, ⟨182, "DU/2002/1204"⟩, ⟨183, "DU/2002/1178"⟩, ⟨188, "DU/2012/1166"⟩, ⟨188, "DU/2004/871"⟩, ⟨189, "DU/2013/675"⟩, ⟨189, "DU/2013/983"⟩, ⟨190, "DU/2005/719"⟩, ⟨191, "DU/2006/1119"⟩, ⟨198, "DU/2008/1109"⟩, ⟨198, "DU/2012/1529"⟩, ⟨199, "DU/2010/1228"⟩, ⟨199, "DU/2012/1166"⟩, ⟨200, "DU/2012/855"⟩, ⟨200, "DU/2012/1166"⟩, ⟨200, "DU/2013/613"⟩, ⟨203, "DU/2009/1540"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨141, "DU/2009/768"⟩, ⟨142, "DU/2012/361"⟩, ⟨143, "DU/2011/397"⟩, ⟨145, "DU/2012/749"⟩, ⟨146, "DU/2013/908"⟩, ⟨147, "DU/2012/1376"⟩, ⟨159, "DU/2009/1227"⟩, ⟨165, "DU/2013/186"⟩, ⟨166, "DU/2010/276"⟩, ⟨166, "DU/2000/1216"⟩, ⟨175, "DU/2013/246"⟩, ⟨183, "DU/2012/826"⟩, ⟨188, "DU/2012/942"⟩, ⟨189, "DU/2013/672"⟩, ⟨189, "DU/2004/1807"⟩, ⟨191, "DU/2012/1149"⟩, ⟨199, "DU/2009/649"⟩, ⟨250, "DU/2012/1232"⟩, ⟨250, "DU/2002/1385"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2013_1036

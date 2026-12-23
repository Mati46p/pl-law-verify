import PlLaw.Ext

/-! DU/2022/350: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_350
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1983/173" => .obowiazujacy
  | "DU/1991/75" => .obowiazujacy
  | "DU/1996/491" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2003/1268" => .obowiazujacy
  | "DU/2003/1612" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1027" => .uchylony
  | "DU/2007/1170" => .obowiazujacy
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2011/1092" => .obowiazujacy
  | "DU/2011/1203" => .obowiazujacy
  | "DU/2012/161" => .obowiazujacy
  | "DU/2014/1741" => .obowiazujacy
  | "DU/2014/1863" => .obowiazujacy
  | "DU/2014/567" => .obowiazujacy
  | "DU/2015/1274" => .obowiazujacy
  | "DU/2015/693" => .obowiazujacy
  | "DU/2021/2490" => .obowiazujacy
  | "DU/2021/464" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨49, "DU/2011/1092"⟩, ⟨50, "DU/2011/1092"⟩, ⟨78, "DU/2003/1612"⟩, ⟨140, "DU/1998/1118"⟩, ⟨141, "DU/2003/1268"⟩, ⟨142, "DU/1997/776"⟩, ⟨145, "DU/2004/593"⟩, ⟨146, "DU/2003/2255"⟩, ⟨146, "DU/2014/567"⟩, ⟨147, "DU/1991/75"⟩, ⟨148, "DU/2015/693"⟩, ⟨152, "DU/1998/1118"⟩, ⟨154, "DU/2021/2490"⟩, ⟨156, "DU/2011/1203"⟩, ⟨157, "DU/2014/1863"⟩, ⟨173, "DU/2010/1427"⟩, ⟨185, "DU/1998/1118"⟩, ⟨188, "DU/2015/1274"⟩, ⟨209, "DU/2005/565"⟩, ⟨233, "DU/2005/565"⟩, ⟨265, "DU/1983/173"⟩, ⟨268, "DU/2005/565"⟩, ⟨277, "DU/2010/1427"⟩, ⟨278, "DU/2014/1741"⟩, ⟨278, "DU/2012/161"⟩, ⟨368, "DU/2021/464"⟩, ⟨375, "DU/2021/464"⟩, ⟨432, "DU/2005/565"⟩, ⟨541, "DU/2002/676"⟩, ⟨604, "DU/2007/1170"⟩, ⟨611, "DU/2002/676"⟩, ⟨615, "DU/1996/491"⟩, ⟨728, "DU/1998/1118"⟩, ⟨751, "DU/2005/565"⟩, ⟨753, "DU/2005/565"⟩, ⟨764, "DU/1983/173"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨786, "DU/2006/1027"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_350

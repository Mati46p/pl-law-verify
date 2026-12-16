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
  | "DU/2025/1006" => .obowiazujacy
  | "DU/2025/1216" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨49, "DU/2011/1092"⟩, ⟨50, "DU/2011/1092"⟩, ⟨78, "DU/2003/1612"⟩, ⟨143, "DU/1998/1118"⟩, ⟨144, "DU/2003/1268"⟩, ⟨145, "DU/1997/776"⟩, ⟨149, "DU/2004/593"⟩, ⟨150, "DU/2003/2255"⟩, ⟨150, "DU/2014/567"⟩, ⟨151, "DU/1991/75"⟩, ⟨152, "DU/2015/693"⟩, ⟨157, "DU/1998/1118"⟩, ⟨159, "DU/2021/2490"⟩, ⟨161, "DU/2011/1203"⟩, ⟨162, "DU/2014/1863"⟩, ⟨178, "DU/2010/1427"⟩, ⟨190, "DU/1998/1118"⟩, ⟨193, "DU/2015/1274"⟩, ⟨214, "DU/2005/565"⟩, ⟨238, "DU/2005/565"⟩, ⟨272, "DU/1983/173"⟩, ⟨275, "DU/2005/565"⟩, ⟨284, "DU/2010/1427"⟩, ⟨285, "DU/2014/1741"⟩, ⟨285, "DU/2012/161"⟩, ⟨376, "DU/2021/464"⟩, ⟨382, "DU/2021/464"⟩, ⟨439, "DU/2005/565"⟩, ⟨549, "DU/2002/676"⟩, ⟨612, "DU/2007/1170"⟩, ⟨620, "DU/2002/676"⟩, ⟨624, "DU/1996/491"⟩, ⟨737, "DU/1998/1118"⟩, ⟨760, "DU/2005/565"⟩, ⟨762, "DU/2005/565"⟩, ⟨766, "DU/1983/173"⟩, ⟨793, "DU/2025/1216"⟩, ⟨794, "DU/2025/1006"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨788, "DU/2006/1027"⟩, ⟨796, "DU/2006/1027"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_350

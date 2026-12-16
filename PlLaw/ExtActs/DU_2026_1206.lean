import PlLaw.Ext

/-! DU/2026/1206: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2026_1206
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2001/1351" => .obowiazujacy
  | "DU/2001/640" => .obowiazujacy
  | "DU/2002/1178" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2005/1537" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2006/1121" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2007/590" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2009/1540" => .obowiazujacy
  | "DU/2009/964" => .obowiazujacy
  | "DU/2010/1131" => .obowiazujacy
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2011/715" => .obowiazujacy
  | "DU/2014/1585" => .obowiazujacy
  | "DU/2015/1348" => .obowiazujacy
  | "DU/2015/1513" => .obowiazujacy
  | "DU/2015/1925" => .obowiazujacy
  | "DU/2015/978" => .obowiazujacy
  | "DU/2016/68" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2017/648" => .obowiazujacy
  | "DU/2017/819" => .obowiazujacy
  | "DU/2018/1130" => .obowiazujacy
  | "DU/2018/1560" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | "DU/2020/1086" => .obowiazujacy
  | "DU/2023/1285" => .obowiazujacy
  | "DU/2023/1703" => .obowiazujacy
  | "DU/2023/180" => .obowiazujacy
  | "DU/2023/1843" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/939"⟩, ⟨94, "DU/1994/591"⟩, ⟨163, "DU/1994/591"⟩, ⟨176, "DU/1997/926"⟩, ⟨177, "DU/2001/640"⟩, ⟨177, "DU/1997/939"⟩, ⟨178, "DU/2001/1351"⟩, ⟨179, "DU/2002/1178"⟩, ⟨182, "DU/2003/535"⟩, ⟨185, "DU/2004/1546"⟩, ⟨202, "DU/2005/1537"⟩, ⟨208, "DU/2005/1538"⟩, ⟨213, "DU/1997/939"⟩, ⟨214, "DU/1997/939"⟩, ⟨225, "DU/2005/1539"⟩, ⟨226, "DU/2006/1121"⟩, ⟨228, "DU/1997/939"⟩, ⟨229, "DU/1997/939"⟩, ⟨231, "DU/2006/1119"⟩, ⟨256, "DU/2006/1635"⟩, ⟨256, "DU/1997/939"⟩, ⟨257, "DU/2007/590"⟩, ⟨257, "DU/1997/939"⟩, ⟨258, "DU/2009/11"⟩, ⟨261, "DU/2009/964"⟩, ⟨261, "DU/1997/939"⟩, ⟨262, "DU/2009/1540"⟩, ⟨262, "DU/1997/939"⟩, ⟨263, "DU/2010/1131"⟩, ⟨264, "DU/2010/1427"⟩, ⟨267, "DU/2011/715"⟩, ⟨268, "DU/2011/1175"⟩, ⟨271, "DU/2014/1585"⟩, ⟨272, "DU/2015/978"⟩, ⟨273, "DU/2015/1513"⟩, ⟨281, "DU/2015/1348"⟩, ⟨282, "DU/2015/1925"⟩, ⟨283, "DU/2016/68"⟩, ⟨284, "DU/2016/996"⟩, ⟨288, "DU/2017/648"⟩, ⟨288, "DU/1997/939"⟩, ⟨289, "DU/2017/819"⟩, ⟨289, "DU/1997/939"⟩, ⟨290, "DU/2017/1089"⟩, ⟨293, "DU/2018/723"⟩, ⟨296, "DU/2018/1130"⟩, ⟨297, "DU/2018/1560"⟩, ⟨297, "DU/1997/939"⟩, ⟨298, "DU/2020/1086"⟩, ⟨298, "DU/1997/939"⟩, ⟨299, "DU/2023/180"⟩, ⟨300, "DU/2023/1285"⟩, ⟨301, "DU/2023/1843"⟩, ⟨302, "DU/2023/1703"⟩, ⟨329, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2026_1206

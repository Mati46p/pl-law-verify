import PlLaw.Ext

/-! DU/2023/1501: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1501
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1990/461" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1995/78" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/44" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/592" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2003/721" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/1800" => .uchylony
  | "DU/2004/880" => .obowiazujacy
  | "DU/2005/1399" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2007/590" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/340" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2010/404" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2015/1777" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2018/1089" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2019/630" => .obowiazujacy
  | "DU/2021/234" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/1989/163"⟩, ⟨11, "DU/2019/2019"⟩, ⟨12, "DU/1997/741"⟩, ⟨13, "DU/2019/2019"⟩, ⟨14, "DU/1997/741"⟩, ⟨26, "DU/2010/1228"⟩, ⟨28, "DU/2019/2019"⟩, ⟨35, "DU/2010/1228"⟩, ⟨36, "DU/2019/2019"⟩, ⟨39, "DU/2019/2019"⟩, ⟨41, "DU/2010/1228"⟩, ⟨43, "DU/2010/1228"⟩, ⟨44, "DU/2019/2019"⟩, ⟨51, "DU/2019/2019"⟩, ⟨65, "DU/2001/1198"⟩, ⟨66, "DU/2019/2019"⟩, ⟨79, "DU/1960/168"⟩, ⟨80, "DU/1960/168"⟩, ⟨81, "DU/1960/168"⟩, ⟨97, "DU/1997/741"⟩, ⟨108, "DU/2008/1227"⟩, ⟨112, "DU/2005/1399"⟩, ⟨113, "DU/2011/981"⟩, ⟨114, "DU/1991/464"⟩, ⟨116, "DU/2003/1568"⟩, ⟨118, "DU/2002/1112"⟩, ⟨119, "DU/2002/1112"⟩, ⟨120, "DU/2003/789"⟩, ⟨121, "DU/1985/60"⟩, ⟨123, "DU/2004/880"⟩, ⟨124, "DU/2017/1566"⟩, ⟨125, "DU/1995/78"⟩, ⟨125, "DU/2017/1566"⟩, ⟨128, "DU/1989/163"⟩, ⟨130, "DU/1991/131"⟩, ⟨131, "DU/1990/461"⟩, ⟨132, "DU/1997/44"⟩, ⟨133, "DU/1991/131"⟩, ⟨134, "DU/1991/131"⟩, ⟨134, "DU/2021/234"⟩, ⟨135, "DU/1991/131"⟩, ⟨137, "DU/2018/1089"⟩, ⟨138, "DU/2004/880"⟩, ⟨161, "DU/1997/741"⟩, ⟨163, "DU/2003/717"⟩, ⟨198, "DU/2003/717"⟩, ⟨220, "DU/2018/1089"⟩, ⟨221, "DU/2018/1089"⟩, ⟨222, "DU/2009/340"⟩, ⟨223, "DU/2003/721"⟩, ⟨230, "DU/1994/414"⟩, ⟨237, "DU/2018/1089"⟩, ⟨239, "DU/1997/348"⟩, ⟨240, "DU/1997/348"⟩, ⟨241, "DU/1994/591"⟩, ⟨241, "DU/2007/590"⟩, ⟨241, "DU/2010/404"⟩, ⟨243, "DU/2003/592"⟩, ⟨248, "DU/1997/741"⟩, ⟨249, "DU/2012/1529"⟩, ⟨251, "DU/1964/93"⟩, ⟨255, "DU/2000/1037"⟩, ⟨257, "DU/2005/1538"⟩, ⟨261, "DU/1994/591"⟩, ⟨261, "DU/2007/590"⟩, ⟨262, "DU/2003/592"⟩, ⟨263, "DU/2018/1089"⟩, ⟨266, "DU/1964/93"⟩, ⟨275, "DU/2000/1037"⟩, ⟨276, "DU/1997/741"⟩, ⟨280, "DU/1964/93"⟩, ⟨284, "DU/2003/592"⟩, ⟨286, "DU/2005/1539"⟩, ⟨286, "DU/1997/741"⟩, ⟨289, "DU/1997/741"⟩, ⟨290, "DU/1964/93"⟩, ⟨302, "DU/1997/741"⟩, ⟨314, "DU/1997/741"⟩, ⟨316, "DU/1997/741"⟩, ⟨318, "DU/1997/741"⟩, ⟨321, "DU/2003/717"⟩, ⟨321, "DU/2015/1777"⟩, ⟨328, "DU/2003/1568"⟩, ⟨329, "DU/2004/880"⟩, ⟨330, "DU/2004/880"⟩, ⟨332, "DU/1995/78"⟩, ⟨334, "DU/1994/414"⟩, ⟨339, "DU/1994/414"⟩, ⟨340, "DU/1994/414"⟩, ⟨343, "DU/1994/414"⟩, ⟨349, "DU/2004/880"⟩, ⟨350, "DU/2004/880"⟩, ⟨354, "DU/1997/741"⟩, ⟨364, "DU/1997/741"⟩, ⟨366, "DU/1991/444"⟩, ⟨367, "DU/1991/444"⟩, ⟨371, "DU/1991/444"⟩, ⟨373, "DU/2017/1566"⟩, ⟨375, "DU/2017/1566"⟩, ⟨383, "DU/2017/1566"⟩, ⟨385, "DU/2017/1566"⟩, ⟨387, "DU/1994/414"⟩, ⟨393, "DU/2017/1566"⟩, ⟨396, "DU/2017/1566"⟩, ⟨397, "DU/2017/1566"⟩, ⟨402, "DU/2008/1227"⟩, ⟨409, "DU/2008/1227"⟩, ⟨415, "DU/1989/163"⟩, ⟨435, "DU/2008/1227"⟩, ⟨439, "DU/2011/981"⟩, ⟨444, "DU/1997/741"⟩, ⟨447, "DU/1997/348"⟩, ⟨449, "DU/1997/348"⟩, ⟨450, "DU/1997/348"⟩, ⟨473, "DU/1966/151"⟩, ⟨476, "DU/1997/741"⟩, ⟨482, "DU/1960/168"⟩, ⟨486, "DU/1960/168"⟩, ⟨491, "DU/1964/296"⟩, ⟨493, "DU/1960/168"⟩, ⟨498, "DU/1994/414"⟩, ⟨502, "DU/2002/1270"⟩, ⟨507, "DU/2008/1227"⟩, ⟨508, "DU/2008/1227"⟩, ⟨509, "DU/2008/1227"⟩, ⟨512, "DU/1960/168"⟩, ⟨513, "DU/1960/168"⟩, ⟨515, "DU/1960/168"⟩, ⟨516, "DU/1960/168"⟩, ⟨519, "DU/2008/1227"⟩, ⟨535, "DU/2008/1227"⟩, ⟨537, "DU/2019/630"⟩, ⟨550, "DU/2009/1240"⟩, ⟨569, "DU/2008/1227"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨477, "DU/2004/1800"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1501

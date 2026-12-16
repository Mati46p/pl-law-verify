import PlLaw.Ext

/-! DU/2006/1119: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_1119
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1981/101" => .obowiazujacy
  | "DU/1993/34" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/592" => .uchylony
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/938" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1997/940" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1999/483" => .uchylony
  | "DU/1999/999" => .obowiazujacy
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2000/1252" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2003/1153" => .obowiazujacy
  | "DU/2004/1205" => .obowiazujacy
  | "DU/2004/1207" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2005/1537" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2008/1507" => .obowiazujacy
  | "DU/2009/1070" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2011/715" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2015/1348" => .obowiazujacy
  | "DU/2015/1513" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2015/238" => .obowiazujacy
  | "DU/2016/1823" => .obowiazujacy
  | "DU/2016/2261" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2017/2486" => .obowiazujacy
  | "DU/2017/819" => .obowiazujacy
  | "DU/2018/1560" => .obowiazujacy
  | "DU/2018/2215" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2022/1488" => .obowiazujacy
  | "DU/2023/1843" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | "DU/2025/1069" => .obowiazujacy
  | "DU/2025/146" => .obowiazujacy
  | "DU/2026/252" => .obowiazujacy
  | "DU/2026/644" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/1997/939"⟩, ⟨3, "DU/1997/938"⟩, ⟨3, "DU/1997/940"⟩, ⟨3, "DU/2000/1252"⟩, ⟨4, "DU/1997/934"⟩, ⟨4, "DU/2004/1207"⟩, ⟨4, "DU/2004/1205"⟩, ⟨4, "DU/2003/1153"⟩, ⟨4, "DU/2008/1507"⟩, ⟨4, "DU/2018/2215"⟩, ⟨5, "DU/2015/1844"⟩, ⟨5, "DU/2017/2486"⟩, ⟨5, "DU/2003/1153"⟩, ⟨5, "DU/2005/1538"⟩, ⟨5, "DU/2005/1539"⟩, ⟨5, "DU/2004/1546"⟩, ⟨5, "DU/2000/1099"⟩, ⟨5, "DU/2005/1537"⟩, ⟨6, "DU/2011/1175"⟩, ⟨10, "DU/2012/855"⟩, ⟨11, "DU/2017/819"⟩, ⟨15, "DU/2022/1488"⟩, ⟨16, "DU/2011/715"⟩, ⟨18, "DU/2025/146"⟩, ⟨19, "DU/2003/1153"⟩, ⟨19, "DU/2005/1537"⟩, ⟨39, "DU/1960/168"⟩, ⟨41, "DU/2005/1539"⟩, ⟨79, "DU/2005/565"⟩, ⟨80, "DU/2018/646"⟩, ⟨100, "DU/2016/996"⟩, ⟨100, "DU/2005/1538"⟩, ⟨117, "DU/2015/238"⟩, ⟨118, "DU/2005/1538"⟩, ⟨119, "DU/2005/1538"⟩, ⟨126, "DU/1994/591"⟩, ⟨138, "DU/1994/591"⟩, ⟨151, "DU/1994/591"⟩, ⟨163, "DU/1994/591"⟩, ⟨172, "DU/2023/1843"⟩, ⟨180, "DU/2005/565"⟩, ⟨181, "DU/2018/646"⟩, ⟨208, "DU/1994/591"⟩, ⟨227, "DU/2005/565"⟩, ⟨229, "DU/2018/1560"⟩, ⟨230, "DU/1993/34"⟩, ⟨261, "DU/2017/2486"⟩, ⟨274, "DU/2017/1089"⟩, ⟨280, "DU/1964/296"⟩, ⟨282, "DU/1997/934"⟩, ⟨282, "DU/2017/2486"⟩, ⟨282, "DU/2005/1538"⟩, ⟨282, "DU/2008/1507"⟩, ⟨282, "DU/2011/715"⟩, ⟨287, "DU/1997/934"⟩, ⟨287, "DU/2017/2486"⟩, ⟨287, "DU/2005/1538"⟩, ⟨287, "DU/2011/1175"⟩, ⟨287, "DU/2017/819"⟩, ⟨323, "DU/1974/141"⟩, ⟨346, "DU/1960/168"⟩, ⟨347, "DU/2018/646"⟩, ⟨348, "DU/1960/168"⟩, ⟨349, "DU/1960/168"⟩, ⟨350, "DU/1960/168"⟩, ⟨351, "DU/1960/168"⟩, ⟨354, "DU/1999/999"⟩, ⟨355, "DU/1960/168"⟩, ⟨357, "DU/1960/168"⟩, ⟨426, "DU/2015/1513"⟩, ⟨426, "DU/2016/996"⟩, ⟨455, "DU/2005/1538"⟩, ⟨474, "DU/2005/1537"⟩, ⟨477, "DU/2011/1175"⟩, ⟨480, "DU/2011/1175"⟩, ⟨481, "DU/2011/1175"⟩, ⟨482, "DU/2011/1175"⟩, ⟨483, "DU/2011/1175"⟩, ⟨486, "DU/2011/1175"⟩, ⟨489, "DU/2011/1175"⟩, ⟨492, "DU/2011/1175"⟩, ⟨518, "DU/2005/1538"⟩, ⟨542, "DU/2017/1089"⟩, ⟨550, "DU/2002/676"⟩, ⟨554, "DU/1997/741"⟩, ⟨555, "DU/1997/741"⟩, ⟨557, "DU/2016/2261"⟩, ⟨561, "DU/2005/565"⟩, ⟨575, "DU/2009/1070"⟩, ⟨589, "DU/1964/296"⟩, ⟨590, "DU/2016/1823"⟩, ⟨594, "DU/1960/168"⟩, ⟨625, "DU/1960/168"⟩, ⟨625, "DU/1997/553"⟩, ⟨627, "DU/1960/168"⟩, ⟨639, "DU/1966/151"⟩, ⟨642, "DU/1960/168"⟩, ⟨645, "DU/1997/926"⟩, ⟨707, "DU/1960/168"⟩, ⟨727, "DU/1960/168"⟩, ⟨748, "DU/2005/565"⟩, ⟨771, "DU/2024/1221"⟩, ⟨774, "DU/2018/1560"⟩, ⟨775, "DU/2018/1560"⟩, ⟨781, "DU/2018/1560"⟩, ⟨787, "DU/2005/1538"⟩, ⟨801, "DU/1960/168"⟩, ⟨821, "DU/1994/591"⟩, ⟨828, "DU/2018/1560"⟩, ⟨830, "DU/2018/646"⟩, ⟨852, "DU/2005/565"⟩, ⟨854, "DU/2005/565"⟩, ⟨858, "DU/2018/646"⟩, ⟨861, "DU/2017/1089"⟩, ⟨877, "DU/2005/1539"⟩, ⟨878, "DU/2005/1539"⟩, ⟨881, "DU/2005/1539"⟩, ⟨882, "DU/2005/1539"⟩, ⟨885, "DU/2005/1539"⟩, ⟨887, "DU/2005/1539"⟩, ⟨901, "DU/2005/1539"⟩, ⟨910, "DU/2005/1539"⟩, ⟨912, "DU/2005/1539"⟩, ⟨965, "DU/1997/926"⟩, ⟨966, "DU/1960/168"⟩, ⟨967, "DU/2018/1560"⟩, ⟨978, "DU/2009/1240"⟩, ⟨986, "DU/2015/1348"⟩, ⟨986, "DU/1997/926"⟩, ⟨989, "DU/2012/855"⟩, ⟨992, "DU/1998/1118"⟩, ⟨993, "DU/1981/101"⟩, ⟨1040, "DU/2025/1069"⟩, ⟨1054, "DU/2026/644"⟩, ⟨1070, "DU/2026/252"⟩, ⟨1082, "DU/1997/939"⟩, ⟨1085, "DU/2004/1205"⟩, ⟨1087, "DU/2005/1537"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1026, "DU/1999/483"⟩, ⟨1027, "DU/1999/483"⟩, ⟨1081, "DU/1994/592"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_1119

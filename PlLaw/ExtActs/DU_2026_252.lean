import PlLaw.Ext

/-! DU/2026/252: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2026_252
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1985/60" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/43" => .obowiazujacy
  | "DU/1997/681" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2000/1321" => .obowiazujacy
  | "DU/2000/580" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2001/43" => .obowiazujacy
  | "DU/2001/747" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1301" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/1800" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2008/1055" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/1368" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2011/789" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2016/781" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/1000" => .obowiazujacy
  | "DU/2018/1560" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2019/1572" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2021/2333" => .obowiazujacy
  | "DU/2023/1703" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | "DU/2024/1222" => .obowiazujacy
  | "DU/2026/252" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2018/1560"⟩, ⟨299, "DU/1990/95"⟩, ⟨304, "DU/1991/131"⟩, ⟨304, "DU/2018/1560"⟩, ⟨305, "DU/1991/400"⟩, ⟨306, "DU/2021/2333"⟩, ⟨308, "DU/1997/769"⟩, ⟨310, "DU/2018/1560"⟩, ⟨311, "DU/2018/1560"⟩, ⟨313, "DU/1997/926"⟩, ⟨314, "DU/1998/576"⟩, ⟨319, "DU/1998/578"⟩, ⟨324, "DU/1998/887"⟩, ⟨325, "DU/2000/580"⟩, ⟨325, "DU/2018/1560"⟩, ⟨326, "DU/2000/1321"⟩, ⟨327, "DU/2002/1301"⟩, ⟨328, "DU/2006/1119"⟩, ⟨333, "DU/2018/1560"⟩, ⟨336, "DU/2018/1560"⟩, ⟨337, "DU/2018/1560"⟩, ⟨339, "DU/2011/657"⟩, ⟨340, "DU/2016/1579"⟩, ⟨350, "DU/2018/1000"⟩, ⟨351, "DU/2019/2019"⟩, ⟨358, "DU/2018/1560"⟩, ⟨359, "DU/2021/2333"⟩, ⟨372, "DU/2023/1703"⟩, ⟨373, "DU/2024/1221"⟩, ⟨374, "DU/2024/1222"⟩, ⟨383, "DU/2005/565"⟩, ⟨605, "DU/2026/252"⟩, ⟨605, "DU/2011/981"⟩, ⟨605, "DU/1997/348"⟩, ⟨605, "DU/2011/789"⟩, ⟨605, "DU/2002/1112"⟩, ⟨605, "DU/2003/789"⟩, ⟨605, "DU/2001/43"⟩, ⟨605, "DU/2008/1055"⟩, ⟨605, "DU/2011/1368"⟩, ⟨605, "DU/1985/60"⟩, ⟨605, "DU/1997/939"⟩, ⟨605, "DU/2012/855"⟩, ⟨605, "DU/2005/1538"⟩, ⟨605, "DU/2011/654"⟩, ⟨605, "DU/2006/1410"⟩, ⟨605, "DU/1997/681"⟩, ⟨605, "DU/2004/2135"⟩, ⟨605, "DU/2001/1381"⟩, ⟨605, "DU/2001/747"⟩, ⟨605, "DU/2024/1221"⟩, ⟨607, "DU/2009/1240"⟩, ⟨608, "DU/2009/1240"⟩, ⟨618, "DU/2017/1566"⟩, ⟨619, "DU/2019/1572"⟩, ⟨625, "DU/2016/781"⟩, ⟨627, "DU/2017/59"⟩, ⟨628, "DU/2011/887"⟩, ⟨629, "DU/2004/593"⟩, ⟨632, "DU/1998/576"⟩, ⟨634, "DU/2012/1529"⟩, ⟨634, "DU/2011/789"⟩, ⟨634, "DU/2013/21"⟩, ⟨634, "DU/1995/439"⟩, ⟨634, "DU/2018/1668"⟩, ⟨634, "DU/1997/43"⟩, ⟨642, "DU/2023/1703"⟩, ⟨657, "DU/1990/95"⟩, ⟨657, "DU/1997/769"⟩, ⟨657, "DU/1998/887"⟩, ⟨657, "DU/2006/1119"⟩, ⟨657, "DU/2018/1000"⟩, ⟨657, "DU/2023/1703"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨403, "DU/2004/1800"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2026_252

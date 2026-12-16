import PlLaw.Ext

/-! DU/2001/1353: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_1353
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1997/24" => .obowiazujacy
  | "DU/1997/539" => .obowiazujacy
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/724" => .obowiazujacy
  | "DU/1997/740" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/1117" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2005/1411" => .obowiazujacy
  | "DU/2005/1485" => .obowiazujacy
  | "DU/2005/1493" => .obowiazujacy
  | "DU/2005/1537" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2013/628" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2016/904" => .obowiazujacy
  | "DU/2017/1086" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/125" => .obowiazujacy
  | "DU/2019/53" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2022/1488" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | "DU/2025/179" => .obowiazujacy
  | "DU/2026/50" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨32, "DU/2016/904"⟩, ⟨57, "DU/1997/740"⟩, ⟨64, "DU/1998/1117"⟩, ⟨65, "DU/2020/2320"⟩, ⟨65, "DU/2016/904"⟩, ⟨106, "DU/2010/1228"⟩, ⟨127, "DU/2022/655"⟩, ⟨137, "DU/2010/1228"⟩, ⟨215, "DU/1998/1117"⟩, ⟨300, "DU/2005/1493"⟩, ⟨305, "DU/1997/776"⟩, ⟨316, "DU/1990/179"⟩, ⟨329, "DU/1990/179"⟩, ⟨330, "DU/1990/179"⟩, ⟨345, "DU/1964/296"⟩, ⟨368, "DU/1964/296"⟩, ⟨387, "DU/1964/93"⟩, ⟨390, "DU/1997/724"⟩, ⟨411, "DU/1964/296"⟩, ⟨415, "DU/1964/296"⟩, ⟨448, "DU/2013/628"⟩, ⟨462, "DU/2019/125"⟩, ⟨463, "DU/2019/125"⟩, ⟨489, "DU/2024/1221"⟩, ⟨490, "DU/2012/1529"⟩, ⟨491, "DU/2002/1204"⟩, ⟨519, "DU/2024/1221"⟩, ⟨520, "DU/2024/1221"⟩, ⟨539, "DU/1997/554"⟩, ⟨540, "DU/2003/1568"⟩, ⟨540, "DU/1983/173"⟩, ⟨540, "DU/2017/1086"⟩, ⟨540, "DU/1997/24"⟩, ⟨540, "DU/1997/539"⟩, ⟨541, "DU/2005/1411"⟩, ⟨542, "DU/2005/1485"⟩, ⟨544, "DU/1999/930"⟩, ⟨572, "DU/2018/646"⟩, ⟨629, "DU/2022/655"⟩, ⟨640, "DU/2019/53"⟩, ⟨653, "DU/2012/855"⟩, ⟨654, "DU/1997/939"⟩, ⟨656, "DU/2000/1099"⟩, ⟨657, "DU/2004/1546"⟩, ⟨658, "DU/2005/1538"⟩, ⟨659, "DU/2015/1844"⟩, ⟨660, "DU/1997/934"⟩, ⟨661, "DU/2005/1537"⟩, ⟨662, "DU/2022/1488"⟩, ⟨667, "DU/1997/926"⟩, ⟨668, "DU/1997/939"⟩, ⟨669, "DU/1998/887"⟩, ⟨670, "DU/2000/1099"⟩, ⟨671, "DU/2004/1546"⟩, ⟨672, "DU/2005/1538"⟩, ⟨673, "DU/2015/1844"⟩, ⟨686, "DU/2013/628"⟩, ⟨687, "DU/2013/628"⟩, ⟨688, "DU/2013/628"⟩, ⟨732, "DU/2013/628"⟩, ⟨733, "DU/2013/628"⟩, ⟨734, "DU/2013/628"⟩, ⟨745, "DU/2025/179"⟩, ⟨746, "DU/2026/50"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_1353

import PlLaw.Ext

/-! DU/2018/5: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_5
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1971/114" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/124" => .obowiazujacy
  | "DU/1982/145" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1991/179" => .obowiazujacy
  | "DU/1991/27" => .obowiazujacy
  | "DU/1991/91" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/753" => .obowiazujacy
  | "DU/1998/1016" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1083" => .uchylony
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/509" => .obowiazujacy
  | "DU/2002/2052" => .uchylony
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2009/1708" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2011/1038" => .obowiazujacy
  | "DU/2011/235" => .obowiazujacy
  | "DU/2011/714" => .obowiazujacy
  | "DU/2015/1994" => .obowiazujacy
  | "DU/2016/1254" => .uchylony
  | "DU/2016/177" => .obowiazujacy
  | "DU/2016/2103" => .obowiazujacy
  | "DU/2016/2261" => .obowiazujacy
  | "DU/2017/1452" => .obowiazujacy
  | "DU/2017/38" => .obowiazujacy
  | "DU/2018/2507" => .obowiazujacy
  | "DU/2018/3" => .obowiazujacy
  | "DU/2018/5" => .obowiazujacy
  | "DU/2018/771" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2021/1342" => .obowiazujacy
  | "DU/2021/1850" => .uchylony
  | "DU/2021/269" => .uchylony
  | "DU/2021/628" => .uchylony
  | "DU/2022/1124" => .uchylony
  | "DU/2022/1166" => .uchylony
  | "DU/2022/1184" => .uchylony
  | "DU/2022/1268" => .obowiazujacy
  | "DU/2022/1799" => .uchylony
  | "DU/2022/2250" => .uchylony
  | "DU/2023/102" => .obowiazujacy
  | "DU/2023/1030" => .obowiazujacy
  | "DU/2023/1093" => .uchylony
  | "DU/2023/1213" => .uchylony
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2023/1251" => .uchylony
  | "DU/2023/1284" => .uchylony
  | "DU/2023/1394" => .obowiazujacy
  | "DU/2023/1429" => .obowiazujacy
  | "DU/2023/1465" => .uchylony
  | "DU/2023/1532" => .obowiazujacy
  | "DU/2023/154" => .uchylony
  | "DU/2023/1550" => .uchylony
  | "DU/2023/1615" => .obowiazujacy
  | "DU/2023/1672" => .obowiazujacy
  | "DU/2023/1691" => .uchylony
  | "DU/2023/1860" => .obowiazujacy
  | "DU/2023/1917" => .uchylony
  | "DU/2023/1938" => .obowiazujacy
  | "DU/2023/1963" => .obowiazujacy
  | "DU/2023/1972" => .obowiazujacy
  | "DU/2023/2119" => .uchylony
  | "DU/2023/2125" => .uchylony
  | "DU/2023/2780" => .uchylony
  | "DU/2023/303" => .uchylony
  | "DU/2023/654" => .uchylony
  | "DU/2023/818" => .obowiazujacy
  | "DU/2023/909" => .obowiazujacy
  | "DU/2024/17" => .uchylony
  | "DU/2024/273" => .uchylony
  | "DU/2024/334" => .obowiazujacy
  | "DU/2024/338" => .uchylony
  | "DU/2024/37" => .uchylony
  | "DU/2024/390" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2018/5"⟩, ⟨1, "DU/2023/1532"⟩, ⟨2, "DU/2023/1672"⟩, ⟨4, "DU/2023/1532"⟩, ⟨5, "DU/2023/1672"⟩, ⟨45, "DU/2024/334"⟩, ⟨45, "DU/2001/1070"⟩, ⟨46, "DU/1982/214"⟩, ⟨46, "DU/1974/141"⟩, ⟨177, "DU/2023/818"⟩, ⟨177, "DU/2023/1963"⟩, ⟨177, "DU/1997/555"⟩, ⟨177, "DU/1999/930"⟩, ⟨177, "DU/2001/1148"⟩, ⟨190, "DU/2023/1030"⟩, ⟨190, "DU/2023/1532"⟩, ⟨204, "DU/2022/1268"⟩, ⟨204, "DU/2023/1860"⟩, ⟨204, "DU/2023/1394"⟩, ⟨204, "DU/2023/1615"⟩, ⟨204, "DU/2023/1972"⟩, ⟨204, "DU/2023/102"⟩, ⟨204, "DU/2021/1342"⟩, ⟨204, "DU/2023/1234"⟩, ⟨204, "DU/1982/124"⟩, ⟨204, "DU/1982/145"⟩, ⟨204, "DU/1991/27"⟩, ⟨204, "DU/1991/91"⟩, ⟨204, "DU/1991/179"⟩, ⟨204, "DU/1997/753"⟩, ⟨204, "DU/1998/1016"⟩, ⟨204, "DU/2001/509"⟩, ⟨204, "DU/2001/1070"⟩, ⟨204, "DU/2009/1708"⟩, ⟨204, "DU/2011/1038"⟩, ⟨204, "DU/2015/1994"⟩, ⟨204, "DU/2016/177"⟩, ⟨204, "DU/2018/771"⟩, ⟨236, "DU/1964/296"⟩, ⟨266, "DU/1998/1016"⟩, ⟨275, "DU/2006/1592"⟩, ⟨277, "DU/2023/1615"⟩, ⟨277, "DU/2011/714"⟩, ⟨302, "DU/1998/1016"⟩, ⟨313, "DU/2006/1592"⟩, ⟨314, "DU/2006/1592"⟩, ⟨315, "DU/2006/1592"⟩, ⟨316, "DU/1982/124"⟩, ⟨348, "DU/2010/1228"⟩, ⟨368, "DU/2001/1070"⟩, ⟨370, "DU/2001/1070"⟩, ⟨377, "DU/2023/1429"⟩, ⟨377, "DU/2023/1672"⟩, ⟨377, "DU/1998/1118"⟩, ⟨409, "DU/1999/636"⟩, ⟨410, "DU/1999/636"⟩, ⟨411, "DU/1999/636"⟩, ⟨412, "DU/2023/909"⟩, ⟨412, "DU/2023/1938"⟩, ⟨412, "DU/1999/636"⟩, ⟨412, "DU/2008/1570"⟩, ⟨415, "DU/2011/235"⟩, ⟨418, "DU/1999/636"⟩, ⟨419, "DU/1999/636"⟩, ⟨424, "DU/2001/1070"⟩, ⟨437, "DU/1997/553"⟩, ⟨442, "DU/1964/296"⟩, ⟨468, "DU/1998/1016"⟩, ⟨490, "DU/1998/1016"⟩, ⟨503, "DU/1998/1118"⟩, ⟨509, "DU/2001/1070"⟩, ⟨521, "DU/1971/114"⟩, ⟨521, "DU/2001/1148"⟩, ⟨526, "DU/1997/753"⟩, ⟨626, "DU/1964/296"⟩, ⟨627, "DU/1997/555"⟩, ⟨639, "DU/1964/296"⟩, ⟨657, "DU/2001/1070"⟩, ⟨713, "DU/1982/124"⟩, ⟨714, "DU/1982/145"⟩, ⟨715, "DU/1991/27"⟩, ⟨716, "DU/1991/91"⟩, ⟨717, "DU/1991/179"⟩, ⟨720, "DU/2001/509"⟩, ⟨723, "DU/2009/1708"⟩, ⟨724, "DU/2011/1038"⟩, ⟨726, "DU/2015/1994"⟩, ⟨751, "DU/2018/2507"⟩, ⟨752, "DU/2018/2507"⟩, ⟨762, "DU/2016/2103"⟩, ⟨762, "DU/2016/2261"⟩, ⟨762, "DU/2017/38"⟩, ⟨762, "DU/2017/1452"⟩, ⟨762, "DU/2018/3"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/1093"⟩, ⟨46, "DU/2023/1917"⟩, ⟨46, "DU/2023/1465"⟩, ⟨177, "DU/2024/37"⟩, ⟨177, "DU/2023/654"⟩, ⟨177, "DU/2022/1124"⟩, ⟨204, "DU/2022/1184"⟩, ⟨204, "DU/2022/1166"⟩, ⟨204, "DU/2023/154"⟩, ⟨204, "DU/2022/1799"⟩, ⟨204, "DU/2021/1850"⟩, ⟨204, "DU/2022/2250"⟩, ⟨204, "DU/2023/303"⟩, ⟨204, "DU/2023/2125"⟩, ⟨204, "DU/2021/628"⟩, ⟨204, "DU/2023/1213"⟩, ⟨204, "DU/2024/390"⟩, ⟨204, "DU/2023/1691"⟩, ⟨236, "DU/2023/1550"⟩, ⟨275, "DU/2024/273"⟩, ⟨277, "DU/2021/269"⟩, ⟨377, "DU/2023/1251"⟩, ⟨409, "DU/2023/2780"⟩, ⟨412, "DU/2023/1284"⟩, ⟨415, "DU/2024/338"⟩, ⟨437, "DU/2024/17"⟩, ⟨521, "DU/2023/2119"⟩, ⟨722, "DU/2001/1083"⟩, ⟨762, "DU/2016/1254"⟩, ⟨762, "DU/2002/2052"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_5

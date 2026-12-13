import PlLaw.Ext

/-! DU/2022/1933: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_1933
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/214" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1996/491" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/777" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2000/580" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2004/1800" => .uchylony
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2010/523" => .obowiazujacy
  | "DU/2011/1371" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2013/628" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2016/862" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2019/742" => .uchylony
  | "DU/2020/152" => .uchylony
  | "DU/2020/2072" => .uchylony
  | "DU/2020/537" => .uchylony
  | "DU/2021/1064" => .uchylony
  | "DU/2021/1080" => .obowiazujacy
  | "DU/2021/1130" => .uchylony
  | "DU/2021/1236" => .obowiazujacy
  | "DU/2021/1540" => .uchylony
  | "DU/2021/1607" => .uchylony
  | "DU/2021/1709" => .uchylony
  | "DU/2021/1728" => .obowiazujacy
  | "DU/2021/179" => .uchylony
  | "DU/2021/1893" => .uchylony
  | "DU/2021/1899" => .uchylony
  | "DU/2021/2073" => .uchylony
  | "DU/2021/2140" => .obowiazujacy
  | "DU/2021/2328" => .obowiazujacy
  | "DU/2021/2439" => .uchylony
  | "DU/2021/2447" => .obowiazujacy
  | "DU/2021/2448" => .obowiazujacy
  | "DU/2022/1009" => .uchylony
  | "DU/2022/1079" => .obowiazujacy
  | "DU/2022/1115" => .obowiazujacy
  | "DU/2022/1259" => .obowiazujacy
  | "DU/2022/1265" => .obowiazujacy
  | "DU/2022/1301" => .obowiazujacy
  | "DU/2022/1358" => .obowiazujacy
  | "DU/2022/1374" => .obowiazujacy
  | "DU/2022/1416" => .uchylony
  | "DU/2022/1488" => .obowiazujacy
  | "DU/2022/1500" => .uchylony
  | "DU/2022/1523" => .uchylony
  | "DU/2022/1626" => .uchylony
  | "DU/2022/1648" => .uchylony
  | "DU/2022/166" => .uchylony
  | "DU/2022/170" => .uchylony
  | "DU/2022/1700" => .obowiazujacy
  | "DU/2022/1710" => .uchylony
  | "DU/2022/1812" => .obowiazujacy
  | "DU/2022/1846" => .obowiazujacy
  | "DU/2022/1855" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2022/813" => .uchylony
  | "DU/2022/896" => .uchylony
  | "DU/2022/924" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2021/1728"⟩, ⟨0, "DU/2021/2448"⟩, ⟨0, "DU/2022/655"⟩, ⟨0, "DU/2022/1115"⟩, ⟨0, "DU/2022/1855"⟩, ⟨0, "DU/2010/523"⟩, ⟨267, "DU/2021/2447"⟩, ⟨267, "DU/2021/2448"⟩, ⟨267, "DU/1982/214"⟩, ⟨268, "DU/2022/1301"⟩, ⟨268, "DU/1995/702"⟩, ⟨269, "DU/2021/2448"⟩, ⟨269, "DU/2022/1488"⟩, ⟨269, "DU/1996/491"⟩, ⟨272, "DU/2022/1855"⟩, ⟨272, "DU/1997/777"⟩, ⟨275, "DU/1997/926"⟩, ⟨278, "DU/1997/939"⟩, ⟨279, "DU/1997/943"⟩, ⟨282, "DU/2022/1079"⟩, ⟨282, "DU/2022/1115"⟩, ⟨282, "DU/2022/1265"⟩, ⟨282, "DU/1998/887"⟩, ⟨283, "DU/2022/1700"⟩, ⟨283, "DU/2000/580"⟩, ⟨284, "DU/2022/1488"⟩, ⟨284, "DU/2000/1099"⟩, ⟨285, "DU/2022/655"⟩, ⟨285, "DU/2022/1374"⟩, ⟨285, "DU/2001/1189"⟩, ⟨290, "DU/2021/1080"⟩, ⟨290, "DU/2021/1236"⟩, ⟨290, "DU/2022/655"⟩, ⟨290, "DU/2022/1259"⟩, ⟨290, "DU/2001/1070"⟩, ⟨291, "DU/2022/1488"⟩, ⟨291, "DU/2004/1546"⟩, ⟨293, "DU/2022/1488"⟩, ⟨293, "DU/2005/1538"⟩, ⟨294, "DU/2022/1358"⟩, ⟨294, "DU/2022/1488"⟩, ⟨294, "DU/2012/855"⟩, ⟨295, "DU/2022/655"⟩, ⟨295, "DU/2010/1228"⟩, ⟨298, "DU/2011/1371"⟩, ⟨299, "DU/2012/1529"⟩, ⟨300, "DU/2022/1700"⟩, ⟨300, "DU/2013/628"⟩, ⟨306, "DU/2021/2140"⟩, ⟨306, "DU/2021/2328"⟩, ⟨306, "DU/2022/655"⟩, ⟨306, "DU/2022/1488"⟩, ⟨306, "DU/2015/1844"⟩, ⟨307, "DU/2022/1700"⟩, ⟨307, "DU/2016/862"⟩, ⟨308, "DU/2016/1947"⟩, ⟨311, "DU/2022/1812"⟩, ⟨311, "DU/2019/2019"⟩, ⟨319, "DU/1994/214"⟩, ⟨365, "DU/2022/1846"⟩, ⟨365, "DU/1997/741"⟩, ⟨368, "DU/1997/741"⟩, ⟨370, "DU/1997/741"⟩, ⟨371, "DU/1997/741"⟩, ⟨372, "DU/1997/741"⟩, ⟨374, "DU/1997/741"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/1064"⟩, ⟨267, "DU/2020/537"⟩, ⟨268, "DU/2022/166"⟩, ⟨269, "DU/2021/2073"⟩, ⟨272, "DU/2021/179"⟩, ⟨275, "DU/2021/1540"⟩, ⟨278, "DU/2021/2439"⟩, ⟨279, "DU/2021/1893"⟩, ⟨282, "DU/2022/1009"⟩, ⟨283, "DU/2021/1709"⟩, ⟨284, "DU/2022/170"⟩, ⟨285, "DU/2021/1607"⟩, ⟨290, "DU/2020/2072"⟩, ⟨291, "DU/2022/1523"⟩, ⟨292, "DU/2022/1648"⟩, ⟨292, "DU/2004/1800"⟩, ⟨293, "DU/2022/1500"⟩, ⟨294, "DU/2022/924"⟩, ⟨295, "DU/2019/742"⟩, ⟨299, "DU/2022/896"⟩, ⟨300, "DU/2022/1416"⟩, ⟨306, "DU/2021/1130"⟩, ⟨307, "DU/2020/152"⟩, ⟨308, "DU/2022/813"⟩, ⟨311, "DU/2022/1710"⟩, ⟨319, "DU/2022/1626"⟩, ⟨365, "DU/2021/1899"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_1933

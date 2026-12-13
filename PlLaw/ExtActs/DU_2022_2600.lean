import PlLaw.Ext

/-! DU/2022/2600: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_2600
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1971/114" => .obowiazujacy
  | "DU/1973/152" => .obowiazujacy
  | "DU/1983/223" => .uchylony
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1995/443" => .obowiazujacy
  | "DU/1996/491" => .obowiazujacy
  | "DU/1997/1083" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1998/715" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2002/1661" => .obowiazujacy
  | "DU/2005/1485" => .obowiazujacy
  | "DU/2009/1149" => .obowiazujacy
  | "DU/2009/1589" => .obowiazujacy
  | "DU/2010/626" => .obowiazujacy
  | "DU/2011/1431" => .obowiazujacy
  | "DU/2013/1247" => .obowiazujacy
  | "DU/2015/396" => .obowiazujacy
  | "DU/2016/862" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/5" => .obowiazujacy
  | "DU/2020/152" => .uchylony
  | "DU/2020/2050" => .uchylony
  | "DU/2020/358" => .uchylony
  | "DU/2021/1177" => .obowiazujacy
  | "DU/2021/1214" => .uchylony
  | "DU/2021/1728" => .obowiazujacy
  | "DU/2021/1805" => .uchylony
  | "DU/2021/1882" => .uchylony
  | "DU/2021/1904" => .uchylony
  | "DU/2021/2333" => .obowiazujacy
  | "DU/2021/53" => .uchylony
  | "DU/2021/575" => .uchylony
  | "DU/2022/1002" => .obowiazujacy
  | "DU/2022/1061" => .uchylony
  | "DU/2022/1115" => .obowiazujacy
  | "DU/2022/1138" => .uchylony
  | "DU/2022/1259" => .obowiazujacy
  | "DU/2022/1301" => .obowiazujacy
  | "DU/2022/1375" => .uchylony
  | "DU/2022/1488" => .obowiazujacy
  | "DU/2022/1692" => .obowiazujacy
  | "DU/2022/1700" => .obowiazujacy
  | "DU/2022/1726" => .obowiazujacy
  | "DU/2022/1768" => .obowiazujacy
  | "DU/2022/1783" => .obowiazujacy
  | "DU/2022/1855" => .obowiazujacy
  | "DU/2022/1933" => .obowiazujacy
  | "DU/2022/1967" => .obowiazujacy
  | "DU/2022/2127" => .obowiazujacy
  | "DU/2022/2151" => .uchylony
  | "DU/2022/2180" => .obowiazujacy
  | "DU/2022/2280" => .obowiazujacy
  | "DU/2022/2311" => .obowiazujacy
  | "DU/2022/2339" => .obowiazujacy
  | "DU/2022/2487" => .uchylony
  | "DU/2022/2581" => .obowiazujacy
  | "DU/2022/2582" => .obowiazujacy
  | "DU/2022/2589" => .obowiazujacy
  | "DU/2022/479" => .uchylony
  | "DU/2022/480" => .obowiazujacy
  | "DU/2022/583" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2022/859" => .uchylony
  | "DU/2022/988" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2022/1726"⟩, ⟨0, "DU/2022/1855"⟩, ⟨0, "DU/2022/2339"⟩, ⟨0, "DU/1997/553"⟩, ⟨218, "DU/1964/296"⟩, ⟨219, "DU/2022/1301"⟩, ⟨219, "DU/2022/1692"⟩, ⟨219, "DU/2022/1967"⟩, ⟨219, "DU/2022/2127"⟩, ⟨219, "DU/2022/2180"⟩, ⟨219, "DU/1966/151"⟩, ⟨220, "DU/2022/2311"⟩, ⟨220, "DU/2022/2581"⟩, ⟨220, "DU/1971/114"⟩, ⟨231, "DU/1995/443"⟩, ⟨231, "DU/2003/2272"⟩, ⟨231, "DU/2011/1431"⟩, ⟨231, "DU/2013/1247"⟩, ⟨231, "DU/2022/655"⟩, ⟨231, "DU/1973/152"⟩, ⟨234, "DU/1990/179"⟩, ⟨235, "DU/2022/1115"⟩, ⟨235, "DU/2022/1855"⟩, ⟨235, "DU/1990/462"⟩, ⟨238, "DU/1996/491"⟩, ⟨239, "DU/2022/1855"⟩, ⟨239, "DU/2022/2582"⟩, ⟨239, "DU/1997/555"⟩, ⟨271, "DU/1997/557"⟩, ⟨290, "DU/1997/554"⟩, ⟨290, "DU/1997/1083"⟩, ⟨290, "DU/1998/715"⟩, ⟨290, "DU/2009/1149"⟩, ⟨290, "DU/2009/1589"⟩, ⟨290, "DU/2010/626"⟩, ⟨291, "DU/2022/1002"⟩, ⟨291, "DU/2022/1768"⟩, ⟨291, "DU/2022/1783"⟩, ⟨291, "DU/2022/2589"⟩, ⟨291, "DU/1997/602"⟩, ⟨292, "DU/2022/1301"⟩, ⟨292, "DU/1999/930"⟩, ⟨295, "DU/2022/655"⟩, ⟨295, "DU/2022/1488"⟩, ⟨295, "DU/2001/1353"⟩, ⟨296, "DU/2021/1177"⟩, ⟨296, "DU/2022/1488"⟩, ⟨296, "DU/2022/1726"⟩, ⟨296, "DU/2002/1661"⟩, ⟨297, "DU/2005/1485"⟩, ⟨301, "DU/2015/396"⟩, ⟨302, "DU/2022/1700"⟩, ⟨302, "DU/2022/1933"⟩, ⟨302, "DU/2016/862"⟩, ⟨303, "DU/2021/1728"⟩, ⟨303, "DU/2021/2333"⟩, ⟨303, "DU/2022/655"⟩, ⟨303, "DU/2022/1115"⟩, ⟨303, "DU/2018/138"⟩, ⟨304, "DU/2022/480"⟩, ⟨304, "DU/2022/1259"⟩, ⟨304, "DU/2022/2280"⟩, ⟨304, "DU/2018/5"⟩, ⟨305, "DU/2022/583"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/1138"⟩, ⟨218, "DU/2021/1805"⟩, ⟨219, "DU/2022/479"⟩, ⟨220, "DU/2022/2151"⟩, ⟨231, "DU/1983/223"⟩, ⟨234, "DU/2021/1882"⟩, ⟨235, "DU/2022/1061"⟩, ⟨238, "DU/2022/2487"⟩, ⟨239, "DU/2022/1375"⟩, ⟨271, "DU/2021/53"⟩, ⟨291, "DU/2022/988"⟩, ⟨292, "DU/2022/859"⟩, ⟨295, "DU/2021/1214"⟩, ⟨296, "DU/2020/358"⟩, ⟨297, "DU/2020/2050"⟩, ⟨302, "DU/2020/152"⟩, ⟨303, "DU/2021/575"⟩, ⟨304, "DU/2021/1904"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_2600

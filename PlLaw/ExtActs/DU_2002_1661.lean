import PlLaw.Ext

/-! DU/2002/1661: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_1661
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1966/151" => .obowiazujacy
  | "DU/1985/49" => .obowiazujacy
  | "DU/1993/211" => .obowiazujacy
  | "DU/1994/83" => .obowiazujacy
  | "DU/1995/243" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1997/940" => .obowiazujacy
  | "DU/1998/1016" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1250" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2001/508" => .obowiazujacy
  | "DU/2001/811" => .obowiazujacy
  | "DU/2002/1007" => .obowiazujacy
  | "DU/2002/1661" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2005/1485" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/504" => .obowiazujacy
  | "DU/2010/530" => .obowiazujacy
  | "DU/2010/857" => .obowiazujacy
  | "DU/2011/322" => .obowiazujacy
  | "DU/2012/769" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2015/238" => .obowiazujacy
  | "DU/2015/881" => .obowiazujacy
  | "DU/2019/1214" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/2065" => .obowiazujacy
  | "DU/2021/1177" => .obowiazujacy
  | "DU/2021/1745" => .uchylony
  | "DU/2022/1233" => .uchylony
  | "DU/2022/1488" => .obowiazujacy
  | "DU/2022/1816" => .obowiazujacy
  | "DU/2022/2378" => .obowiazujacy
  | "DU/2022/2509" => .uchylony
  | "DU/2022/546" => .obowiazujacy
  | "DU/2023/102" => .obowiazujacy
  | "DU/2023/1072" => .uchylony
  | "DU/2023/110" => .obowiazujacy
  | "DU/2023/1170" => .obowiazujacy
  | "DU/2023/1582" => .obowiazujacy
  | "DU/2023/1743" => .obowiazujacy
  | "DU/2023/1939" => .obowiazujacy
  | "DU/2023/2160" => .uchylony
  | "DU/2023/2505" => .uchylony
  | "DU/2023/616" => .obowiazujacy
  | "DU/2023/659" => .uchylony
  | "DU/2024/1221" => .obowiazujacy
  | "DU/2024/1222" => .obowiazujacy
  | "DU/2024/1254" => .obowiazujacy
  | "DU/2024/146" => .uchylony
  | "DU/2024/1478" => .uchylony
  | "DU/2024/1488" => .uchylony
  | "DU/2024/1530" => .uchylony
  | "DU/2024/1565" => .obowiazujacy
  | "DU/2024/1572" => .obowiazujacy
  | "DU/2024/1593" => .obowiazujacy
  | "DU/2024/1615" => .obowiazujacy
  | "DU/2024/1646" => .uchylony
  | "DU/2024/1685" => .obowiazujacy
  | "DU/2024/1717" => .obowiazujacy
  | "DU/2024/18" => .obowiazujacy
  | "DU/2024/266" => .uchylony
  | "DU/2024/416" => .obowiazujacy
  | "DU/2024/620" => .uchylony
  | "DU/2024/686" => .uchylony
  | "DU/2024/695" => .uchylony
  | "DU/2024/708" => .uchylony
  | "DU/2024/722" => .obowiazujacy
  | "DU/2024/834" => .obowiazujacy
  | "DU/2024/838" => .uchylony
  | "DU/2024/858" => .obowiazujacy
  | "DU/2024/859" => .obowiazujacy
  | "DU/2024/96" => .obowiazujacy
  | "DU/2024/984" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2024/1222"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2002/1661"⟩, ⟨1, "DU/2024/1222"⟩, ⟨30, "DU/2024/1572"⟩, ⟨30, "DU/2024/1717"⟩, ⟨30, "DU/2009/1240"⟩, ⟨30, "DU/2012/769"⟩, ⟨36, "DU/2012/769"⟩, ⟨41, "DU/1999/930"⟩, ⟨51, "DU/2024/1565"⟩, ⟨51, "DU/2015/1844"⟩, ⟨52, "DU/2015/238"⟩, ⟨53, "DU/2024/1685"⟩, ⟨53, "DU/1997/939"⟩, ⟨54, "DU/2023/1170"⟩, ⟨54, "DU/2001/508"⟩, ⟨55, "DU/2024/18"⟩, ⟨55, "DU/2024/96"⟩, ⟨55, "DU/2000/1037"⟩, ⟨56, "DU/2023/1582"⟩, ⟨56, "DU/2000/1250"⟩, ⟨57, "DU/2023/1743"⟩, ⟨57, "DU/2019/1214"⟩, ⟨59, "DU/2022/2378"⟩, ⟨59, "DU/2002/1007"⟩, ⟨62, "DU/2024/722"⟩, ⟨62, "DU/2005/1538"⟩, ⟨63, "DU/2023/110"⟩, ⟨63, "DU/1997/940"⟩, ⟨64, "DU/2005/1539"⟩, ⟨65, "DU/2022/1488"⟩, ⟨68, "DU/2024/858"⟩, ⟨68, "DU/2024/1222"⟩, ⟨68, "DU/2024/1593"⟩, ⟨68, "DU/2024/1615"⟩, ⟨68, "DU/2004/2135"⟩, ⟨69, "DU/2010/857"⟩, ⟨76, "DU/2022/1816"⟩, ⟨76, "DU/2011/322"⟩, ⟨78, "DU/2022/546"⟩, ⟨78, "DU/2001/811"⟩, ⟨79, "DU/2024/416"⟩, ⟨79, "DU/1985/49"⟩, ⟨80, "DU/2004/880"⟩, ⟨81, "DU/2020/2065"⟩, ⟨81, "DU/2015/881"⟩, ⟨82, "DU/2024/834"⟩, ⟨82, "DU/1995/243"⟩, ⟨85, "DU/2023/102"⟩, ⟨85, "DU/1998/1016"⟩, ⟨86, "DU/1993/211"⟩, ⟨87, "DU/2024/1222"⟩, ⟨87, "DU/2024/1254"⟩, ⟨87, "DU/1994/83"⟩, ⟨89, "DU/2023/1939"⟩, ⟨89, "DU/2005/1485"⟩, ⟨90, "DU/2001/1381"⟩, ⟨91, "DU/2023/616"⟩, ⟨91, "DU/2009/504"⟩, ⟨92, "DU/2024/1597"⟩, ⟨92, "DU/2010/530"⟩, ⟨93, "DU/2012/769"⟩, ⟨94, "DU/2024/834"⟩, ⟨94, "DU/2024/859"⟩, ⟨94, "DU/1997/348"⟩, ⟨95, "DU/1966/151"⟩, ⟨96, "DU/2021/1177"⟩, ⟨97, "DU/2024/1221"⟩, ⟨99, "DU/1999/930"⟩, ⟨100, "DU/1999/930"⟩, ⟨101, "DU/1999/930"⟩, ⟨102, "DU/1999/930"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/659"⟩, ⟨30, "DU/2024/1530"⟩, ⟨30, "DU/2021/1745"⟩, ⟨51, "DU/2024/838"⟩, ⟨52, "DU/2024/708"⟩, ⟨53, "DU/2024/1646"⟩, ⟨64, "DU/2024/620"⟩, ⟨65, "DU/2024/984"⟩, ⟨68, "DU/2024/146"⟩, ⟨69, "DU/2024/1488"⟩, ⟨80, "DU/2024/1478"⟩, ⟨82, "DU/2023/1072"⟩, ⟨86, "DU/2022/1233"⟩, ⟨87, "DU/2022/2509"⟩, ⟨90, "DU/2024/686"⟩, ⟨92, "DU/2023/2160"⟩, ⟨94, "DU/2024/266"⟩, ⟨95, "DU/2023/2505"⟩, ⟨96, "DU/2024/695"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_1661

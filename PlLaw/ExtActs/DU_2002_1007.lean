import PlLaw.Ext

/-! DU/2002/1007: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_1007
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1994/535" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1999/1063" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1545" => .obowiazujacy
  | "DU/2001/43" => .obowiazujacy
  | "DU/2002/1007" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/709" => .obowiazujacy
  | "DU/2007/674" => .obowiazujacy
  | "DU/2007/948" => .obowiazujacy
  | "DU/2010/523" => .obowiazujacy
  | "DU/2011/1367" => .obowiazujacy
  | "DU/2011/1368" => .obowiazujacy
  | "DU/2011/804" => .uchylony
  | "DU/2011/981" => .obowiazujacy
  | "DU/2014/295" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2016/2029" => .obowiazujacy
  | "DU/2016/542" => .obowiazujacy
  | "DU/2016/869" => .obowiazujacy
  | "DU/2017/142" => .obowiazujacy
  | "DU/2017/32" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/1802" => .obowiazujacy
  | "DU/2018/2110" => .uchylony
  | "DU/2018/2175" => .uchylony
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/649" => .obowiazujacy
  | "DU/2019/1214" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/955" => .uchylony
  | "DU/2020/204" => .uchylony
  | "DU/2020/685" => .uchylony
  | "DU/2021/1064" => .uchylony
  | "DU/2021/1540" => .uchylony
  | "DU/2021/162" => .uchylony
  | "DU/2021/1728" => .obowiazujacy
  | "DU/2021/1882" => .uchylony
  | "DU/2021/1995" => .uchylony
  | "DU/2021/2105" => .obowiazujacy
  | "DU/2021/2333" => .obowiazujacy
  | "DU/2021/255" => .obowiazujacy
  | "DU/2021/575" => .uchylony
  | "DU/2021/756" => .uchylony
  | "DU/2022/1061" => .uchylony
  | "DU/2022/1072" => .uchylony
  | "DU/2022/1097" => .uchylony
  | "DU/2022/1115" => .obowiazujacy
  | "DU/2022/1235" => .uchylony
  | "DU/2022/1261" => .obowiazujacy
  | "DU/2022/1488" => .obowiazujacy
  | "DU/2022/1504" => .obowiazujacy
  | "DU/2022/1513" => .uchylony
  | "DU/2022/1570" => .obowiazujacy
  | "DU/2022/1604" => .obowiazujacy
  | "DU/2022/1650" => .uchylony
  | "DU/2022/1700" => .obowiazujacy
  | "DU/2022/1715" => .obowiazujacy
  | "DU/2022/1725" => .obowiazujacy
  | "DU/2022/1846" => .obowiazujacy
  | "DU/2022/1854" => .uchylony
  | "DU/2022/1855" => .obowiazujacy
  | "DU/2022/1900" => .uchylony
  | "DU/2022/1969" => .uchylony
  | "DU/2022/2000" => .uchylony
  | "DU/2022/209" => .obowiazujacy
  | "DU/2022/24" => .obowiazujacy
  | "DU/2022/275" => .obowiazujacy
  | "DU/2022/470" => .uchylony
  | "DU/2022/502" => .uchylony
  | "DU/2022/515" => .uchylony
  | "DU/2022/557" => .uchylony
  | "DU/2022/574" => .uchylony
  | "DU/2022/655" => .obowiazujacy
  | "DU/2022/813" => .uchylony
  | "DU/2022/974" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2002/1007"⟩, ⟨1, "DU/2022/275"⟩, ⟨2, "DU/2022/655"⟩, ⟨4, "DU/2022/275"⟩, ⟨5, "DU/2022/655"⟩, ⟨22, "DU/2022/1695"⟩, ⟨22, "DU/2021/255"⟩, ⟨23, "DU/2018/1802"⟩, ⟨23, "DU/2014/295"⟩, ⟨27, "DU/2022/655"⟩, ⟨27, "DU/2022/974"⟩, ⟨27, "DU/2022/1725"⟩, ⟨28, "DU/1990/179"⟩, ⟨29, "DU/2022/1488"⟩, ⟨29, "DU/2002/676"⟩, ⟨30, "DU/2022/655"⟩, ⟨30, "DU/2006/709"⟩, ⟨31, "DU/2006/708"⟩, ⟨32, "DU/2021/1728"⟩, ⟨32, "DU/2021/2333"⟩, ⟨32, "DU/2022/655"⟩, ⟨32, "DU/2022/1115"⟩, ⟨32, "DU/2018/138"⟩, ⟨33, "DU/2022/1115"⟩, ⟨33, "DU/2022/1855"⟩, ⟨33, "DU/1990/462"⟩, ⟨34, "DU/2016/1947"⟩, ⟨35, "DU/2010/523"⟩, ⟨36, "DU/1991/400"⟩, ⟨37, "DU/2022/655"⟩, ⟨37, "DU/1999/1063"⟩, ⟨38, "DU/2017/32"⟩, ⟨40, "DU/2016/542"⟩, ⟨42, "DU/2016/542"⟩, ⟨43, "DU/2016/542"⟩, ⟨90, "DU/2018/1668"⟩, ⟨93, "DU/2007/948"⟩, ⟨102, "DU/2016/542"⟩, ⟨103, "DU/2018/649"⟩, ⟨111, "DU/2021/2105"⟩, ⟨111, "DU/2022/24"⟩, ⟨111, "DU/2022/974"⟩, ⟨111, "DU/2022/1570"⟩, ⟨111, "DU/2018/646"⟩, ⟨112, "DU/2018/649"⟩, ⟨115, "DU/2021/874"⟩, ⟨115, "DU/2021/1307"⟩, ⟨138, "DU/2022/209"⟩, ⟨138, "DU/2011/1367"⟩, ⟨165, "DU/2019/1214"⟩, ⟨167, "DU/2019/1214"⟩, ⟨168, "DU/2022/1261"⟩, ⟨168, "DU/2022/1504"⟩, ⟨168, "DU/2011/981"⟩, ⟨178, "DU/2019/1214"⟩, ⟨184, "DU/2011/981"⟩, ⟨206, "DU/2022/974"⟩, ⟨206, "DU/2022/1700"⟩, ⟨206, "DU/1994/535"⟩, ⟨273, "DU/1960/168"⟩, ⟨297, "DU/2019/1214"⟩, ⟨303, "DU/2011/981"⟩, ⟨308, "DU/2011/981"⟩, ⟨312, "DU/1994/535"⟩, ⟨334, "DU/2011/981"⟩, ⟨352, "DU/2022/1715"⟩, ⟨352, "DU/2022/1846"⟩, ⟨352, "DU/2007/674"⟩, ⟨352, "DU/2007/675"⟩, ⟨352, "DU/2009/1318"⟩, ⟨352, "DU/2011/805"⟩, ⟨352, "DU/2011/1073"⟩, ⟨352, "DU/2016/869"⟩, ⟨352, "DU/2016/2029"⟩, ⟨352, "DU/2017/142"⟩, ⟨352, "DU/2022/1604"⟩, ⟨352, "DU/2002/1112"⟩, ⟨352, "DU/2001/1545"⟩, ⟨352, "DU/2011/1368"⟩, ⟨352, "DU/2001/43"⟩, ⟨352, "DU/2011/1367"⟩, ⟨398, "DU/1960/168"⟩, ⟨423, "DU/2019/1214"⟩, ⟨559, "DU/2019/1214"⟩, ⟨560, "DU/2011/981"⟩, ⟨639, "DU/2016/542"⟩, ⟨720, "DU/2016/542"⟩, ⟨818, "DU/1997/926"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/204"⟩, ⟨22, "DU/2022/1513"⟩, ⟨28, "DU/2021/1882"⟩, ⟨29, "DU/2022/557"⟩, ⟨30, "DU/2022/502"⟩, ⟨31, "DU/2022/1900"⟩, ⟨32, "DU/2021/575"⟩, ⟨33, "DU/2022/1061"⟩, ⟨34, "DU/2022/813"⟩, ⟨35, "DU/2021/1064"⟩, ⟨36, "DU/2022/1969"⟩, ⟨37, "DU/2018/2110"⟩, ⟨38, "DU/2019/955"⟩, ⟨40, "DU/2022/1854"⟩, ⟨90, "DU/2022/574"⟩, ⟨103, "DU/2022/470"⟩, ⟨111, "DU/2021/162"⟩, ⟨138, "DU/2021/756"⟩, ⟨165, "DU/2022/1650"⟩, ⟨168, "DU/2022/1072"⟩, ⟨206, "DU/2020/685"⟩, ⟨273, "DU/2022/2000"⟩, ⟨352, "DU/2022/1235"⟩, ⟨352, "DU/2011/804"⟩, ⟨352, "DU/2018/2175"⟩, ⟨352, "DU/2022/515"⟩, ⟨352, "DU/2022/1097"⟩, ⟨352, "DU/2021/1995"⟩, ⟨818, "DU/2021/1540"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_1007

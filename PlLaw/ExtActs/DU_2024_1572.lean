import PlLaw.Ext

/-! DU/2024/1572: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2024_1572
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/19" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/31" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/493" => .obowiazujacy
  | "DU/1992/428" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/363" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/1998/872" => .obowiazujacy
  | "DU/1998/930" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2003/1966" => .uchylony
  | "DU/2004/1001" => .uchylony
  | "DU/2004/593" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2005/1399" => .obowiazujacy
  | "DU/2007/590" => .obowiazujacy
  | "DU/2008/1459" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/112" => .obowiazujacy
  | "DU/2011/1385" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/789" => .obowiazujacy
  | "DU/2011/814" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2016/1860" => .obowiazujacy
  | "DU/2017/2203" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2017/730" => .obowiazujacy
  | "DU/2018/2161" => .obowiazujacy
  | "DU/2018/2192" => .obowiazujacy
  | "DU/2019/1123" => .obowiazujacy
  | "DU/2022/583" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2023/1720" => .obowiazujacy
  | "DU/2023/2005" => .obowiazujacy
  | "DU/2024/1572" => .obowiazujacy
  | "DU/2024/1717" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1990/95"⟩, ⟨1, "DU/2024/1572"⟩, ⟨3, "DU/1991/31"⟩, ⟨4, "DU/1991/350"⟩, ⟨8, "DU/1992/86"⟩, ⟨12, "DU/1992/428"⟩, ⟨13, "DU/1998/872"⟩, ⟨14, "DU/2004/593"⟩, ⟨15, "DU/2024/1572"⟩, ⟨18, "DU/2024/1572"⟩, ⟨20, "DU/2005/1399"⟩, ⟨20, "DU/2024/1572"⟩, ⟨21, "DU/2007/590"⟩, ⟨21, "DU/2024/1572"⟩, ⟨22, "DU/2008/1459"⟩, ⟨22, "DU/2024/1572"⟩, ⟨23, "DU/2009/1240"⟩, ⟨27, "DU/2011/112"⟩, ⟨28, "DU/2011/814"⟩, ⟨31, "DU/2011/887"⟩, ⟨31, "DU/2024/1572"⟩, ⟨32, "DU/2011/789"⟩, ⟨32, "DU/2024/1572"⟩, ⟨33, "DU/2016/1860"⟩, ⟨33, "DU/2024/1572"⟩, ⟨34, "DU/2017/730"⟩, ⟨39, "DU/2017/2203"⟩, ⟨73, "DU/2018/2161"⟩, ⟨81, "DU/2018/2192"⟩, ⟨81, "DU/2024/1572"⟩, ⟨82, "DU/2022/583"⟩, ⟨83, "DU/2024/1572"⟩, ⟨98, "DU/2023/1720"⟩, ⟨98, "DU/2024/1572"⟩, ⟨99, "DU/2023/2005"⟩, ⟨103, "DU/2024/1717"⟩, ⟨103, "DU/2025/1659"⟩, ⟨103, "DU/2024/1572"⟩, ⟨110, "DU/1991/350"⟩, ⟨111, "DU/1991/350"⟩, ⟨112, "DU/1998/930"⟩, ⟨123, "DU/1992/86"⟩, ⟨156, "DU/2011/981"⟩, ⟨184, "DU/2011/981"⟩, ⟨241, "DU/1998/578"⟩, ⟨263, "DU/1995/702"⟩, ⟨315, "DU/1997/926"⟩, ⟨318, "DU/1997/926"⟩, ⟨371, "DU/2017/59"⟩, ⟨379, "DU/1982/19"⟩, ⟨383, "DU/2011/814"⟩, ⟨386, "DU/2017/2203"⟩, ⟨420, "DU/2009/1240"⟩, ⟨424, "DU/2009/1240"⟩, ⟨437, "DU/2004/880"⟩, ⟨438, "DU/2004/880"⟩, ⟨506, "DU/2017/2203"⟩, ⟨531, "DU/2002/1204"⟩, ⟨571, "DU/1994/363"⟩, ⟨580, "DU/2022/655"⟩, ⟨594, "DU/2022/655"⟩, ⟨627, "DU/2011/1385"⟩, ⟨628, "DU/2009/1240"⟩, ⟨764, "DU/2001/627"⟩, ⟨770, "DU/2015/478"⟩, ⟨772, "DU/1991/493"⟩, ⟨773, "DU/2011/654"⟩, ⟨799, "DU/2019/1123"⟩, ⟨851, "DU/2025/1659"⟩, ⟨852, "DU/2009/1240"⟩, ⟨853, "DU/2017/2203"⟩, ⟨854, "DU/2005/1399"⟩, ⟨855, "DU/2018/2161"⟩, ⟨856, "DU/1991/350"⟩, ⟨857, "DU/1992/86"⟩, ⟨858, "DU/1992/428"⟩, ⟨859, "DU/2024/1717"⟩, ⟨860, "DU/2017/730"⟩, ⟨861, "DU/2022/583"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1, "DU/2003/1966"⟩, ⟨2, "DU/2003/1966"⟩, ⟨15, "DU/2003/1966"⟩, ⟨16, "DU/2003/1966"⟩, ⟨17, "DU/2004/1001"⟩, ⟨18, "DU/2003/1966"⟩, ⟨19, "DU/2003/1966"⟩, ⟨20, "DU/2003/1966"⟩, ⟨21, "DU/2003/1966"⟩, ⟨22, "DU/2003/1966"⟩, ⟨31, "DU/2003/1966"⟩, ⟨33, "DU/2003/1966"⟩, ⟨43, "DU/2003/1966"⟩, ⟨44, "DU/2003/1966"⟩, ⟨46, "DU/2003/1966"⟩, ⟨81, "DU/2003/1966"⟩, ⟨83, "DU/2003/1966"⟩, ⟨845, "DU/2003/1966"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_1572

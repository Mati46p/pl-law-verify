import PlLaw.Ext

/-! DU/2001/636: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_636
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1993/247" => .uchylony
  | "DU/1993/248" => .uchylony
  | "DU/1997/272" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1998/202" => .uchylony
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/489" => .uchylony
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1800" => .obowiazujacy
  | "DU/2001/636" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/740" => .obowiazujacy
  | "DU/2016/542" => .obowiazujacy
  | "DU/2018/1480" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/1123" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/1442" => .uchylony
  | "DU/2020/344" => .uchylony
  | "DU/2020/900" => .uchylony
  | "DU/2021/1057" => .uchylony
  | "DU/2021/162" => .uchylony
  | "DU/2021/2068" => .uchylony
  | "DU/2021/2105" => .obowiazujacy
  | "DU/2021/2165" => .obowiazujacy
  | "DU/2021/717" => .uchylony
  | "DU/2021/802" => .obowiazujacy
  | "DU/2022/1079" => .obowiazujacy
  | "DU/2022/1117" => .obowiazujacy
  | "DU/2022/1137" => .obowiazujacy
  | "DU/2022/1301" => .obowiazujacy
  | "DU/2022/1488" => .obowiazujacy
  | "DU/2022/1510" => .uchylony
  | "DU/2022/1561" => .obowiazujacy
  | "DU/2022/1570" => .obowiazujacy
  | "DU/2022/1634" => .uchylony
  | "DU/2022/1692" => .obowiazujacy
  | "DU/2022/1700" => .obowiazujacy
  | "DU/2022/1725" => .obowiazujacy
  | "DU/2022/1747" => .obowiazujacy
  | "DU/2022/1768" => .obowiazujacy
  | "DU/2022/1846" => .obowiazujacy
  | "DU/2022/1854" => .uchylony
  | "DU/2022/209" => .obowiazujacy
  | "DU/2022/24" => .obowiazujacy
  | "DU/2022/574" => .uchylony
  | "DU/2022/931" => .uchylony
  | "DU/2022/974" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2022/1117"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2001/636"⟩, ⟨1, "DU/2022/1117"⟩, ⟨256, "DU/2022/1700"⟩, ⟨256, "DU/1974/141"⟩, ⟨296, "DU/1964/93"⟩, ⟨312, "DU/2022/1692"⟩, ⟨312, "DU/2022/1725"⟩, ⟨312, "DU/2022/1747"⟩, ⟨312, "DU/2022/1768"⟩, ⟨312, "DU/2009/1240"⟩, ⟨326, "DU/2018/1668"⟩, ⟨347, "DU/2016/542"⟩, ⟨354, "DU/2022/1079"⟩, ⟨354, "DU/2022/1846"⟩, ⟨354, "DU/2006/1658"⟩, ⟨396, "DU/2022/974"⟩, ⟨396, "DU/2009/740"⟩, ⟨399, "DU/2016/542"⟩, ⟨405, "DU/2009/740"⟩, ⟨433, "DU/2009/740"⟩, ⟨434, "DU/2009/740"⟩, ⟨439, "DU/2009/740"⟩, ⟨441, "DU/2009/740"⟩, ⟨456, "DU/2009/740"⟩, ⟨515, "DU/2021/2105"⟩, ⟨515, "DU/2022/24"⟩, ⟨515, "DU/2022/974"⟩, ⟨515, "DU/2022/1570"⟩, ⟨515, "DU/2018/646"⟩, ⟨520, "DU/2022/209"⟩, ⟨520, "DU/2018/1480"⟩, ⟨533, "DU/2022/974"⟩, ⟨533, "DU/2022/1137"⟩, ⟨533, "DU/2022/1301"⟩, ⟨533, "DU/2022/1488"⟩, ⟨533, "DU/2022/1561"⟩, ⟨533, "DU/2004/535"⟩, ⟨535, "DU/2004/535"⟩, ⟨570, "DU/2021/802"⟩, ⟨570, "DU/2021/2165"⟩, ⟨570, "DU/2022/640"⟩, ⟨570, "DU/2022/1561"⟩, ⟨570, "DU/2019/1123"⟩, ⟨576, "DU/2002/1204"⟩, ⟨586, "DU/2000/1268"⟩, ⟨586, "DU/2001/1800"⟩, ⟨587, "DU/1997/272"⟩, ⟨587, "DU/1997/770"⟩, ⟨587, "DU/2000/1268"⟩, ⟨587, "DU/2001/1800"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/2068"⟩, ⟨256, "DU/2022/1510"⟩, ⟨312, "DU/2022/1634"⟩, ⟨326, "DU/2022/574"⟩, ⟨347, "DU/2022/1854"⟩, ⟨354, "DU/2021/1057"⟩, ⟨396, "DU/2020/1442"⟩, ⟨515, "DU/2021/162"⟩, ⟨520, "DU/2020/900"⟩, ⟨533, "DU/2022/931"⟩, ⟨570, "DU/2021/717"⟩, ⟨576, "DU/2020/344"⟩, ⟨586, "DU/1993/247"⟩, ⟨586, "DU/1998/202"⟩, ⟨587, "DU/1993/248"⟩, ⟨587, "DU/2000/489"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_636

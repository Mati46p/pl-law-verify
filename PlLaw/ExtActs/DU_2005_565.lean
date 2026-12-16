import PlLaw.Ext

/-! DU/2005/565: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_565
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/938" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2002/1385" => .uchylony
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/1131" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2011/1092" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2013/1036" => .obowiazujacy
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2017/2217" => .obowiazujacy
  | "DU/2018/1560" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2021/1641" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2023/1703" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | "DU/2025/1158" => .obowiazujacy
  | "DU/2026/160" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨24, "DU/2009/1240"⟩, ⟨37, "DU/2024/1221"⟩, ⟨38, "DU/2002/676"⟩, ⟨43, "DU/2024/1221"⟩, ⟨44, "DU/2002/1204"⟩, ⟨67, "DU/2021/1641"⟩, ⟨78, "DU/2010/1131"⟩, ⟨79, "DU/2023/1234"⟩, ⟨99, "DU/2021/1641"⟩, ⟨101, "DU/2009/1240"⟩, ⟨102, "DU/2006/1658"⟩, ⟨103, "DU/2009/1240"⟩, ⟨106, "DU/2010/1228"⟩, ⟨107, "DU/2023/1703"⟩, ⟨119, "DU/2009/1240"⟩, ⟨120, "DU/1997/602"⟩, ⟨270, "DU/2002/676"⟩, ⟨270, "DU/2009/1240"⟩, ⟨289, "DU/2010/1427"⟩, ⟨291, "DU/2010/1427"⟩, ⟨297, "DU/2021/1641"⟩, ⟨345, "DU/2006/1658"⟩, ⟨364, "DU/2018/1668"⟩, ⟨379, "DU/2002/1679"⟩, ⟨380, "DU/1974/141"⟩, ⟨411, "DU/2018/1560"⟩, ⟨417, "DU/2020/2320"⟩, ⟨418, "DU/2021/1641"⟩, ⟨513, "DU/1983/173"⟩, ⟨515, "DU/1960/168"⟩, ⟨520, "DU/2006/1658"⟩, ⟨534, "DU/2016/1579"⟩, ⟨537, "DU/2016/1579"⟩, ⟨598, "DU/2024/1221"⟩, ⟨626, "DU/2017/2217"⟩, ⟨632, "DU/1997/939"⟩, ⟨633, "DU/2012/1529"⟩, ⟨634, "DU/1997/939"⟩, ⟨635, "DU/2012/855"⟩, ⟨637, "DU/2012/1529"⟩, ⟨647, "DU/2010/1131"⟩, ⟨840, "DU/2011/1092"⟩, ⟨865, "DU/1997/939"⟩, ⟨866, "DU/1997/938"⟩, ⟨874, "DU/2020/2320"⟩, ⟨878, "DU/2026/160"⟩, ⟨879, "DU/2025/1158"⟩, ⟨916, "DU/2025/1158"⟩, ⟨920, "DU/2013/1036"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨867, "DU/2002/1385"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_565

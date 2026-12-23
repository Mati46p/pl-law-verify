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
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2017/2217" => .obowiazujacy
  | "DU/2018/1560" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2021/1641" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2023/1703" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨23, "DU/2009/1240"⟩, ⟨36, "DU/2024/1221"⟩, ⟨37, "DU/2002/676"⟩, ⟨42, "DU/2024/1221"⟩, ⟨43, "DU/2002/1204"⟩, ⟨66, "DU/2021/1641"⟩, ⟨77, "DU/2010/1131"⟩, ⟨78, "DU/2023/1234"⟩, ⟨98, "DU/2021/1641"⟩, ⟨100, "DU/2009/1240"⟩, ⟨101, "DU/2006/1658"⟩, ⟨102, "DU/2009/1240"⟩, ⟨105, "DU/2010/1228"⟩, ⟨106, "DU/2023/1703"⟩, ⟨118, "DU/2009/1240"⟩, ⟨119, "DU/1997/602"⟩, ⟨210, "DU/2002/676"⟩, ⟨210, "DU/2009/1240"⟩, ⟨222, "DU/2010/1427"⟩, ⟨224, "DU/2010/1427"⟩, ⟨231, "DU/2021/1641"⟩, ⟨279, "DU/2006/1658"⟩, ⟨298, "DU/2018/1668"⟩, ⟨313, "DU/2002/1679"⟩, ⟨314, "DU/1974/141"⟩, ⟨343, "DU/2018/1560"⟩, ⟨349, "DU/2020/2320"⟩, ⟨350, "DU/2021/1641"⟩, ⟨434, "DU/1983/173"⟩, ⟨436, "DU/1960/168"⟩, ⟨441, "DU/2006/1658"⟩, ⟨454, "DU/2016/1579"⟩, ⟨457, "DU/2016/1579"⟩, ⟨516, "DU/2024/1221"⟩, ⟨544, "DU/2017/2217"⟩, ⟨550, "DU/1997/939"⟩, ⟨551, "DU/2012/1529"⟩, ⟨552, "DU/1997/939"⟩, ⟨553, "DU/2012/855"⟩, ⟨555, "DU/2012/1529"⟩, ⟨565, "DU/2010/1131"⟩, ⟨753, "DU/2011/1092"⟩, ⟨803, "DU/1997/939"⟩, ⟨804, "DU/1997/938"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨805, "DU/2002/1385"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_565

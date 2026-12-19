import PlLaw.Ext

/-! DU/2023/1429: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1429
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/36" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/1252" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2007/1378" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2011/235" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2014/1863" => .obowiazujacy
  | "DU/2014/567" => .obowiazujacy
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2016/177" => .obowiazujacy
  | "DU/2016/195" => .obowiazujacy
  | "DU/2018/2192" => .obowiazujacy
  | "DU/2019/1622" => .obowiazujacy
  | "DU/2019/1696" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2019/303" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2021/2490" => .obowiazujacy
  | "DU/2022/1" => .obowiazujacy
  | "DU/2022/1692" => .obowiazujacy
  | "DU/2022/1812" => .obowiazujacy
  | "DU/2022/1967" => .obowiazujacy
  | "DU/2022/2127" => .obowiazujacy
  | "DU/2023/1429" => .obowiazujacy
  | "DU/2023/2760" => .obowiazujacy
  | "DU/2023/852" => .obowiazujacy
  | "DU/2025/619" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1966/151"⟩, ⟨2, "DU/2023/1429"⟩, ⟨3, "DU/1991/24"⟩, ⟨14, "DU/1991/350"⟩, ⟨14, "DU/2023/1429"⟩, ⟨15, "DU/1994/36"⟩, ⟨15, "DU/1998/887"⟩, ⟨16, "DU/1994/214"⟩, ⟨17, "DU/1997/776"⟩, ⟨22, "DU/2010/1427"⟩, ⟨22, "DU/2019/1696"⟩, ⟨45, "DU/2023/1429"⟩, ⟨57, "DU/1998/887"⟩, ⟨72, "DU/1998/1118"⟩, ⟨72, "DU/2023/1429"⟩, ⟨73, "DU/2001/1070"⟩, ⟨73, "DU/1994/214"⟩, ⟨74, "DU/2003/2255"⟩, ⟨105, "DU/2004/1252"⟩, ⟨108, "DU/2004/2135"⟩, ⟨117, "DU/2007/1378"⟩, ⟨120, "DU/2009/1240"⟩, ⟨121, "DU/2011/235"⟩, ⟨136, "DU/2011/887"⟩, ⟨137, "DU/2014/567"⟩, ⟨138, "DU/2014/1863"⟩, ⟨141, "DU/2016/177"⟩, ⟨142, "DU/2018/2192"⟩, ⟨146, "DU/2019/1622"⟩, ⟨146, "DU/1998/1118"⟩, ⟨146, "DU/1997/348"⟩, ⟨146, "DU/2022/1"⟩, ⟨146, "DU/2021/2490"⟩, ⟨146, "DU/2022/1692"⟩, ⟨146, "DU/2022/1967"⟩, ⟨146, "DU/2022/2127"⟩, ⟨146, "DU/2023/1429"⟩, ⟨147, "DU/2020/374"⟩, ⟨150, "DU/2022/1812"⟩, ⟨151, "DU/2023/852"⟩, ⟨155, "DU/2023/2760"⟩, ⟨157, "DU/2025/619"⟩, ⟨157, "DU/2023/1429"⟩, ⟨165, "DU/2013/1650"⟩, ⟨168, "DU/2013/1650"⟩, ⟨169, "DU/2013/1650"⟩, ⟨172, "DU/2013/1650"⟩, ⟨174, "DU/2013/1650"⟩, ⟨180, "DU/1997/776"⟩, ⟨183, "DU/1997/776"⟩, ⟨184, "DU/1997/776"⟩, ⟨185, "DU/1997/776"⟩, ⟨186, "DU/1997/776"⟩, ⟨187, "DU/1997/776"⟩, ⟨188, "DU/1997/776"⟩, ⟨197, "DU/1998/887"⟩, ⟨197, "DU/2004/2135"⟩, ⟨208, "DU/2011/1175"⟩, ⟨211, "DU/2013/1650"⟩, ⟨227, "DU/2016/1579"⟩, ⟨246, "DU/2016/195"⟩, ⟨250, "DU/2010/1427"⟩, ⟨266, "DU/2016/195"⟩, ⟨273, "DU/1997/776"⟩, ⟨291, "DU/2011/1175"⟩, ⟨315, "DU/1966/151"⟩, ⟨317, "DU/1998/887"⟩, ⟨320, "DU/1960/168"⟩, ⟨321, "DU/1960/168"⟩, ⟨324, "DU/1964/296"⟩, ⟨324, "DU/1998/887"⟩, ⟨340, "DU/2019/2019"⟩, ⟨341, "DU/2019/2019"⟩, ⟨376, "DU/2019/303"⟩, ⟨441, "DU/2025/619"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨97, "DU/2004/1001"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1429

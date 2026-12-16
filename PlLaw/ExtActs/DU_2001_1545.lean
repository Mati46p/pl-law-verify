import PlLaw.Ext

/-! DU/2001/1545: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_1545
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1976/184" => .uchylony
  | "DU/1980/48" => .obowiazujacy
  | "DU/1983/247" => .obowiazujacy
  | "DU/1985/26" => .obowiazujacy
  | "DU/1986/175" => .obowiazujacy
  | "DU/1986/79" => .uchylony
  | "DU/1987/108" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1994/479" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1526" => .uchylony
  | "DU/2001/1529" => .uchylony
  | "DU/2001/1545" => .obowiazujacy
  | "DU/2007/1170" => .obowiazujacy
  | "DU/2009/392" => .obowiazujacy
  | "DU/2011/1368" => .obowiazujacy
  | "DU/2012/1068" => .obowiazujacy
  | "DU/2012/146" => .obowiazujacy
  | "DU/2018/1137" => .obowiazujacy
  | "DU/2018/2175" => .uchylony
  | "DU/2018/649" => .obowiazujacy
  | "DU/2019/1374" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/1500" => .uchylony
  | "DU/2021/1041" => .uchylony
  | "DU/2022/1604" => .obowiazujacy
  | "DU/2022/2185" => .obowiazujacy
  | "DU/2022/2642" => .obowiazujacy
  | "DU/2022/2687" => .obowiazujacy
  | "DU/2022/470" => .uchylony
  | "DU/2022/515" => .uchylony
  | "DU/2023/261" => .obowiazujacy
  | "DU/2023/960" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2001/1545"⟩, ⟨1, "DU/2022/2642"⟩, ⟨2, "DU/2023/261"⟩, ⟨4, "DU/2022/2642"⟩, ⟨5, "DU/2023/261"⟩, ⟨18, "DU/2022/1604"⟩, ⟨18, "DU/2022/2185"⟩, ⟨18, "DU/2022/2687"⟩, ⟨18, "DU/2023/261"⟩, ⟨18, "DU/2011/1368"⟩, ⟨48, "DU/2022/2642"⟩, ⟨48, "DU/2023/261"⟩, ⟨48, "DU/2018/1137"⟩, ⟨88, "DU/2018/1137"⟩, ⟨121, "DU/2022/2642"⟩, ⟨121, "DU/2007/1170"⟩, ⟨176, "DU/2018/1137"⟩, ⟨177, "DU/2007/1170"⟩, ⟨187, "DU/1983/247"⟩, ⟨268, "DU/2019/1374"⟩, ⟨268, "DU/2012/1068"⟩, ⟨322, "DU/2018/649"⟩, ⟨390, "DU/1986/175"⟩, ⟨390, "DU/2012/146"⟩, ⟨396, "DU/1964/296"⟩, ⟨686, "DU/1980/48"⟩, ⟨686, "DU/1985/26"⟩, ⟨737, "DU/1987/108"⟩, ⟨737, "DU/1994/479"⟩, ⟨1101, "DU/1991/131"⟩, ⟨1106, "DU/2009/392"⟩, ⟨1139, "DU/1964/296"⟩, ⟨1316, "DU/1964/296"⟩, ⟨1342, "DU/1964/296"⟩, ⟨1350, "DU/1964/296"⟩, ⟨1366, "DU/1964/296"⟩, ⟨1378, "DU/1964/296"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2018/2175"⟩, ⟨18, "DU/2022/515"⟩, ⟨48, "DU/2020/1500"⟩, ⟨121, "DU/2021/1041"⟩, ⟨322, "DU/2022/470"⟩, ⟨1065, "DU/1976/184"⟩, ⟨1065, "DU/2001/1526"⟩, ⟨1092, "DU/1986/79"⟩, ⟨1092, "DU/2001/1529"⟩, ⟨1101, "DU/2023/960"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_1545

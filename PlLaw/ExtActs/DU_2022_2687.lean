import PlLaw.Ext

/-! DU/2022/2687: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_2687
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1982/210" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2006/1200" => .obowiazujacy
  | "DU/2007/331" => .obowiazujacy
  | "DU/2007/905" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2008/1459" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2018/2538" => .obowiazujacy
  | "DU/2018/317" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/1818" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2021/234" => .obowiazujacy
  | "DU/2022/1692" => .obowiazujacy
  | "DU/2022/202" => .obowiazujacy
  | "DU/2022/2243" => .obowiazujacy
  | "DU/2022/2687" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2023/1785" => .obowiazujacy
  | "DU/2024/1635" => .obowiazujacy
  | "DU/2024/834" => .obowiazujacy
  | "DU/2024/859" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨6, "DU/2011/981"⟩, ⟨8, "DU/2000/1099"⟩, ⟨8, "DU/1997/348"⟩, ⟨13, "DU/2018/2538"⟩, ⟨16, "DU/2004/535"⟩, ⟨18, "DU/2007/331"⟩, ⟨37, "DU/2018/646"⟩, ⟨39, "DU/1982/210"⟩, ⟨52, "DU/2018/646"⟩, ⟨55, "DU/1982/210"⟩, ⟨56, "DU/2004/1291"⟩, ⟨60, "DU/2018/646"⟩, ⟨64, "DU/2007/905"⟩, ⟨73, "DU/1998/887"⟩, ⟨73, "DU/2018/646"⟩, ⟨75, "DU/1960/168"⟩, ⟨76, "DU/1964/296"⟩, ⟨76, "DU/1998/887"⟩, ⟨115, "DU/1997/553"⟩, ⟨115, "DU/2022/2687"⟩, ⟨144, "DU/1960/168"⟩, ⟨149, "DU/2020/568"⟩, ⟨150, "DU/1992/86"⟩, ⟨154, "DU/2007/905"⟩, ⟨181, "DU/2009/11"⟩, ⟨182, "DU/2003/535"⟩, ⟨192, "DU/1964/93"⟩, ⟨208, "DU/2008/1459"⟩, ⟨209, "DU/2003/2255"⟩, ⟨215, "DU/2002/1204"⟩, ⟨219, "DU/2008/1459"⟩, ⟨220, "DU/2001/627"⟩, ⟨222, "DU/2008/1459"⟩, ⟨227, "DU/2023/1234"⟩, ⟨228, "DU/2023/1234"⟩, ⟨233, "DU/2003/2255"⟩, ⟨234, "DU/2019/1818"⟩, ⟨235, "DU/1960/168"⟩, ⟨253, "DU/2000/1099"⟩, ⟨256, "DU/2022/202"⟩, ⟨258, "DU/2023/1785"⟩, ⟨263, "DU/1991/350"⟩, ⟨273, "DU/1997/553"⟩, ⟨317, "DU/1960/168"⟩, ⟨319, "DU/1964/296"⟩, ⟨320, "DU/2018/646"⟩, ⟨324, "DU/2000/1099"⟩, ⟨328, "DU/1991/350"⟩, ⟨337, "DU/2024/859"⟩, ⟨357, "DU/2021/234"⟩, ⟨358, "DU/2021/234"⟩, ⟨407, "DU/2020/568"⟩, ⟨452, "DU/2009/1240"⟩, ⟨454, "DU/2022/1692"⟩, ⟨458, "DU/2024/859"⟩, ⟨463, "DU/2024/1635"⟩, ⟨481, "DU/2024/834"⟩, ⟨507, "DU/1997/348"⟩, ⟨509, "DU/1994/414"⟩, ⟨510, "DU/2006/1200"⟩, ⟨511, "DU/2015/478"⟩, ⟨512, "DU/2008/1227"⟩, ⟨513, "DU/2021/234"⟩, ⟨514, "DU/2022/2243"⟩, ⟨516, "DU/2011/981"⟩, ⟨517, "DU/2018/317"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_2687

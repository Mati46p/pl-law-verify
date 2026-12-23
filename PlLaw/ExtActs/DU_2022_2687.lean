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
  | "DU/2007/331" => .obowiazujacy
  | "DU/2007/905" => .obowiazujacy
  | "DU/2008/1459" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2018/2538" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/1818" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2021/234" => .obowiazujacy
  | "DU/2022/1692" => .obowiazujacy
  | "DU/2022/202" => .obowiazujacy
  | "DU/2022/2687" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2023/1785" => .obowiazujacy
  | "DU/2024/859" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨7, "DU/2011/981"⟩, ⟨9, "DU/2000/1099"⟩, ⟨9, "DU/1997/348"⟩, ⟨14, "DU/2018/2538"⟩, ⟨17, "DU/2004/535"⟩, ⟨19, "DU/2007/331"⟩, ⟨42, "DU/2018/646"⟩, ⟨44, "DU/1982/210"⟩, ⟨56, "DU/2018/646"⟩, ⟨61, "DU/1982/210"⟩, ⟨63, "DU/2004/1291"⟩, ⟨64, "DU/2004/1291"⟩, ⟨68, "DU/2018/646"⟩, ⟨72, "DU/2007/905"⟩, ⟨80, "DU/1998/887"⟩, ⟨80, "DU/2018/646"⟩, ⟨82, "DU/1960/168"⟩, ⟨83, "DU/1964/296"⟩, ⟨83, "DU/1998/887"⟩, ⟨129, "DU/1997/553"⟩, ⟨129, "DU/2022/2687"⟩, ⟨169, "DU/1960/168"⟩, ⟨174, "DU/2020/568"⟩, ⟨181, "DU/1992/86"⟩, ⟨186, "DU/2007/905"⟩, ⟨221, "DU/2009/11"⟩, ⟨222, "DU/2003/535"⟩, ⟨232, "DU/1964/93"⟩, ⟨250, "DU/2008/1459"⟩, ⟨251, "DU/2003/2255"⟩, ⟨256, "DU/2002/1204"⟩, ⟨261, "DU/2008/1459"⟩, ⟨262, "DU/2001/627"⟩, ⟨264, "DU/2008/1459"⟩, ⟨268, "DU/2023/1234"⟩, ⟨269, "DU/2023/1234"⟩, ⟨274, "DU/2003/2255"⟩, ⟨275, "DU/2019/1818"⟩, ⟨276, "DU/1960/168"⟩, ⟨305, "DU/2000/1099"⟩, ⟨308, "DU/2022/202"⟩, ⟨310, "DU/2023/1785"⟩, ⟨315, "DU/1991/350"⟩, ⟨326, "DU/1997/553"⟩, ⟨369, "DU/1960/168"⟩, ⟨371, "DU/1964/296"⟩, ⟨372, "DU/2018/646"⟩, ⟨375, "DU/2000/1099"⟩, ⟨379, "DU/1991/350"⟩, ⟨423, "DU/2024/859"⟩, ⟨424, "DU/2024/859"⟩, ⟨449, "DU/2021/234"⟩, ⟨450, "DU/2021/234"⟩, ⟨503, "DU/2020/568"⟩, ⟨551, "DU/2009/1240"⟩, ⟨553, "DU/2022/1692"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_2687

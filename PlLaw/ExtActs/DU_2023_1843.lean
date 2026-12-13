import PlLaw.Ext

/-! DU/2023/1843: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1843
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/59" => .obowiazujacy
  | "DU/1983/207" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2003/1153" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2004/1205" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2015/1348" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2015/978" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2017/2486" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | "DU/2019/207" => .uchylony
  | "DU/2020/1359" => .uchylony
  | "DU/2021/1177" => .obowiazujacy
  | "DU/2021/1598" => .obowiazujacy
  | "DU/2022/1520" => .uchylony
  | "DU/2022/1792" => .uchylony
  | "DU/2022/2140" => .obowiazujacy
  | "DU/2022/2253" => .uchylony
  | "DU/2022/2309" => .uchylony
  | "DU/2022/2324" => .uchylony
  | "DU/2022/2587" => .uchylony
  | "DU/2022/2647" => .uchylony
  | "DU/2022/872" => .obowiazujacy
  | "DU/2023/1015" => .uchylony
  | "DU/2023/1111" => .uchylony
  | "DU/2023/1114" => .obowiazujacy
  | "DU/2023/1124" => .uchylony
  | "DU/2023/1278" => .uchylony
  | "DU/2023/1285" => .obowiazujacy
  | "DU/2023/1394" => .obowiazujacy
  | "DU/2023/1407" => .obowiazujacy
  | "DU/2023/1606" => .obowiazujacy
  | "DU/2023/1615" => .obowiazujacy
  | "DU/2023/1688" => .obowiazujacy
  | "DU/2023/1705" => .obowiazujacy
  | "DU/2023/1723" => .obowiazujacy
  | "DU/2023/1774" => .uchylony
  | "DU/2023/1784" => .obowiazujacy
  | "DU/2023/1809" => .uchylony
  | "DU/2023/614" => .obowiazujacy
  | "DU/2023/646" => .uchylony
  | "DU/2023/656" => .uchylony
  | "DU/2023/681" => .uchylony
  | "DU/2023/753" => .uchylony
  | "DU/2023/825" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨7, "DU/2004/1205"⟩, ⟨14, "DU/2023/825"⟩, ⟨14, "DU/2023/1723"⟩, ⟨14, "DU/2003/535"⟩, ⟨14, "DU/2015/978"⟩, ⟨26, "DU/2023/614"⟩, ⟨26, "DU/2023/825"⟩, ⟨26, "DU/2023/1723"⟩, ⟨26, "DU/2015/1844"⟩, ⟨40, "DU/2023/825"⟩, ⟨40, "DU/2023/1723"⟩, ⟨40, "DU/2004/1546"⟩, ⟨41, "DU/2004/1546"⟩, ⟨42, "DU/2004/1546"⟩, ⟨48, "DU/2023/825"⟩, ⟨48, "DU/2023/1723"⟩, ⟨48, "DU/2005/1538"⟩, ⟨49, "DU/2005/1538"⟩, ⟨56, "DU/1997/939"⟩, ⟨91, "DU/2004/1546"⟩, ⟨121, "DU/2004/1205"⟩, ⟨145, "DU/2003/535"⟩, ⟨151, "DU/2004/1205"⟩, ⟨152, "DU/2023/825"⟩, ⟨152, "DU/2023/1705"⟩, ⟨152, "DU/2023/1784"⟩, ⟨152, "DU/2016/996"⟩, ⟨153, "DU/2016/996"⟩, ⟨195, "DU/2023/1723"⟩, ⟨195, "DU/2017/2486"⟩, ⟨196, "DU/2005/1538"⟩, ⟨208, "DU/2022/2140"⟩, ⟨208, "DU/2023/1606"⟩, ⟨208, "DU/2023/1615"⟩, ⟨208, "DU/1964/59"⟩, ⟨209, "DU/1983/207"⟩, ⟨210, "DU/1991/350"⟩, ⟨222, "DU/1992/86"⟩, ⟨227, "DU/1997/939"⟩, ⟨228, "DU/2023/825"⟩, ⟨228, "DU/2023/1723"⟩, ⟨228, "DU/2003/535"⟩, ⟨231, "DU/2003/1153"⟩, ⟨232, "DU/2004/1205"⟩, ⟨239, "DU/2023/825"⟩, ⟨239, "DU/2023/1705"⟩, ⟨239, "DU/2023/1723"⟩, ⟨239, "DU/2006/1119"⟩, ⟨243, "DU/2023/1394"⟩, ⟨243, "DU/2023/1407"⟩, ⟨243, "DU/2023/1723"⟩, ⟨243, "DU/2012/855"⟩, ⟨265, "DU/2023/1723"⟩, ⟨265, "DU/2015/1348"⟩, ⟨270, "DU/2023/614"⟩, ⟨270, "DU/2023/825"⟩, ⟨270, "DU/2023/1723"⟩, ⟨270, "DU/2015/1844"⟩, ⟨279, "DU/2023/825"⟩, ⟨279, "DU/2023/1705"⟩, ⟨279, "DU/2023/1784"⟩, ⟨279, "DU/2016/996"⟩, ⟨287, "DU/2023/1723"⟩, ⟨287, "DU/2017/1089"⟩, ⟨288, "DU/2023/1285"⟩, ⟨288, "DU/2023/1723"⟩, ⟨288, "DU/2018/723"⟩, ⟨289, "DU/2021/1177"⟩, ⟨289, "DU/2023/1114"⟩, ⟨289, "DU/2023/1688"⟩, ⟨324, "DU/2021/1598"⟩, ⟨325, "DU/2022/872"⟩, ⟨326, "DU/2023/825"⟩, ⟨326, "DU/2023/1723"⟩, ⟨329, "DU/2023/1723"⟩, ⟨329, "DU/2017/2486"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨7, "DU/2022/1792"⟩, ⟨14, "DU/2022/1520"⟩, ⟨14, "DU/2022/2309"⟩, ⟨26, "DU/2023/656"⟩, ⟨40, "DU/2023/681"⟩, ⟨48, "DU/2023/646"⟩, ⟨56, "DU/2022/2324"⟩, ⟨152, "DU/2022/2253"⟩, ⟨195, "DU/2023/1111"⟩, ⟨208, "DU/2020/1359"⟩, ⟨209, "DU/2023/1774"⟩, ⟨210, "DU/2022/2647"⟩, ⟨222, "DU/2022/2587"⟩, ⟨227, "DU/2022/2324"⟩, ⟨228, "DU/2022/1520"⟩, ⟨231, "DU/2019/207"⟩, ⟨232, "DU/2022/1792"⟩, ⟨239, "DU/2023/753"⟩, ⟨243, "DU/2023/1278"⟩, ⟨265, "DU/2023/1809"⟩, ⟨270, "DU/2023/656"⟩, ⟨279, "DU/2022/2253"⟩, ⟨287, "DU/2023/1015"⟩, ⟨288, "DU/2023/1124"⟩, ⟨329, "DU/2023/1111"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1843

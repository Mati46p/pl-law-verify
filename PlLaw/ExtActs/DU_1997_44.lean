import PlLaw.Ext

/-! DU/1997/44: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_44
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1993/211" => .obowiazujacy
  | "DU/1994/388" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/43" => .obowiazujacy
  | "DU/1997/44" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2009/100" => .obowiazujacy
  | "DU/2010/404" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2015/1569" => .obowiazujacy
  | "DU/2015/222" => .obowiazujacy
  | "DU/2016/1920" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/1924" => .obowiazujacy
  | "DU/2020/2173" => .uchylony
  | "DU/2021/1048" => .uchylony
  | "DU/2021/1990" => .uchylony
  | "DU/2021/234" => .obowiazujacy
  | "DU/2021/679" => .obowiazujacy
  | "DU/2022/1050" => .uchylony
  | "DU/2022/1233" => .uchylony
  | "DU/2022/1360" => .uchylony
  | "DU/2022/1385" => .uchylony
  | "DU/2022/1467" => .uchylony
  | "DU/2022/1488" => .obowiazujacy
  | "DU/2022/1520" => .uchylony
  | "DU/2022/1624" => .uchylony
  | "DU/2022/1635" => .uchylony
  | "DU/2022/1694" => .uchylony
  | "DU/2022/1846" => .obowiazujacy
  | "DU/2022/1933" => .obowiazujacy
  | "DU/2022/2185" => .obowiazujacy
  | "DU/2022/2280" => .obowiazujacy
  | "DU/2022/2337" => .obowiazujacy
  | "DU/2022/2339" => .obowiazujacy
  | "DU/2022/2436" => .obowiazujacy
  | "DU/2022/2687" => .obowiazujacy
  | "DU/2022/896" => .uchylony
  | "DU/2023/1113" => .obowiazujacy
  | "DU/2023/1259" => .uchylony
  | "DU/2023/1273" => .obowiazujacy
  | "DU/2023/1285" => .obowiazujacy
  | "DU/2023/140" => .uchylony
  | "DU/2023/203" => .obowiazujacy
  | "DU/2023/261" => .obowiazujacy
  | "DU/2023/30" => .uchylony
  | "DU/2023/326" => .obowiazujacy
  | "DU/2023/343" => .uchylony
  | "DU/2023/344" => .uchylony
  | "DU/2023/475" => .uchylony
  | "DU/2023/553" => .obowiazujacy
  | "DU/2023/646" => .uchylony
  | "DU/2023/682" => .uchylony
  | "DU/2023/739" => .obowiazujacy
  | "DU/2023/775" => .uchylony
  | "DU/2023/803" => .obowiazujacy
  | "DU/2023/825" => .obowiazujacy
  | "DU/2023/960" => .uchylony
  | "DU/2023/967" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2023/261"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/1997/44"⟩, ⟨1, "DU/2023/261"⟩, ⟨10, "DU/2023/1273"⟩, ⟨10, "DU/2015/222"⟩, ⟨26, "DU/1991/131"⟩, ⟨33, "DU/2015/222"⟩, ⟨55, "DU/2022/1846"⟩, ⟨55, "DU/2022/2185"⟩, ⟨55, "DU/2023/803"⟩, ⟨55, "DU/1989/163"⟩, ⟨57, "DU/2023/203"⟩, ⟨57, "DU/2016/1920"⟩, ⟨57, "DU/2009/100"⟩, ⟨62, "DU/2023/1273"⟩, ⟨62, "DU/2006/1658"⟩, ⟨72, "DU/2023/553"⟩, ⟨72, "DU/2023/967"⟩, ⟨72, "DU/1994/414"⟩, ⟨72, "DU/1994/388"⟩, ⟨74, "DU/1989/163"⟩, ⟨110, "DU/2023/825"⟩, ⟨110, "DU/2005/1538"⟩, ⟨114, "DU/1997/348"⟩, ⟨115, "DU/1997/348"⟩, ⟨116, "DU/2010/404"⟩, ⟨117, "DU/2022/2337"⟩, ⟨117, "DU/2022/2339"⟩, ⟨117, "DU/2023/326"⟩, ⟨117, "DU/2023/1285"⟩, ⟨117, "DU/1964/93"⟩, ⟨118, "DU/2022/1933"⟩, ⟨118, "DU/2022/2042"⟩, ⟨118, "DU/2012/1529"⟩, ⟨130, "DU/2012/1529"⟩, ⟨132, "DU/1993/211"⟩, ⟨135, "DU/2022/1488"⟩, ⟨135, "DU/2022/2280"⟩, ⟨135, "DU/2022/2436"⟩, ⟨135, "DU/2023/739"⟩, ⟨135, "DU/2023/825"⟩, ⟨135, "DU/2000/1037"⟩, ⟨137, "DU/2012/1529"⟩, ⟨146, "DU/1964/93"⟩, ⟨147, "DU/1964/93"⟩, ⟨154, "DU/1989/163"⟩, ⟨157, "DU/2023/825"⟩, ⟨157, "DU/2003/535"⟩, ⟨161, "DU/2023/1113"⟩, ⟨161, "DU/1997/741"⟩, ⟨166, "DU/1964/93"⟩, ⟨174, "DU/2023/803"⟩, ⟨174, "DU/1960/168"⟩, ⟨175, "DU/1997/741"⟩, ⟨198, "DU/2022/2687"⟩, ⟨198, "DU/2021/234"⟩, ⟨198, "DU/1997/348"⟩, ⟨223, "DU/2022/2185"⟩, ⟨223, "DU/2023/261"⟩, ⟨223, "DU/2015/1569"⟩, ⟨255, "DU/2019/1924"⟩, ⟨258, "DU/2021/679"⟩, ⟨258, "DU/1997/43"⟩, ⟨292, "DU/2016/1920"⟩, ⟨304, "DU/1996/561"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/1624"⟩, ⟨10, "DU/2023/475"⟩, ⟨26, "DU/2023/960"⟩, ⟨55, "DU/2021/1990"⟩, ⟨57, "DU/2023/140"⟩, ⟨57, "DU/2023/30"⟩, ⟨62, "DU/2023/1259"⟩, ⟨72, "DU/2023/682"⟩, ⟨72, "DU/2021/1048"⟩, ⟨110, "DU/2023/646"⟩, ⟨114, "DU/2022/1385"⟩, ⟨116, "DU/2020/2173"⟩, ⟨117, "DU/2022/1360"⟩, ⟨118, "DU/2022/896"⟩, ⟨132, "DU/2022/1233"⟩, ⟨135, "DU/2022/1467"⟩, ⟨157, "DU/2022/1520"⟩, ⟨161, "DU/2023/344"⟩, ⟨174, "DU/2023/775"⟩, ⟨198, "DU/2022/1050"⟩, ⟨223, "DU/2022/1694"⟩, ⟨255, "DU/2022/1635"⟩, ⟨304, "DU/2023/343"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_44

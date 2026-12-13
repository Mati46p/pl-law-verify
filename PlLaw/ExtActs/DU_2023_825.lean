import PlLaw.Ext

/-! DU/2023/825: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_825
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/600" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/226" => .obowiazujacy
  | "DU/2015/1348" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2015/238" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | "DU/2017/1909" => .obowiazujacy
  | "DU/2017/2203" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2022/1467" => .uchylony
  | "DU/2022/1488" => .obowiazujacy
  | "DU/2022/1520" => .uchylony
  | "DU/2022/1634" => .uchylony
  | "DU/2022/1710" => .uchylony
  | "DU/2022/1812" => .obowiazujacy
  | "DU/2022/187" => .uchylony
  | "DU/2022/1933" => .obowiazujacy
  | "DU/2022/2082" => .uchylony
  | "DU/2022/2089" => .obowiazujacy
  | "DU/2022/2185" => .obowiazujacy
  | "DU/2022/2244" => .uchylony
  | "DU/2022/2253" => .uchylony
  | "DU/2022/2280" => .obowiazujacy
  | "DU/2022/2324" => .uchylony
  | "DU/2022/2339" => .obowiazujacy
  | "DU/2022/2436" => .obowiazujacy
  | "DU/2022/2554" => .uchylony
  | "DU/2022/2640" => .obowiazujacy
  | "DU/2022/2666" => .uchylony
  | "DU/2022/2707" => .obowiazujacy
  | "DU/2022/396" => .uchylony
  | "DU/2023/180" => .obowiazujacy
  | "DU/2023/326" => .obowiazujacy
  | "DU/2023/412" => .obowiazujacy
  | "DU/2023/434" => .uchylony
  | "DU/2023/556" => .obowiazujacy
  | "DU/2023/614" => .obowiazujacy
  | "DU/2023/646" => .uchylony
  | "DU/2023/656" => .uchylony
  | "DU/2023/681" => .uchylony
  | "DU/2023/685" => .uchylony
  | "DU/2023/739" => .obowiazujacy
  | "DU/2023/753" => .uchylony
  | "DU/2023/91" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2004/1546"⟩, ⟨61, "DU/2015/238"⟩, ⟨68, "DU/2016/996"⟩, ⟨103, "DU/1994/600"⟩, ⟨108, "DU/1997/769"⟩, ⟨117, "DU/2022/2339"⟩, ⟨117, "DU/2022/2640"⟩, ⟨117, "DU/2022/2707"⟩, ⟨117, "DU/2023/180"⟩, ⟨117, "DU/1997/939"⟩, ⟨127, "DU/2022/1488"⟩, ⟨127, "DU/2022/2280"⟩, ⟨127, "DU/2022/2436"⟩, ⟨127, "DU/2023/739"⟩, ⟨127, "DU/2000/1037"⟩, ⟨130, "DU/2003/535"⟩, ⟨140, "DU/2005/1538"⟩, ⟨144, "DU/2015/238"⟩, ⟨156, "DU/2005/1539"⟩, ⟨157, "DU/2006/1119"⟩, ⟨165, "DU/2010/226"⟩, ⟨198, "DU/2022/1488"⟩, ⟨198, "DU/2022/2640"⟩, ⟨198, "DU/2023/556"⟩, ⟨198, "DU/2015/1348"⟩, ⟨199, "DU/2023/614"⟩, ⟨199, "DU/2015/1844"⟩, ⟨203, "DU/2017/1909"⟩, ⟨206, "DU/2022/2089"⟩, ⟨206, "DU/2023/709"⟩, ⟨206, "DU/2017/2203"⟩, ⟨209, "DU/2022/1812"⟩, ⟨209, "DU/2022/1933"⟩, ⟨209, "DU/2022/2185"⟩, ⟨209, "DU/2023/412"⟩, ⟨209, "DU/2019/2019"⟩, ⟨213, "DU/2023/326"⟩, ⟨225, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/681"⟩, ⟨61, "DU/2022/2244"⟩, ⟨68, "DU/2022/2253"⟩, ⟨103, "DU/2023/91"⟩, ⟨108, "DU/2023/685"⟩, ⟨117, "DU/2022/2324"⟩, ⟨127, "DU/2022/1467"⟩, ⟨130, "DU/2022/1520"⟩, ⟨140, "DU/2023/646"⟩, ⟨156, "DU/2022/2554"⟩, ⟨157, "DU/2023/753"⟩, ⟨165, "DU/2022/396"⟩, ⟨198, "DU/2022/187"⟩, ⟨199, "DU/2023/656"⟩, ⟨203, "DU/2023/434"⟩, ⟨206, "DU/2022/2082"⟩, ⟨206, "DU/2022/2666"⟩, ⟨209, "DU/2022/1710"⟩, ⟨225, "DU/2022/1634"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_825

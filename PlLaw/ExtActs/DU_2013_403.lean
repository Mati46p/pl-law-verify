import PlLaw.Ext

/-! DU/2013/403: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2013_403
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2003/1323" => .uchylony
  | "DU/2003/535" => .obowiazujacy
  | "DU/2004/177" => .uchylony
  | "DU/2004/1808" => .uchylony
  | "DU/2004/959" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2007/331" => .obowiazujacy
  | "DU/2009/1241" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2013/403" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2015/978" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2021/1805" => .uchylony
  | "DU/2021/275" => .uchylony
  | "DU/2022/1124" => .uchylony
  | "DU/2022/1360" => .uchylony
  | "DU/2022/1520" => .uchylony
  | "DU/2022/1710" => .uchylony
  | "DU/2022/1812" => .obowiazujacy
  | "DU/2022/1933" => .obowiazujacy
  | "DU/2022/2185" => .obowiazujacy
  | "DU/2022/2309" => .uchylony
  | "DU/2022/2324" => .uchylony
  | "DU/2022/2337" => .obowiazujacy
  | "DU/2022/2339" => .obowiazujacy
  | "DU/2022/2581" => .obowiazujacy
  | "DU/2022/2587" => .uchylony
  | "DU/2022/2640" => .obowiazujacy
  | "DU/2022/2651" => .uchylony
  | "DU/2023/1123" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2023/1285" => .obowiazujacy
  | "DU/2023/221" => .uchylony
  | "DU/2023/326" => .obowiazujacy
  | "DU/2023/412" => .obowiazujacy
  | "DU/2023/57" => .uchylony
  | "DU/2023/614" => .obowiazujacy
  | "DU/2023/641" => .obowiazujacy
  | "DU/2023/656" => .uchylony
  | "DU/2023/711" => .uchylony
  | "DU/2023/775" => .uchylony
  | "DU/2023/803" => .obowiazujacy
  | "DU/2023/825" => .obowiazujacy
  | "DU/2023/852" => .obowiazujacy
  | "DU/2023/991" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2023/852"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2013/403"⟩, ⟨1, "DU/2023/852"⟩, ⟨4, "DU/2023/641"⟩, ⟨4, "DU/2023/803"⟩, ⟨4, "DU/2018/646"⟩, ⟨5, "DU/2018/646"⟩, ⟨6, "DU/2022/1812"⟩, ⟨6, "DU/2022/1933"⟩, ⟨6, "DU/2022/2185"⟩, ⟨6, "DU/2023/412"⟩, ⟨6, "DU/2023/825"⟩, ⟨6, "DU/2019/2019"⟩, ⟨12, "DU/2023/825"⟩, ⟨12, "DU/2003/535"⟩, ⟨12, "DU/2015/978"⟩, ⟨13, "DU/1997/939"⟩, ⟨19, "DU/2019/2019"⟩, ⟨23, "DU/2011/654"⟩, ⟨26, "DU/2022/2581"⟩, ⟨26, "DU/2022/2640"⟩, ⟨26, "DU/2023/852"⟩, ⟨26, "DU/2007/331"⟩, ⟨27, "DU/2022/2337"⟩, ⟨27, "DU/2022/2339"⟩, ⟨27, "DU/2023/326"⟩, ⟨27, "DU/2023/1285"⟩, ⟨27, "DU/1964/93"⟩, ⟨95, "DU/1964/296"⟩, ⟨107, "DU/1992/86"⟩, ⟨107, "DU/2011/654"⟩, ⟨109, "DU/2023/614"⟩, ⟨109, "DU/2023/825"⟩, ⟨109, "DU/2015/1844"⟩, ⟨113, "DU/1992/86"⟩, ⟨114, "DU/1992/86"⟩, ⟨134, "DU/1992/86"⟩, ⟨137, "DU/2023/1123"⟩, ⟨137, "DU/2023/1234"⟩, ⟨137, "DU/2005/565"⟩, ⟨151, "DU/2015/1844"⟩, ⟨156, "DU/1997/926"⟩, ⟨171, "DU/2023/803"⟩, ⟨171, "DU/1960/168"⟩, ⟨187, "DU/1997/926"⟩, ⟨189, "DU/2007/331"⟩, ⟨193, "DU/2007/331"⟩, ⟨197, "DU/2005/565"⟩, ⟨211, "DU/1997/939"⟩, ⟨227, "DU/2007/331"⟩, ⟨229, "DU/2018/646"⟩, ⟨230, "DU/1960/168"⟩, ⟨246, "DU/2015/1844"⟩, ⟨260, "DU/1964/296"⟩, ⟨269, "DU/2007/331"⟩, ⟨275, "DU/2001/1148"⟩, ⟨280, "DU/2004/959"⟩, ⟨280, "DU/2009/1241"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/711"⟩, ⟨4, "DU/2023/221"⟩, ⟨6, "DU/2022/1710"⟩, ⟨12, "DU/2022/1520"⟩, ⟨12, "DU/2022/2309"⟩, ⟨13, "DU/2022/2324"⟩, ⟨23, "DU/2023/991"⟩, ⟨26, "DU/2021/275"⟩, ⟨27, "DU/2022/1360"⟩, ⟨95, "DU/2021/1805"⟩, ⟨107, "DU/2022/2587"⟩, ⟨109, "DU/2023/656"⟩, ⟨137, "DU/2023/57"⟩, ⟨156, "DU/2022/2651"⟩, ⟨171, "DU/2023/775"⟩, ⟨275, "DU/2022/1124"⟩, ⟨279, "DU/2004/177"⟩, ⟨280, "DU/2003/1323"⟩, ⟨280, "DU/2004/177"⟩, ⟨280, "DU/2004/1808"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2013_403

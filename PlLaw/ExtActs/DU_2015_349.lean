import PlLaw.Ext

/-! DU/2015/349: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_349
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2004/76" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2007/427" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2008/634" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2015/308" => .uchylony
  | "DU/2015/349" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2022/2422" => .uchylony
  | "DU/2022/2433" => .obowiazujacy
  | "DU/2022/2727" => .obowiazujacy
  | "DU/2022/498" => .uchylony
  | "DU/2023/1114" => .obowiazujacy
  | "DU/2023/1123" => .obowiazujacy
  | "DU/2023/1199" => .uchylony
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2023/1270" => .uchylony
  | "DU/2023/1284" => .uchylony
  | "DU/2023/1327" => .uchylony
  | "DU/2023/1429" => .obowiazujacy
  | "DU/2023/1605" => .uchylony
  | "DU/2023/1610" => .uchylony
  | "DU/2023/1615" => .obowiazujacy
  | "DU/2023/1634" => .uchylony
  | "DU/2023/1640" => .uchylony
  | "DU/2023/1672" => .obowiazujacy
  | "DU/2023/1703" => .obowiazujacy
  | "DU/2023/1705" => .obowiazujacy
  | "DU/2023/1720" => .obowiazujacy
  | "DU/2023/1723" => .obowiazujacy
  | "DU/2023/1815" => .uchylony
  | "DU/2023/1860" => .obowiazujacy
  | "DU/2023/1890" => .obowiazujacy
  | "DU/2023/1933" => .obowiazujacy
  | "DU/2023/1938" => .obowiazujacy
  | "DU/2023/2029" => .obowiazujacy
  | "DU/2023/285" => .uchylony
  | "DU/2023/412" => .obowiazujacy
  | "DU/2023/57" => .uchylony
  | "DU/2023/775" => .uchylony
  | "DU/2023/803" => .obowiazujacy
  | "DU/2023/885" => .uchylony
  | "DU/2023/909" => .obowiazujacy
  | "DU/2023/926" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2015/349"⟩, ⟨1, "DU/2022/2433"⟩, ⟨2, "DU/2022/2727"⟩, ⟨3, "DU/2023/412"⟩, ⟨5, "DU/2022/2433"⟩, ⟨6, "DU/2022/2727"⟩, ⟨7, "DU/2023/412"⟩, ⟨82, "DU/2023/803"⟩, ⟨82, "DU/1960/168"⟩, ⟨168, "DU/2009/1240"⟩, ⟨179, "DU/2023/1705"⟩, ⟨179, "DU/2023/1860"⟩, ⟨179, "DU/2002/1270"⟩, ⟨181, "DU/2002/1270"⟩, ⟨202, "DU/1960/168"⟩, ⟨215, "DU/1960/168"⟩, ⟨217, "DU/1960/168"⟩, ⟨221, "DU/1960/168"⟩, ⟨237, "DU/1960/168"⟩, ⟨249, "DU/1960/168"⟩, ⟨264, "DU/2023/1123"⟩, ⟨264, "DU/2023/1234"⟩, ⟨264, "DU/2023/1703"⟩, ⟨264, "DU/2005/565"⟩, ⟨265, "DU/2005/565"⟩, ⟨273, "DU/1960/168"⟩, ⟨276, "DU/2023/1720"⟩, ⟨276, "DU/2019/2019"⟩, ⟨288, "DU/2002/1270"⟩, ⟨305, "DU/2023/1615"⟩, ⟨305, "DU/2023/1890"⟩, ⟨305, "DU/2023/1933"⟩, ⟨305, "DU/1964/93"⟩, ⟨314, "DU/2023/1672"⟩, ⟨314, "DU/2010/618"⟩, ⟨316, "DU/2023/1860"⟩, ⟨316, "DU/2020/2320"⟩, ⟨317, "DU/2012/1529"⟩, ⟨359, "DU/2022/2727"⟩, ⟨361, "DU/2020/2320"⟩, ⟨362, "DU/2020/2320"⟩, ⟨363, "DU/2020/2320"⟩, ⟨368, "DU/2004/76"⟩, ⟨394, "DU/2008/634"⟩, ⟨491, "DU/2023/1114"⟩, ⟨491, "DU/1997/484"⟩, ⟨650, "DU/2002/1270"⟩, ⟨662, "DU/2002/1270"⟩, ⟨668, "DU/1960/168"⟩, ⟨696, "DU/2023/909"⟩, ⟨696, "DU/2023/1938"⟩, ⟨696, "DU/2008/1570"⟩, ⟨697, "DU/2008/1570"⟩, ⟨701, "DU/2023/1429"⟩, ⟨701, "DU/2023/1723"⟩, ⟨701, "DU/2023/1860"⟩, ⟨701, "DU/2023/2029"⟩, ⟨701, "DU/2020/374"⟩, ⟨705, "DU/2007/427"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/2422"⟩, ⟨82, "DU/2023/775"⟩, ⟨168, "DU/2023/1270"⟩, ⟨179, "DU/2023/1634"⟩, ⟨187, "DU/2015/308"⟩, ⟨264, "DU/2023/57"⟩, ⟨276, "DU/2023/1605"⟩, ⟨305, "DU/2023/1610"⟩, ⟨314, "DU/2022/498"⟩, ⟨316, "DU/2023/285"⟩, ⟨317, "DU/2023/1640"⟩, ⟨359, "DU/2023/1815"⟩, ⟨368, "DU/2023/885"⟩, ⟨394, "DU/2023/1199"⟩, ⟨451, "DU/2015/308"⟩, ⟨452, "DU/2015/308"⟩, ⟨454, "DU/2015/308"⟩, ⟨491, "DU/2023/926"⟩, ⟨696, "DU/2023/1284"⟩, ⟨701, "DU/2023/1327"⟩, ⟨711, "DU/2015/308"⟩, ⟨712, "DU/2015/308"⟩, ⟨714, "DU/2015/308"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_349

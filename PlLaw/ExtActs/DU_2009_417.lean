import PlLaw.Ext

/-! DU/2009/417: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_417
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1984/97" => .obowiazujacy
  | "DU/1989/104" => .obowiazujacy
  | "DU/1994/535" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2011/1243" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/1696" => .obowiazujacy
  | "DU/2019/447" => .obowiazujacy
  | "DU/2020/164" => .uchylony
  | "DU/2020/2261" => .obowiazujacy
  | "DU/2022/2123" => .uchylony
  | "DU/2022/2240" => .uchylony
  | "DU/2022/2280" => .obowiazujacy
  | "DU/2022/2301" => .uchylony
  | "DU/2022/2702" => .uchylony
  | "DU/2022/2705" => .obowiazujacy
  | "DU/2022/498" => .uchylony
  | "DU/2022/902" => .obowiazujacy
  | "DU/2023/1230" => .uchylony
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2023/1251" => .uchylony
  | "DU/2023/1284" => .uchylony
  | "DU/2023/1429" => .obowiazujacy
  | "DU/2023/1465" => .uchylony
  | "DU/2023/1516" => .uchylony
  | "DU/2023/1545" => .uchylony
  | "DU/2023/1550" => .uchylony
  | "DU/2023/1617" => .obowiazujacy
  | "DU/2023/166" => .obowiazujacy
  | "DU/2023/1672" => .obowiazujacy
  | "DU/2023/1675" => .obowiazujacy
  | "DU/2023/1692" => .obowiazujacy
  | "DU/2023/1831" => .obowiazujacy
  | "DU/2023/185" => .obowiazujacy
  | "DU/2023/1859" => .obowiazujacy
  | "DU/2023/1938" => .obowiazujacy
  | "DU/2023/1941" => .uchylony
  | "DU/2023/1972" => .obowiazujacy
  | "DU/2023/20" => .obowiazujacy
  | "DU/2023/2064" => .uchylony
  | "DU/2023/2125" => .uchylony
  | "DU/2023/2187" => .uchylony
  | "DU/2023/2383" => .uchylony
  | "DU/2023/2465" => .uchylony
  | "DU/2023/2760" => .obowiazujacy
  | "DU/2023/605" => .obowiazujacy
  | "DU/2023/650" => .obowiazujacy
  | "DU/2023/775" => .uchylony
  | "DU/2023/803" => .obowiazujacy
  | "DU/2023/909" => .obowiazujacy
  | "DU/2023/991" => .uchylony
  | "DU/2024/146" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2009/417"⟩, ⟨1, "DU/2023/1675"⟩, ⟨2, "DU/2023/1692"⟩, ⟨3, "DU/2023/1972"⟩, ⟨5, "DU/2023/1675"⟩, ⟨6, "DU/2023/1692"⟩, ⟨7, "DU/2023/1972"⟩, ⟨21, "DU/2023/1675"⟩, ⟨21, "DU/2023/1972"⟩, ⟨21, "DU/2011/654"⟩, ⟨23, "DU/2011/654"⟩, ⟨24, "DU/2011/654"⟩, ⟨35, "DU/1964/93"⟩, ⟨36, "DU/1964/93"⟩, ⟨64, "DU/2023/1617"⟩, ⟨64, "DU/2023/1831"⟩, ⟨64, "DU/2023/1972"⟩, ⟨64, "DU/1997/152"⟩, ⟨67, "DU/1997/152"⟩, ⟨74, "DU/2023/20"⟩, ⟨74, "DU/2019/1696"⟩, ⟨74, "DU/2011/1243"⟩, ⟨77, "DU/2023/605"⟩, ⟨77, "DU/2023/650"⟩, ⟨77, "DU/2023/1859"⟩, ⟨77, "DU/2023/1938"⟩, ⟨77, "DU/2001/1381"⟩, ⟨92, "DU/1964/296"⟩, ⟨93, "DU/1964/296"⟩, ⟨111, "DU/2011/657"⟩, ⟨114, "DU/2022/2705"⟩, ⟨114, "DU/2023/185"⟩, ⟨114, "DU/2023/1234"⟩, ⟨114, "DU/1997/152"⟩, ⟨114, "DU/2011/1039"⟩, ⟨114, "DU/2022/2280"⟩, ⟨134, "DU/2011/657"⟩, ⟨157, "DU/2006/1410"⟩, ⟨161, "DU/1964/296"⟩, ⟨162, "DU/1964/296"⟩, ⟨173, "DU/2011/654"⟩, ⟨174, "DU/2011/654"⟩, ⟨175, "DU/2004/2135"⟩, ⟨176, "DU/2019/447"⟩, ⟨183, "DU/2023/1692"⟩, ⟨186, "DU/2011/657"⟩, ⟨187, "DU/2023/909"⟩, ⟨187, "DU/2023/1938"⟩, ⟨187, "DU/2008/1570"⟩, ⟨188, "DU/2023/1672"⟩, ⟨188, "DU/2011/654"⟩, ⟨191, "DU/2011/657"⟩, ⟨191, "DU/2001/1381"⟩, ⟨210, "DU/2023/1429"⟩, ⟨210, "DU/2023/1672"⟩, ⟨210, "DU/1998/887"⟩, ⟨210, "DU/1998/1118"⟩, ⟨213, "DU/2008/1570"⟩, ⟨214, "DU/2023/605"⟩, ⟨219, "DU/1998/1118"⟩, ⟨234, "DU/1983/173"⟩, ⟨242, "DU/2011/654"⟩, ⟨243, "DU/2011/654"⟩, ⟨244, "DU/2011/654"⟩, ⟨245, "DU/2011/654"⟩, ⟨250, "DU/2011/657"⟩, ⟨257, "DU/1997/152"⟩, ⟨264, "DU/1960/168"⟩, ⟨327, "DU/2022/902"⟩, ⟨327, "DU/2001/1198"⟩, ⟨350, "DU/1964/93"⟩, ⟨371, "DU/2023/605"⟩, ⟨373, "DU/2023/1972"⟩, ⟨373, "DU/1994/535"⟩, ⟨386, "DU/2008/1570"⟩, ⟨387, "DU/2020/2261"⟩, ⟨387, "DU/2023/166"⟩, ⟨387, "DU/1989/104"⟩, ⟨387, "DU/1984/97"⟩, ⟨389, "DU/1994/535"⟩, ⟨430, "DU/1960/168"⟩, ⟨434, "DU/1960/168"⟩, ⟨456, "DU/1994/535"⟩, ⟨487, "DU/1960/168"⟩, ⟨495, "DU/2004/2135"⟩, ⟨504, "DU/1998/1118"⟩, ⟨518, "DU/1998/1118"⟩, ⟨531, "DU/2011/654"⟩, ⟨564, "DU/2023/803"⟩, ⟨564, "DU/1960/168"⟩, ⟨566, "DU/1974/141"⟩, ⟨580, "DU/2011/657"⟩, ⟨630, "DU/1974/141"⟩, ⟨642, "DU/1960/168"⟩, ⟨649, "DU/2004/2135"⟩, ⟨652, "DU/2004/2135"⟩, ⟨666, "DU/1998/1118"⟩, ⟨670, "DU/1960/168"⟩, ⟨674, "DU/2023/2760"⟩, ⟨674, "DU/1997/926"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/1545"⟩, ⟨21, "DU/2023/991"⟩, ⟨64, "DU/2023/1516"⟩, ⟨74, "DU/2022/2240"⟩, ⟨77, "DU/2022/2301"⟩, ⟨92, "DU/2023/1550"⟩, ⟨111, "DU/2023/2465"⟩, ⟨114, "DU/2023/2187"⟩, ⟨114, "DU/2022/2702"⟩, ⟨114, "DU/2023/2125"⟩, ⟨175, "DU/2024/146"⟩, ⟨176, "DU/2023/2064"⟩, ⟨187, "DU/2023/1284"⟩, ⟨188, "DU/2022/498"⟩, ⟨210, "DU/2023/1230"⟩, ⟨210, "DU/2023/1941"⟩, ⟨210, "DU/2023/1251"⟩, ⟨234, "DU/2020/164"⟩, ⟨373, "DU/2022/2123"⟩, ⟨564, "DU/2023/775"⟩, ⟨566, "DU/2023/1465"⟩, ⟨674, "DU/2023/2383"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_417

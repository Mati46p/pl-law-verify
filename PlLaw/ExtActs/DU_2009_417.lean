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
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2011/1243" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2019/1696" => .obowiazujacy
  | "DU/2019/447" => .obowiazujacy
  | "DU/2022/2280" => .obowiazujacy
  | "DU/2023/1692" => .obowiazujacy
  | "DU/2023/605" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨12, "DU/2011/654"⟩, ⟨14, "DU/2011/654"⟩, ⟨15, "DU/2011/654"⟩, ⟨26, "DU/1964/93"⟩, ⟨27, "DU/1964/93"⟩, ⟨53, "DU/1997/152"⟩, ⟨56, "DU/1997/152"⟩, ⟨63, "DU/2019/1696"⟩, ⟨63, "DU/2011/1243"⟩, ⟨65, "DU/2001/1381"⟩, ⟨79, "DU/1964/296"⟩, ⟨80, "DU/1964/296"⟩, ⟨97, "DU/2011/657"⟩, ⟨100, "DU/1997/152"⟩, ⟨100, "DU/2011/1039"⟩, ⟨100, "DU/2022/2280"⟩, ⟨118, "DU/2011/657"⟩, ⟨141, "DU/2006/1410"⟩, ⟨145, "DU/1964/296"⟩, ⟨146, "DU/1964/296"⟩, ⟨157, "DU/2011/654"⟩, ⟨158, "DU/2011/654"⟩, ⟨159, "DU/2004/2135"⟩, ⟨160, "DU/2019/447"⟩, ⟨167, "DU/2023/1692"⟩, ⟨170, "DU/2011/657"⟩, ⟨171, "DU/2008/1570"⟩, ⟨172, "DU/2011/654"⟩, ⟨194, "DU/1998/887"⟩, ⟨194, "DU/1998/1118"⟩, ⟨197, "DU/2008/1570"⟩, ⟨198, "DU/2023/605"⟩, ⟨206, "DU/1998/1118"⟩, ⟨218, "DU/1983/173"⟩, ⟨226, "DU/2011/654"⟩, ⟨227, "DU/2011/654"⟩, ⟨228, "DU/2011/654"⟩, ⟨229, "DU/2011/654"⟩, ⟨234, "DU/2011/657"⟩, ⟨240, "DU/2011/657"⟩, ⟨241, "DU/2011/657"⟩, ⟨248, "DU/2011/657"⟩, ⟨259, "DU/2011/657"⟩, ⟨260, "DU/2011/657"⟩, ⟨261, "DU/2011/657"⟩, ⟨262, "DU/2011/657"⟩, ⟨275, "DU/1997/152"⟩, ⟨282, "DU/1960/168"⟩, ⟨340, "DU/2001/1198"⟩, ⟨363, "DU/1964/93"⟩, ⟨384, "DU/2023/605"⟩, ⟨386, "DU/1994/535"⟩, ⟨399, "DU/2008/1570"⟩, ⟨400, "DU/1989/104"⟩, ⟨400, "DU/1984/97"⟩, ⟨402, "DU/1994/535"⟩, ⟨443, "DU/1960/168"⟩, ⟨447, "DU/1960/168"⟩, ⟨469, "DU/1994/535"⟩, ⟨499, "DU/1960/168"⟩, ⟨504, "DU/2004/2135"⟩, ⟨513, "DU/1998/1118"⟩, ⟨526, "DU/1998/1118"⟩, ⟨539, "DU/2011/654"⟩, ⟨572, "DU/1960/168"⟩, ⟨574, "DU/1974/141"⟩, ⟨588, "DU/2011/657"⟩, ⟨637, "DU/1974/141"⟩, ⟨649, "DU/1960/168"⟩, ⟨655, "DU/2004/2135"⟩, ⟨658, "DU/2004/2135"⟩, ⟨671, "DU/1998/1118"⟩, ⟨675, "DU/1960/168"⟩, ⟨679, "DU/1997/926"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_417

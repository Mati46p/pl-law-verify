import PlLaw.Ext

/-! DU/2009/504: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_504
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1971/114" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1995/625" => .uchylony
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/680" => .uchylony
  | "DU/1997/740" => .obowiazujacy
  | "DU/1999/549" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2005/909" => .uchylony
  | "DU/2007/663" => .uchylony
  | "DU/2007/665" => .obowiazujacy
  | "DU/2009/504" => .obowiazujacy
  | "DU/2013/628" => .obowiazujacy
  | "DU/2019/125" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2021/1995" => .uchylony
  | "DU/2021/2351" => .uchylony
  | "DU/2021/2490" => .obowiazujacy
  | "DU/2022/1124" => .uchylony
  | "DU/2022/1138" => .uchylony
  | "DU/2022/1375" => .uchylony
  | "DU/2022/1466" => .uchylony
  | "DU/2022/1700" => .obowiazujacy
  | "DU/2022/1726" => .obowiazujacy
  | "DU/2022/1855" => .obowiazujacy
  | "DU/2022/2000" => .uchylony
  | "DU/2022/2151" => .uchylony
  | "DU/2022/2185" => .obowiazujacy
  | "DU/2022/2311" => .obowiazujacy
  | "DU/2022/2339" => .obowiazujacy
  | "DU/2022/2516" => .uchylony
  | "DU/2022/2581" => .obowiazujacy
  | "DU/2022/2582" => .obowiazujacy
  | "DU/2022/2600" => .obowiazujacy
  | "DU/2023/165" => .uchylony
  | "DU/2023/194" => .uchylony
  | "DU/2023/202" => .uchylony
  | "DU/2023/240" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2022/1700"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2009/504"⟩, ⟨1, "DU/2022/1700"⟩, ⟨18, "DU/2021/2490"⟩, ⟨34, "DU/1997/740"⟩, ⟨41, "DU/2022/2185"⟩, ⟨41, "DU/1960/168"⟩, ⟨79, "DU/2023/240"⟩, ⟨79, "DU/1982/230"⟩, ⟨184, "DU/2022/1700"⟩, ⟨213, "DU/1997/740"⟩, ⟨221, "DU/2013/628"⟩, ⟨222, "DU/2013/628"⟩, ⟨238, "DU/2022/1700"⟩, ⟨284, "DU/1960/168"⟩, ⟨311, "DU/1994/414"⟩, ⟨387, "DU/2019/125"⟩, ⟨387, "DU/2022/1700"⟩, ⟨534, "DU/1999/549"⟩, ⟨545, "DU/2001/1148"⟩, ⟨546, "DU/2022/1855"⟩, ⟨546, "DU/2022/2582"⟩, ⟨546, "DU/2022/2600"⟩, ⟨546, "DU/1997/555"⟩, ⟨548, "DU/2022/2311"⟩, ⟨548, "DU/2022/2581"⟩, ⟨548, "DU/2022/2600"⟩, ⟨548, "DU/1971/114"⟩, ⟨549, "DU/1971/114"⟩, ⟨550, "DU/1971/114"⟩, ⟨555, "DU/2022/1726"⟩, ⟨555, "DU/2022/1855"⟩, ⟨555, "DU/2022/2339"⟩, ⟨555, "DU/2022/2600"⟩, ⟨555, "DU/1997/553"⟩, ⟨564, "DU/2007/665"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/1466"⟩, ⟨18, "DU/2023/194"⟩, ⟨29, "DU/1995/625"⟩, ⟨34, "DU/2021/1995"⟩, ⟨41, "DU/2022/2000"⟩, ⟨79, "DU/2023/165"⟩, ⟨221, "DU/2023/202"⟩, ⟨311, "DU/2021/2351"⟩, ⟨534, "DU/2022/2516"⟩, ⟨545, "DU/2022/1124"⟩, ⟨546, "DU/2022/1375"⟩, ⟨548, "DU/2022/2151"⟩, ⟨555, "DU/2022/1138"⟩, ⟨564, "DU/2005/909"⟩, ⟨564, "DU/2007/663"⟩, ⟨564, "DU/1997/680"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_504

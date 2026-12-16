import PlLaw.Ext

/-! DU/2011/1240: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_1240
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/351" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2011/1240" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2021/1805" => .uchylony
  | "DU/2022/1124" => .uchylony
  | "DU/2022/1138" => .uchylony
  | "DU/2022/1265" => .obowiazujacy
  | "DU/2022/1327" => .uchylony
  | "DU/2022/147" => .uchylony
  | "DU/2022/1510" => .uchylony
  | "DU/2022/1700" => .obowiazujacy
  | "DU/2022/1710" => .uchylony
  | "DU/2022/1720" => .uchylony
  | "DU/2022/1726" => .obowiazujacy
  | "DU/2022/1733" => .obowiazujacy
  | "DU/2022/1812" => .obowiazujacy
  | "DU/2022/1855" => .obowiazujacy
  | "DU/2022/1933" => .obowiazujacy
  | "DU/2022/2057" => .uchylony
  | "DU/2022/2140" => .obowiazujacy
  | "DU/2022/2185" => .obowiazujacy
  | "DU/2022/2339" => .obowiazujacy
  | "DU/2022/2600" => .obowiazujacy
  | "DU/2022/2625" => .uchylony
  | "DU/2022/2687" => .obowiazujacy
  | "DU/2022/2705" => .obowiazujacy
  | "DU/2022/2770" => .obowiazujacy
  | "DU/2022/479" => .uchylony
  | "DU/2022/988" => .uchylony
  | "DU/2023/240" => .obowiazujacy
  | "DU/2023/289" => .obowiazujacy
  | "DU/2023/295" => .obowiazujacy
  | "DU/2023/412" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2022/2705"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2011/1240"⟩, ⟨1, "DU/2022/2705"⟩, ⟨10, "DU/2022/2687"⟩, ⟨10, "DU/2023/295"⟩, ⟨10, "DU/2023/412"⟩, ⟨10, "DU/2017/1566"⟩, ⟨15, "DU/2017/1566"⟩, ⟨16, "DU/2017/1566"⟩, ⟨66, "DU/2022/1733"⟩, ⟨66, "DU/2022/2705"⟩, ⟨66, "DU/2022/2770"⟩, ⟨66, "DU/2006/1410"⟩, ⟨80, "DU/2006/1410"⟩, ⟨82, "DU/2006/1410"⟩, ⟨84, "DU/2006/1410"⟩, ⟨91, "DU/2006/1410"⟩, ⟨100, "DU/1991/351"⟩, ⟨130, "DU/2006/1410"⟩, ⟨132, "DU/2006/1410"⟩, ⟨133, "DU/2022/2705"⟩, ⟨151, "DU/2022/1700"⟩, ⟨151, "DU/2022/2140"⟩, ⟨151, "DU/2023/240"⟩, ⟨151, "DU/1974/141"⟩, ⟨153, "DU/2022/1726"⟩, ⟨153, "DU/2022/1855"⟩, ⟨153, "DU/2022/2339"⟩, ⟨153, "DU/2022/2600"⟩, ⟨153, "DU/2023/289"⟩, ⟨153, "DU/1997/553"⟩, ⟨163, "DU/2022/1265"⟩, ⟨163, "DU/2022/1812"⟩, ⟨163, "DU/2003/873"⟩, ⟨176, "DU/2003/873"⟩, ⟨232, "DU/2022/1812"⟩, ⟨232, "DU/2022/1933"⟩, ⟨232, "DU/2022/2185"⟩, ⟨232, "DU/2023/412"⟩, ⟨232, "DU/2019/2019"⟩, ⟨248, "DU/1966/151"⟩, ⟨258, "DU/1966/151"⟩, ⟨260, "DU/1997/602"⟩, ⟨261, "DU/1997/602"⟩, ⟨262, "DU/1964/296"⟩, ⟨266, "DU/2001/1148"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/147"⟩, ⟨10, "DU/2022/2625"⟩, ⟨66, "DU/2022/1720"⟩, ⟨100, "DU/2022/2057"⟩, ⟨151, "DU/2022/1510"⟩, ⟨153, "DU/2022/1138"⟩, ⟨163, "DU/2022/1327"⟩, ⟨232, "DU/2022/1710"⟩, ⟨248, "DU/2022/479"⟩, ⟨260, "DU/2022/988"⟩, ⟨262, "DU/2021/1805"⟩, ⟨266, "DU/2022/1124"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_1240

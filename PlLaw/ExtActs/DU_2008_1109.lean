import PlLaw.Ext

/-! DU/2008/1109: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2008_1109
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1997/675" => .uchylony
  | "DU/1997/939" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2001/24" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2008/1109" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2016/52" => .obowiazujacy
  | "DU/2017/1529" => .obowiazujacy
  | "DU/2018/1089" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/2140" => .uchylony
  | "DU/2019/2181" => .uchylony
  | "DU/2019/261" => .uchylony
  | "DU/2020/1041" => .uchylony
  | "DU/2020/1087" => .obowiazujacy
  | "DU/2020/1100" => .uchylony
  | "DU/2020/1320" => .uchylony
  | "DU/2020/1378" => .obowiazujacy
  | "DU/2020/1526" => .uchylony
  | "DU/2020/1709" => .obowiazujacy
  | "DU/2020/180" => .uchylony
  | "DU/2020/1896" => .uchylony
  | "DU/2020/234" => .uchylony
  | "DU/2020/284" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2020/695" => .obowiazujacy
  | "DU/2020/875" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2020/284"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2008/1109"⟩, ⟨1, "DU/2020/284"⟩, ⟨7, "DU/2020/284"⟩, ⟨7, "DU/2020/875"⟩, ⟨7, "DU/2020/1709"⟩, ⟨7, "DU/1996/561"⟩, ⟨10, "DU/2003/535"⟩, ⟨12, "DU/1996/561"⟩, ⟨23, "DU/2000/1037"⟩, ⟨41, "DU/1974/141"⟩, ⟨59, "DU/2012/1529"⟩, ⟨81, "DU/1997/939"⟩, ⟨83, "DU/1997/939"⟩, ⟨84, "DU/1997/939"⟩, ⟨85, "DU/1997/939"⟩, ⟨94, "DU/1997/939"⟩, ⟨95, "DU/2020/284"⟩, ⟨95, "DU/2020/568"⟩, ⟨95, "DU/2020/695"⟩, ⟨95, "DU/1997/939"⟩, ⟨100, "DU/1997/939"⟩, ⟨105, "DU/2020/1378"⟩, ⟨105, "DU/2017/1529"⟩, ⟨105, "DU/2018/1089"⟩, ⟨106, "DU/2016/52"⟩, ⟨106, "DU/2001/24"⟩, ⟨109, "DU/1996/561"⟩, ⟨110, "DU/2020/875"⟩, ⟨110, "DU/2020/1087"⟩, ⟨110, "DU/2001/1371"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/261"⟩, ⟨3, "DU/1997/675"⟩, ⟨7, "DU/2019/2181"⟩, ⟨23, "DU/2020/1526"⟩, ⟨41, "DU/2020/1320"⟩, ⟨59, "DU/2020/1041"⟩, ⟨81, "DU/2020/1896"⟩, ⟨95, "DU/2020/180"⟩, ⟨105, "DU/2020/1100"⟩, ⟨105, "DU/2020/234"⟩, ⟨110, "DU/2019/2140"⟩, ⟨116, "DU/1997/675"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2008_1109

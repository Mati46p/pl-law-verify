import PlLaw.Ext

/-! DU/2018/1629: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_1629
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/59" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1998/930" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2006/1353" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2009/1540" => .obowiazujacy
  | "DU/2016/1206" => .obowiazujacy
  | "DU/2018/1629" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/1495" => .obowiazujacy
  | "DU/2019/351" => .uchylony
  | "DU/2020/106" => .uchylony
  | "DU/2020/1065" => .obowiazujacy
  | "DU/2020/1084" => .uchylony
  | "DU/2020/1106" => .obowiazujacy
  | "DU/2020/1228" => .uchylony
  | "DU/2020/1320" => .uchylony
  | "DU/2020/1359" => .uchylony
  | "DU/2020/1426" => .uchylony
  | "DU/2020/1443" => .uchylony
  | "DU/2020/1546" => .uchylony
  | "DU/2020/1565" => .obowiazujacy
  | "DU/2020/170" => .uchylony
  | "DU/2020/1740" => .uchylony
  | "DU/2020/1747" => .obowiazujacy
  | "DU/2020/1905" => .uchylony
  | "DU/2020/2023" => .obowiazujacy
  | "DU/2020/2094" => .uchylony
  | "DU/2020/2123" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2020/722" => .uchylony
  | "DU/2020/875" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2018/1629"⟩, ⟨0, "DU/2019/1495"⟩, ⟨0, "DU/2020/568"⟩, ⟨0, "DU/2020/875"⟩, ⟨0, "DU/2000/718"⟩, ⟨2, "DU/2018/1629"⟩, ⟨3, "DU/2019/1495"⟩, ⟨3, "DU/2020/568"⟩, ⟨3, "DU/2020/875"⟩, ⟨12, "DU/1964/93"⟩, ⟨18, "DU/1964/93"⟩, ⟨20, "DU/1995/702"⟩, ⟨39, "DU/2003/535"⟩, ⟨60, "DU/1964/59"⟩, ⟨73, "DU/1994/591"⟩, ⟨86, "DU/1995/702"⟩, ⟨105, "DU/1964/93"⟩, ⟨124, "DU/1974/141"⟩, ⟨131, "DU/1964/93"⟩, ⟨197, "DU/1964/93"⟩, ⟨232, "DU/1991/350"⟩, ⟨233, "DU/2020/2123"⟩, ⟨233, "DU/1998/930"⟩, ⟨234, "DU/2020/568"⟩, ⟨234, "DU/2020/1065"⟩, ⟨234, "DU/2020/1106"⟩, ⟨234, "DU/2020/1747"⟩, ⟨234, "DU/2004/535"⟩, ⟨235, "DU/2020/2123"⟩, ⟨235, "DU/2006/1353"⟩, ⟨236, "DU/2020/1747"⟩, ⟨236, "DU/2009/11"⟩, ⟨237, "DU/2009/1540"⟩, ⟨238, "DU/2020/2123"⟩, ⟨238, "DU/2016/1206"⟩, ⟨239, "DU/2020/1565"⟩, ⟨239, "DU/2020/2023"⟩, ⟨239, "DU/2006/1635"⟩, ⟨276, "DU/1964/93"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨12, "DU/2020/1740"⟩, ⟨20, "DU/2020/170"⟩, ⟨39, "DU/2020/1228"⟩, ⟨60, "DU/2020/1359"⟩, ⟨73, "DU/2019/351"⟩, ⟨124, "DU/2020/1320"⟩, ⟨232, "DU/2020/1426"⟩, ⟨233, "DU/2020/1905"⟩, ⟨234, "DU/2020/106"⟩, ⟨235, "DU/2020/1443"⟩, ⟨236, "DU/2020/722"⟩, ⟨237, "DU/2020/2094"⟩, ⟨238, "DU/2020/1084"⟩, ⟨239, "DU/2020/1546"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_1629

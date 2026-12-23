import PlLaw.Ext

/-! DU/2019/1214: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1214
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1994/535" => .obowiazujacy
  | "DU/1997/24" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1999/549" => .obowiazujacy
  | "DU/2000/1250" => .obowiazujacy
  | "DU/2001/679" => .uchylony
  | "DU/2001/804" => .uchylony
  | "DU/2002/1007" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2006/1700" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2015/1272" => .obowiazujacy
  | "DU/2015/1322" => .obowiazujacy
  | "DU/2018/1629" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2021/255" => .obowiazujacy
  | "DU/2024/1907" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨15, "DU/1999/549"⟩, ⟨31, "DU/2013/21"⟩, ⟨35, "DU/1997/24"⟩, ⟨35, "DU/2003/1568"⟩, ⟨37, "DU/2021/255"⟩, ⟨45, "DU/2002/1007"⟩, ⟨48, "DU/2024/1907"⟩, ⟨70, "DU/1994/535"⟩, ⟨80, "DU/2018/646"⟩, ⟨92, "DU/1998/1118"⟩, ⟨101, "DU/1994/535"⟩, ⟨107, "DU/1999/549"⟩, ⟨154, "DU/2005/1539"⟩, ⟨157, "DU/2015/1272"⟩, ⟨165, "DU/2018/646"⟩, ⟨186, "DU/2018/1629"⟩, ⟨191, "DU/2018/1629"⟩, ⟨218, "DU/2015/1272"⟩, ⟨240, "DU/2015/1272"⟩, ⟨267, "DU/1974/141"⟩, ⟨268, "DU/1974/141"⟩, ⟨306, "DU/1990/179"⟩, ⟨326, "DU/2006/1700"⟩, ⟨354, "DU/2018/646"⟩, ⟨355, "DU/2018/646"⟩, ⟨561, "DU/2018/1668"⟩, ⟨569, "DU/1999/549"⟩, ⟨579, "DU/1999/549"⟩, ⟨649, "DU/2002/1007"⟩, ⟨667, "DU/2015/1322"⟩, ⟨702, "DU/2000/1250"⟩, ⟨705, "DU/2000/1250"⟩, ⟨788, "DU/2000/1250"⟩, ⟨796, "DU/1960/168"⟩, ⟨845, "DU/1960/168"⟩, ⟨855, "DU/1999/549"⟩, ⟨879, "DU/1999/549"⟩, ⟨886, "DU/1999/549"⟩, ⟨941, "DU/1999/549"⟩, ⟨942, "DU/1999/549"⟩, ⟨956, "DU/1999/549"⟩, ⟨1012, "DU/1999/549"⟩, ⟨1017, "DU/1999/549"⟩, ⟨1042, "DU/2018/646"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1085, "DU/2001/804"⟩, ⟨1135, "DU/2001/679"⟩, ⟨1198, "DU/2001/679"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1214

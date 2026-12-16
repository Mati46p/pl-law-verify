import PlLaw.Ext

/-! DU/2025/1795: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2025_1795
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1985/91" => .obowiazujacy
  | "DU/1991/27" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1995/713" => .obowiazujacy
  | "DU/1997/724" => .obowiazujacy
  | "DU/1999/549" => .obowiazujacy
  | "DU/2000/983" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2004/287" => .obowiazujacy
  | "DU/2004/625" => .obowiazujacy
  | "DU/2004/76" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2004/95" => .obowiazujacy
  | "DU/2006/127" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2007/1033" => .obowiazujacy
  | "DU/2007/590" => .obowiazujacy
  | "DU/2008/634" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2015/266" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/647" => .obowiazujacy
  | "DU/2021/1718" => .obowiazujacy
  | "DU/2021/36" => .obowiazujacy
  | "DU/2022/1370" => .obowiazujacy
  | "DU/2022/2375" => .obowiazujacy
  | "DU/2022/24" => .obowiazujacy
  | "DU/2022/2727" => .obowiazujacy
  | "DU/2025/1795" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨57, "DU/1960/168"⟩, ⟨79, "DU/2018/646"⟩, ⟨79, "DU/2018/647"⟩, ⟨80, "DU/2018/646"⟩, ⟨90, "DU/2004/287"⟩, ⟨90, "DU/2004/95"⟩, ⟨100, "DU/2004/287"⟩, ⟨361, "DU/2004/880"⟩, ⟨362, "DU/2004/880"⟩, ⟨406, "DU/2004/880"⟩, ⟨407, "DU/2004/880"⟩, ⟨408, "DU/1991/444"⟩, ⟨416, "DU/2004/880"⟩, ⟨417, "DU/2004/880"⟩, ⟨439, "DU/2010/618"⟩, ⟨440, "DU/2010/618"⟩, ⟨457, "DU/1991/444"⟩, ⟨507, "DU/2004/625"⟩, ⟨536, "DU/2022/1370"⟩, ⟨543, "DU/2000/983"⟩, ⟨553, "DU/2022/1370"⟩, ⟨597, "DU/1966/151"⟩, ⟨650, "DU/2004/287"⟩, ⟨714, "DU/2004/76"⟩, ⟨727, "DU/1997/724"⟩, ⟨733, "DU/1997/724"⟩, ⟨1001, "DU/2004/625"⟩, ⟨1042, "DU/2001/1148"⟩, ⟨1043, "DU/1985/91"⟩, ⟨1045, "DU/1991/27"⟩, ⟨1050, "DU/1991/350"⟩, ⟨1050, "DU/2004/625"⟩, ⟨1050, "DU/2025/1795"⟩, ⟨1051, "DU/1991/444"⟩, ⟨1052, "DU/1995/713"⟩, ⟨1062, "DU/1997/724"⟩, ⟨1064, "DU/1999/549"⟩, ⟨1065, "DU/2001/1371"⟩, ⟨1066, "DU/2001/1381"⟩, ⟨1067, "DU/2004/95"⟩, ⟨1068, "DU/2004/287"⟩, ⟨1073, "DU/2004/625"⟩, ⟨1094, "DU/2006/127"⟩, ⟨1111, "DU/2006/1635"⟩, ⟨1114, "DU/2007/590"⟩, ⟨1118, "DU/2007/1033"⟩, ⟨1119, "DU/2008/634"⟩, ⟨1120, "DU/2015/266"⟩, ⟨1121, "DU/2018/646"⟩, ⟨1122, "DU/2021/36"⟩, ⟨1134, "DU/2021/1718"⟩, ⟨1135, "DU/2022/24"⟩, ⟨1135, "DU/2004/625"⟩, ⟨1135, "DU/2025/1795"⟩, ⟨1136, "DU/2022/2375"⟩, ⟨1137, "DU/2022/2727"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2025_1795

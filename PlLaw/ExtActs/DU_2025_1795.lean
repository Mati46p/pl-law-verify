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
  | "DU/2010/679" => .uchylony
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
def okRefs : List ExtRef := [⟨6, "DU/1985/91"⟩, ⟨6, "DU/1991/444"⟩, ⟨6, "DU/2001/1371"⟩, ⟨6, "DU/2007/590"⟩, ⟨6, "DU/2015/266"⟩, ⟨6, "DU/2021/1718"⟩, ⟨93, "DU/1960/168"⟩, ⟨117, "DU/2018/646"⟩, ⟨117, "DU/2018/647"⟩, ⟨118, "DU/2018/646"⟩, ⟨128, "DU/2004/287"⟩, ⟨128, "DU/2004/95"⟩, ⟨138, "DU/2004/287"⟩, ⟨410, "DU/2004/880"⟩, ⟨411, "DU/2004/880"⟩, ⟨455, "DU/2004/880"⟩, ⟨456, "DU/2004/880"⟩, ⟨457, "DU/1991/444"⟩, ⟨466, "DU/2004/880"⟩, ⟨467, "DU/2004/880"⟩, ⟨490, "DU/2010/618"⟩, ⟨491, "DU/2010/618"⟩, ⟨508, "DU/1991/444"⟩, ⟨560, "DU/2004/625"⟩, ⟨591, "DU/2022/1370"⟩, ⟨598, "DU/2000/983"⟩, ⟨608, "DU/2022/1370"⟩, ⟨653, "DU/1966/151"⟩, ⟨707, "DU/2004/287"⟩, ⟨787, "DU/2004/76"⟩, ⟨800, "DU/1997/724"⟩, ⟨808, "DU/1997/724"⟩, ⟨1186, "DU/2004/625"⟩, ⟨1230, "DU/2001/1148"⟩, ⟨1231, "DU/1985/91"⟩, ⟨1236, "DU/1991/27"⟩, ⟨1241, "DU/1991/350"⟩, ⟨1241, "DU/2004/625"⟩, ⟨1241, "DU/2025/1795"⟩, ⟨1242, "DU/1991/444"⟩, ⟨1243, "DU/1995/713"⟩, ⟨1254, "DU/1997/724"⟩, ⟨1267, "DU/2025/1795"⟩, ⟨1282, "DU/1999/549"⟩, ⟨1283, "DU/2001/1371"⟩, ⟨1284, "DU/2001/1381"⟩, ⟨1289, "DU/2004/95"⟩, ⟨1290, "DU/2004/287"⟩, ⟨1413, "DU/2004/625"⟩, ⟨1464, "DU/2006/127"⟩, ⟨1482, "DU/2006/1635"⟩, ⟨1485, "DU/2007/590"⟩, ⟨1489, "DU/2007/1033"⟩, ⟨1490, "DU/2008/634"⟩, ⟨1491, "DU/2015/266"⟩, ⟨1492, "DU/2018/646"⟩, ⟨1493, "DU/2021/36"⟩, ⟨1506, "DU/2021/1718"⟩, ⟨1507, "DU/2022/24"⟩, ⟨1507, "DU/2004/625"⟩, ⟨1507, "DU/2025/1795"⟩, ⟨1508, "DU/2022/2375"⟩, ⟨1509, "DU/2022/2727"⟩, ⟨1528, "DU/2004/287"⟩, ⟨1580, "DU/2025/1795"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1324, "DU/2010/679"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2025_1795

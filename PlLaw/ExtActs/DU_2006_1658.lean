import PlLaw.Ext

/-! DU/2006/1658: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_1658
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1994/600" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2002/363" => .uchylony
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2009/100" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/1092" => .obowiazujacy
  | "DU/2014/1146" => .obowiazujacy
  | "DU/2015/1240" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2018/1089" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2019/1572" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2020/1378" => .obowiazujacy
  | "DU/2022/1079" => .obowiazujacy
  | "DU/2024/1717" => .obowiazujacy
  | "DU/2024/1940" => .obowiazujacy
  | "DU/2024/862" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨7, "DU/2018/1089"⟩, ⟨32, "DU/2004/1291"⟩, ⟨40, "DU/2022/1079"⟩, ⟨71, "DU/2015/1240"⟩, ⟨71, "DU/2018/1668"⟩, ⟨91, "DU/2008/1227"⟩, ⟨115, "DU/1998/576"⟩, ⟨116, "DU/1990/95"⟩, ⟨117, "DU/1990/95"⟩, ⟨345, "DU/2004/1291"⟩, ⟨432, "DU/2015/1240"⟩, ⟨433, "DU/2003/873"⟩, ⟨466, "DU/2019/1572"⟩, ⟨469, "DU/2009/1240"⟩, ⟨473, "DU/2009/1240"⟩, ⟨495, "DU/2019/1572"⟩, ⟨515, "DU/2009/1240"⟩, ⟨534, "DU/1960/168"⟩, ⟨535, "DU/2009/1240"⟩, ⟨577, "DU/2011/1092"⟩, ⟨583, "DU/2011/1092"⟩, ⟨586, "DU/2016/1947"⟩, ⟨605, "DU/2016/1947"⟩, ⟨654, "DU/1960/168"⟩, ⟨655, "DU/2002/1270"⟩, ⟨691, "DU/2001/627"⟩, ⟨696, "DU/2016/2259"⟩, ⟨726, "DU/2004/1291"⟩, ⟨755, "DU/2014/1146"⟩, ⟨909, "DU/2009/1240"⟩, ⟨918, "DU/2004/1291"⟩, ⟨953, "DU/1994/600"⟩, ⟨997, "DU/1960/168"⟩, ⟨998, "DU/2009/1240"⟩, ⟨1000, "DU/2016/1947"⟩, ⟨1007, "DU/2016/1947"⟩, ⟨1009, "DU/2009/1240"⟩, ⟨1023, "DU/2009/1240"⟩, ⟨1024, "DU/2009/1240"⟩, ⟨1030, "DU/2009/1240"⟩, ⟨1082, "DU/2019/2019"⟩, ⟨1101, "DU/2001/1198"⟩, ⟨1102, "DU/2009/100"⟩, ⟨1107, "DU/2019/2019"⟩, ⟨1169, "DU/2002/1270"⟩, ⟨1193, "DU/2002/1270"⟩, ⟨1207, "DU/1960/168"⟩, ⟨1323, "DU/1960/168"⟩, ⟨1333, "DU/2022/1079"⟩, ⟨1339, "DU/2008/1227"⟩, ⟨1357, "DU/2024/1717"⟩, ⟨1359, "DU/2024/862"⟩, ⟨1360, "DU/2024/1940"⟩, ⟨1395, "DU/2020/1378"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1349, "DU/2002/363"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_1658

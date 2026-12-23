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
  | "DU/2022/1079" => .obowiazujacy
  | "DU/2025/1846" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨7, "DU/2018/1089"⟩, ⟨32, "DU/2004/1291"⟩, ⟨39, "DU/2022/1079"⟩, ⟨69, "DU/2015/1240"⟩, ⟨69, "DU/2018/1668"⟩, ⟨92, "DU/2008/1227"⟩, ⟨116, "DU/1998/576"⟩, ⟨117, "DU/1990/95"⟩, ⟨118, "DU/1990/95"⟩, ⟨341, "DU/2004/1291"⟩, ⟨430, "DU/2015/1240"⟩, ⟨431, "DU/2003/873"⟩, ⟨462, "DU/2019/1572"⟩, ⟨468, "DU/2009/1240"⟩, ⟨469, "DU/2025/1846"⟩, ⟨471, "DU/2025/1846"⟩, ⟨475, "DU/2009/1240"⟩, ⟨501, "DU/2019/1572"⟩, ⟨522, "DU/2009/1240"⟩, ⟨543, "DU/1960/168"⟩, ⟨544, "DU/2009/1240"⟩, ⟨567, "DU/2025/1846"⟩, ⟨578, "DU/2025/1846"⟩, ⟨596, "DU/2011/1092"⟩, ⟨602, "DU/2011/1092"⟩, ⟨605, "DU/2016/1947"⟩, ⟨624, "DU/2016/1947"⟩, ⟨673, "DU/1960/168"⟩, ⟨674, "DU/2002/1270"⟩, ⟨714, "DU/2001/627"⟩, ⟨725, "DU/2016/2259"⟩, ⟨755, "DU/2004/1291"⟩, ⟨796, "DU/2014/1146"⟩, ⟨949, "DU/2009/1240"⟩, ⟨957, "DU/2004/1291"⟩, ⟨992, "DU/1994/600"⟩, ⟨1034, "DU/1960/168"⟩, ⟨1035, "DU/2009/1240"⟩, ⟨1037, "DU/2016/1947"⟩, ⟨1044, "DU/2016/1947"⟩, ⟨1046, "DU/2009/1240"⟩, ⟨1061, "DU/2009/1240"⟩, ⟨1062, "DU/2009/1240"⟩, ⟨1067, "DU/2009/1240"⟩, ⟨1119, "DU/2019/2019"⟩, ⟨1137, "DU/2001/1198"⟩, ⟨1138, "DU/2009/100"⟩, ⟨1143, "DU/2019/2019"⟩, ⟨1205, "DU/2002/1270"⟩, ⟨1227, "DU/2002/1270"⟩, ⟨1241, "DU/1960/168"⟩, ⟨1357, "DU/1960/168"⟩, ⟨1380, "DU/2022/1079"⟩, ⟨1386, "DU/2008/1227"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1400, "DU/2002/363"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_1658

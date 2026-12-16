import PlLaw.Ext

/-! DU/2011/1039: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_1039
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1974/85" => .uchylony
  | "DU/1996/410" => .uchylony
  | "DU/1997/553" => .obowiazujacy
  | "DU/1999/999" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1043" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2010/1131" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2011/1038" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2011/235" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2011/696" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2016/65" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/2024" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/649" => .obowiazujacy
  | "DU/2019/53" => .obowiazujacy
  | "DU/2022/583" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2024/1897" => .obowiazujacy
  | "DU/2024/854" => .obowiazujacy
  | "DU/2025/129" => .obowiazujacy
  | "DU/2025/619" => .obowiazujacy
  | "DU/2025/637" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨6, "DU/2011/1038"⟩, ⟨12, "DU/2006/1043"⟩, ⟨13, "DU/2013/1650"⟩, ⟨14, "DU/2013/1650"⟩, ⟨15, "DU/2013/1650"⟩, ⟨17, "DU/2013/1650"⟩, ⟨19, "DU/2013/1650"⟩, ⟨21, "DU/2011/654"⟩, ⟨30, "DU/2006/1410"⟩, ⟨34, "DU/2025/619"⟩, ⟨34, "DU/2025/637"⟩, ⟨35, "DU/2004/2135"⟩, ⟨40, "DU/2011/235"⟩, ⟨42, "DU/2018/2024"⟩, ⟨78, "DU/2004/2135"⟩, ⟨81, "DU/2011/235"⟩, ⟨120, "DU/1997/553"⟩, ⟨127, "DU/2006/1410"⟩, ⟨127, "DU/2009/417"⟩, ⟨143, "DU/2011/696"⟩, ⟨147, "DU/2004/2135"⟩, ⟨149, "DU/2001/1381"⟩, ⟨151, "DU/2011/657"⟩, ⟨152, "DU/2011/657"⟩, ⟨170, "DU/2001/1381"⟩, ⟨176, "DU/2009/417"⟩, ⟨178, "DU/2001/1381"⟩, ⟨187, "DU/2009/417"⟩, ⟨194, "DU/2011/654"⟩, ⟨203, "DU/2011/1038"⟩, ⟨225, "DU/2009/417"⟩, ⟨235, "DU/2013/1650"⟩, ⟨243, "DU/2010/618"⟩, ⟨376, "DU/1999/999"⟩, ⟨411, "DU/1974/141"⟩, ⟨417, "DU/2008/1570"⟩, ⟨418, "DU/2022/583"⟩, ⟨438, "DU/2022/583"⟩, ⟨504, "DU/1960/168"⟩, ⟨506, "DU/2002/1270"⟩, ⟨508, "DU/2023/1234"⟩, ⟨510, "DU/2019/53"⟩, ⟨515, "DU/2010/1131"⟩, ⟨523, "DU/2019/53"⟩, ⟨524, "DU/2023/1234"⟩, ⟨532, "DU/2013/1650"⟩, ⟨572, "DU/2001/1198"⟩, ⟨577, "DU/2011/657"⟩, ⟨579, "DU/2018/649"⟩, ⟨606, "DU/2011/657"⟩, ⟨615, "DU/2016/65"⟩, ⟨625, "DU/2002/1679"⟩, ⟨648, "DU/2018/1668"⟩, ⟨680, "DU/2018/1668"⟩, ⟨731, "DU/1974/141"⟩, ⟨740, "DU/1974/141"⟩, ⟨760, "DU/2011/657"⟩, ⟨775, "DU/1960/168"⟩, ⟨777, "DU/2019/53"⟩, ⟨804, "DU/2018/2024"⟩, ⟨856, "DU/2018/646"⟩, ⟨945, "DU/2011/654"⟩, ⟨954, "DU/1960/168"⟩, ⟨1046, "DU/2001/1148"⟩, ⟨1054, "DU/2005/565"⟩, ⟨1084, "DU/2011/1039"⟩, ⟨1115, "DU/2025/619"⟩, ⟨1115, "DU/2025/1610"⟩, ⟨1115, "DU/2024/1897"⟩, ⟨1115, "DU/2025/129"⟩, ⟨1115, "DU/2024/854"⟩, ⟨1115, "DU/2010/1131"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨609, "DU/1974/85"⟩, ⟨1083, "DU/1996/410"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_1039

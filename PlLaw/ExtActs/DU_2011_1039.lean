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
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1999/999" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/885" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1043" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2010/1131" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2011/1038" => .obowiazujacy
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
  | "DU/2023/1234" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨6, "DU/2011/1038"⟩, ⟨12, "DU/2006/1043"⟩, ⟨13, "DU/2013/1650"⟩, ⟨14, "DU/2013/1650"⟩, ⟨16, "DU/2013/1650"⟩, ⟨18, "DU/2013/1650"⟩, ⟨20, "DU/2013/1650"⟩, ⟨21, "DU/2013/1650"⟩, ⟨22, "DU/2011/654"⟩, ⟨31, "DU/1998/1118"⟩, ⟨33, "DU/2006/1410"⟩, ⟨39, "DU/2004/2135"⟩, ⟨44, "DU/2011/235"⟩, ⟨47, "DU/2018/2024"⟩, ⟨82, "DU/2004/2135"⟩, ⟨85, "DU/2011/235"⟩, ⟨122, "DU/1997/553"⟩, ⟨129, "DU/2006/1410"⟩, ⟨129, "DU/2009/417"⟩, ⟨144, "DU/2011/696"⟩, ⟨148, "DU/2004/2135"⟩, ⟨149, "DU/2004/2135"⟩, ⟨151, "DU/2001/1381"⟩, ⟨153, "DU/2011/657"⟩, ⟨154, "DU/2011/657"⟩, ⟨171, "DU/2001/1381"⟩, ⟨177, "DU/2009/417"⟩, ⟨179, "DU/2001/1381"⟩, ⟨188, "DU/2009/417"⟩, ⟨195, "DU/2011/654"⟩, ⟨204, "DU/2011/1038"⟩, ⟨226, "DU/2009/417"⟩, ⟨236, "DU/2013/1650"⟩, ⟨244, "DU/2010/618"⟩, ⟨372, "DU/1999/999"⟩, ⟨406, "DU/1974/141"⟩, ⟨412, "DU/2008/1570"⟩, ⟨504, "DU/1960/168"⟩, ⟨506, "DU/2002/1270"⟩, ⟨508, "DU/2023/1234"⟩, ⟨510, "DU/2019/53"⟩, ⟨515, "DU/2010/1131"⟩, ⟨523, "DU/2019/53"⟩, ⟨524, "DU/2023/1234"⟩, ⟨532, "DU/2013/1650"⟩, ⟨572, "DU/2001/1198"⟩, ⟨577, "DU/2011/657"⟩, ⟨579, "DU/2018/649"⟩, ⟨606, "DU/2011/657"⟩, ⟨615, "DU/2016/65"⟩, ⟨625, "DU/2002/1679"⟩, ⟨648, "DU/2018/1668"⟩, ⟨678, "DU/2018/1668"⟩, ⟨728, "DU/1974/141"⟩, ⟨736, "DU/1974/141"⟩, ⟨757, "DU/2011/657"⟩, ⟨774, "DU/1960/168"⟩, ⟨779, "DU/2019/53"⟩, ⟨808, "DU/2018/2024"⟩, ⟨866, "DU/2018/646"⟩, ⟨976, "DU/2011/654"⟩, ⟨995, "DU/1960/168"⟩, ⟨1122, "DU/2001/1148"⟩, ⟨1133, "DU/2005/565"⟩, ⟨1163, "DU/2004/885"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨609, "DU/1974/85"⟩, ⟨1164, "DU/1996/410"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_1039

import PlLaw.Ext

/-! DU/2026/1556: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2026_1556
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/254" => .obowiazujacy
  | "DU/1994/535" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2003/1143" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2006/1043" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/1092" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2018/2192" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2022/2705" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨10, "DU/1991/350"⟩, ⟨10, "DU/1998/887"⟩, ⟨10, "DU/2006/1635"⟩, ⟨12, "DU/1997/776"⟩, ⟨16, "DU/1997/776"⟩, ⟨21, "DU/2006/1043"⟩, ⟨23, "DU/2013/1650"⟩, ⟨24, "DU/2013/1650"⟩, ⟨26, "DU/2013/1650"⟩, ⟨27, "DU/2013/1650"⟩, ⟨29, "DU/1964/93"⟩, ⟨31, "DU/1997/776"⟩, ⟨33, "DU/1997/776"⟩, ⟨34, "DU/1997/776"⟩, ⟨38, "DU/1960/168"⟩, ⟨39, "DU/2002/1270"⟩, ⟨40, "DU/2002/1270"⟩, ⟨102, "DU/1997/776"⟩, ⟨156, "DU/1997/553"⟩, ⟨200, "DU/2016/1579"⟩, ⟨204, "DU/1997/776"⟩, ⟨205, "DU/1997/776"⟩, ⟨208, "DU/1997/776"⟩, ⟨240, "DU/2002/1679"⟩, ⟨269, "DU/2004/593"⟩, ⟨270, "DU/2004/593"⟩, ⟨285, "DU/2006/1410"⟩, ⟨286, "DU/2006/1410"⟩, ⟨287, "DU/2022/2705"⟩, ⟨288, "DU/2006/1410"⟩, ⟨386, "DU/1998/1118"⟩, ⟨473, "DU/1994/535"⟩, ⟨474, "DU/2004/593"⟩, ⟨475, "DU/2004/593"⟩, ⟨476, "DU/2011/654"⟩, ⟨477, "DU/2011/654"⟩, ⟨478, "DU/2011/654"⟩, ⟨479, "DU/2011/887"⟩, ⟨480, "DU/2011/654"⟩, ⟨481, "DU/2004/593"⟩, ⟨482, "DU/2004/593"⟩, ⟨500, "DU/2004/593"⟩, ⟨501, "DU/2003/1143"⟩, ⟨502, "DU/2003/1143"⟩, ⟨503, "DU/1997/776"⟩, ⟨523, "DU/2004/593"⟩, ⟨525, "DU/2003/1143"⟩, ⟨526, "DU/2011/654"⟩, ⟨528, "DU/1997/776"⟩, ⟨529, "DU/2011/887"⟩, ⟨530, "DU/2004/593"⟩, ⟨605, "DU/2003/873"⟩, ⟨606, "DU/2003/873"⟩, ⟨667, "DU/2018/2192"⟩, ⟨719, "DU/1964/93"⟩, ⟨721, "DU/1964/93"⟩, ⟨722, "DU/1964/93"⟩, ⟨754, "DU/2002/1679"⟩, ⟨757, "DU/2018/2192"⟩, ⟨758, "DU/1997/776"⟩, ⟨790, "DU/2011/887"⟩, ⟨791, "DU/2011/887"⟩, ⟨850, "DU/2003/873"⟩, ⟨911, "DU/2003/873"⟩, ⟨912, "DU/2003/873"⟩, ⟨913, "DU/2018/2192"⟩, ⟨914, "DU/2018/2192"⟩, ⟨932, "DU/2011/1092"⟩, ⟨939, "DU/2003/873"⟩, ⟨940, "DU/2011/1092"⟩, ⟨953, "DU/1991/350"⟩, ⟨954, "DU/1992/254"⟩, ⟨957, "DU/1997/776"⟩, ⟨965, "DU/2004/535"⟩, ⟨968, "DU/2004/880"⟩, ⟨969, "DU/2004/2135"⟩, ⟨975, "DU/2006/1635"⟩, ⟨976, "DU/2009/1240"⟩, ⟨977, "DU/2018/2192"⟩, ⟨982, "DU/2019/2019"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2026_1556

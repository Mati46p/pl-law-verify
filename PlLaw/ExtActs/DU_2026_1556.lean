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
def okRefs : List ExtRef := [⟨10, "DU/1991/350"⟩, ⟨10, "DU/1998/887"⟩, ⟨10, "DU/2006/1635"⟩, ⟨12, "DU/1997/776"⟩, ⟨16, "DU/1997/776"⟩, ⟨21, "DU/2006/1043"⟩, ⟨23, "DU/2013/1650"⟩, ⟨24, "DU/2013/1650"⟩, ⟨26, "DU/2013/1650"⟩, ⟨27, "DU/2013/1650"⟩, ⟨29, "DU/1964/93"⟩, ⟨31, "DU/1997/776"⟩, ⟨33, "DU/1997/776"⟩, ⟨34, "DU/1997/776"⟩, ⟨38, "DU/1960/168"⟩, ⟨39, "DU/2002/1270"⟩, ⟨40, "DU/2002/1270"⟩, ⟨102, "DU/1997/776"⟩, ⟨156, "DU/1997/553"⟩, ⟨202, "DU/2016/1579"⟩, ⟨206, "DU/1997/776"⟩, ⟨207, "DU/1997/776"⟩, ⟨210, "DU/1997/776"⟩, ⟨246, "DU/2002/1679"⟩, ⟨275, "DU/2004/593"⟩, ⟨276, "DU/2004/593"⟩, ⟨291, "DU/2006/1410"⟩, ⟨292, "DU/2006/1410"⟩, ⟨293, "DU/2022/2705"⟩, ⟨294, "DU/2006/1410"⟩, ⟨392, "DU/1998/1118"⟩, ⟨479, "DU/1994/535"⟩, ⟨480, "DU/2004/593"⟩, ⟨481, "DU/2004/593"⟩, ⟨482, "DU/2011/654"⟩, ⟨483, "DU/2011/654"⟩, ⟨484, "DU/2011/654"⟩, ⟨485, "DU/2011/887"⟩, ⟨486, "DU/2011/654"⟩, ⟨487, "DU/2004/593"⟩, ⟨488, "DU/2004/593"⟩, ⟨506, "DU/2004/593"⟩, ⟨507, "DU/2003/1143"⟩, ⟨508, "DU/2003/1143"⟩, ⟨509, "DU/1997/776"⟩, ⟨529, "DU/2004/593"⟩, ⟨531, "DU/2003/1143"⟩, ⟨532, "DU/2011/654"⟩, ⟨534, "DU/1997/776"⟩, ⟨535, "DU/2011/887"⟩, ⟨536, "DU/2004/593"⟩, ⟨611, "DU/2003/873"⟩, ⟨612, "DU/2003/873"⟩, ⟨686, "DU/2018/2192"⟩, ⟨743, "DU/1964/93"⟩, ⟨745, "DU/1964/93"⟩, ⟨746, "DU/1964/93"⟩, ⟨778, "DU/2002/1679"⟩, ⟨781, "DU/2018/2192"⟩, ⟨782, "DU/1997/776"⟩, ⟨815, "DU/2011/887"⟩, ⟨816, "DU/2011/887"⟩, ⟨875, "DU/2003/873"⟩, ⟨936, "DU/2003/873"⟩, ⟨937, "DU/2003/873"⟩, ⟨938, "DU/2018/2192"⟩, ⟨939, "DU/2018/2192"⟩, ⟨957, "DU/2011/1092"⟩, ⟨964, "DU/2003/873"⟩, ⟨965, "DU/2011/1092"⟩, ⟨978, "DU/1991/350"⟩, ⟨979, "DU/1992/254"⟩, ⟨982, "DU/1997/776"⟩, ⟨990, "DU/2004/535"⟩, ⟨993, "DU/2004/880"⟩, ⟨994, "DU/2004/2135"⟩, ⟨1000, "DU/2006/1635"⟩, ⟨1001, "DU/2009/1240"⟩, ⟨1002, "DU/2018/2192"⟩, ⟨1007, "DU/2019/2019"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2026_1556

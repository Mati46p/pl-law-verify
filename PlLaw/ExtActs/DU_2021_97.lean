import PlLaw.Ext

/-! DU/2021/97: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_97
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1991/179" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2003/1176" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2005/1485" => .obowiazujacy
  | "DU/2006/1043" => .obowiazujacy
  | "DU/2006/1225" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2009/419" => .obowiazujacy
  | "DU/2010/1131" => .obowiazujacy
  | "DU/2010/523" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2016/65" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/53" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2024/1897" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨11, "DU/2006/1043"⟩, ⟨12, "DU/2013/1650"⟩, ⟨13, "DU/2013/1650"⟩, ⟨15, "DU/2013/1650"⟩, ⟨16, "DU/2013/1650"⟩, ⟨17, "DU/2003/1176"⟩, ⟨19, "DU/2013/1650"⟩, ⟨23, "DU/1991/179"⟩, ⟨26, "DU/2001/1381"⟩, ⟨33, "DU/2004/2135"⟩, ⟨40, "DU/2006/1225"⟩, ⟨78, "DU/2004/2135"⟩, ⟨88, "DU/2018/1668"⟩, ⟨117, "DU/2016/65"⟩, ⟨126, "DU/1960/168"⟩, ⟨175, "DU/1974/141"⟩, ⟨183, "DU/2001/1198"⟩, ⟨198, "DU/1960/168"⟩, ⟨208, "DU/1960/168"⟩, ⟨209, "DU/1983/173"⟩, ⟨238, "DU/1991/179"⟩, ⟨291, "DU/2010/1131"⟩, ⟨300, "DU/2019/53"⟩, ⟨300, "DU/2023/1234"⟩, ⟨310, "DU/2002/1679"⟩, ⟨311, "DU/2016/65"⟩, ⟨340, "DU/1991/179"⟩, ⟨345, "DU/1960/168"⟩, ⟨346, "DU/1991/179"⟩, ⟨354, "DU/2005/1485"⟩, ⟨360, "DU/2008/1570"⟩, ⟨361, "DU/2009/417"⟩, ⟨365, "DU/1997/553"⟩, ⟨368, "DU/1974/141"⟩, ⟨369, "DU/1964/93"⟩, ⟨370, "DU/2003/873"⟩, ⟨371, "DU/2018/646"⟩, ⟨372, "DU/2000/1037"⟩, ⟨373, "DU/2022/655"⟩, ⟨373, "DU/2010/523"⟩, ⟨382, "DU/2004/2135"⟩, ⟨403, "DU/1991/179"⟩, ⟨407, "DU/2013/1650"⟩, ⟨431, "DU/2011/657"⟩, ⟨494, "DU/1974/141"⟩, ⟨573, "DU/1960/168"⟩, ⟨590, "DU/2018/1668"⟩, ⟨640, "DU/1999/636"⟩, ⟨642, "DU/1974/141"⟩, ⟨645, "DU/1974/141"⟩, ⟨704, "DU/1960/168"⟩, ⟨721, "DU/1960/168"⟩, ⟨722, "DU/1960/168"⟩, ⟨729, "DU/1960/168"⟩, ⟨732, "DU/1960/168"⟩, ⟨773, "DU/1974/141"⟩, ⟨812, "DU/2001/1198"⟩, ⟨823, "DU/1960/168"⟩, ⟨834, "DU/1983/173"⟩, ⟨843, "DU/1960/168"⟩, ⟨951, "DU/2009/419"⟩, ⟨1038, "DU/2001/1381"⟩, ⟨1046, "DU/2023/1234"⟩, ⟨1049, "DU/2024/1897"⟩, ⟨1050, "DU/2001/1381"⟩, ⟨1051, "DU/1991/179"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_97

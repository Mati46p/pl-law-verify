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
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨11, "DU/2006/1043"⟩, ⟨12, "DU/2013/1650"⟩, ⟨13, "DU/2013/1650"⟩, ⟨15, "DU/2013/1650"⟩, ⟨16, "DU/2013/1650"⟩, ⟨17, "DU/2003/1176"⟩, ⟨19, "DU/2013/1650"⟩, ⟨23, "DU/1991/179"⟩, ⟨26, "DU/2001/1381"⟩, ⟨33, "DU/2004/2135"⟩, ⟨40, "DU/2006/1225"⟩, ⟨76, "DU/2004/2135"⟩, ⟨86, "DU/2018/1668"⟩, ⟨113, "DU/2016/65"⟩, ⟨122, "DU/1960/168"⟩, ⟨144, "DU/1960/168"⟩, ⟨170, "DU/1974/141"⟩, ⟨178, "DU/2001/1198"⟩, ⟨193, "DU/1960/168"⟩, ⟨203, "DU/1960/168"⟩, ⟨204, "DU/1983/173"⟩, ⟨231, "DU/1991/179"⟩, ⟨283, "DU/2010/1131"⟩, ⟨293, "DU/2019/53"⟩, ⟨294, "DU/2023/1234"⟩, ⟨295, "DU/2023/1234"⟩, ⟨305, "DU/2002/1679"⟩, ⟨306, "DU/2016/65"⟩, ⟨334, "DU/1991/179"⟩, ⟨339, "DU/1960/168"⟩, ⟨340, "DU/1991/179"⟩, ⟨348, "DU/2005/1485"⟩, ⟨354, "DU/2008/1570"⟩, ⟨355, "DU/2009/417"⟩, ⟨359, "DU/1997/553"⟩, ⟨362, "DU/1974/141"⟩, ⟨363, "DU/1964/93"⟩, ⟨364, "DU/2003/873"⟩, ⟨365, "DU/2018/646"⟩, ⟨366, "DU/2000/1037"⟩, ⟨367, "DU/2022/655"⟩, ⟨367, "DU/2010/523"⟩, ⟨376, "DU/2004/2135"⟩, ⟨397, "DU/1991/179"⟩, ⟨401, "DU/2013/1650"⟩, ⟨425, "DU/2011/657"⟩, ⟨488, "DU/1974/141"⟩, ⟨567, "DU/1960/168"⟩, ⟨584, "DU/2018/1668"⟩, ⟨633, "DU/1999/636"⟩, ⟨635, "DU/1974/141"⟩, ⟨638, "DU/1974/141"⟩, ⟨699, "DU/1960/168"⟩, ⟨716, "DU/1960/168"⟩, ⟨717, "DU/1960/168"⟩, ⟨724, "DU/1960/168"⟩, ⟨727, "DU/1960/168"⟩, ⟨768, "DU/1974/141"⟩, ⟨807, "DU/2001/1198"⟩, ⟨818, "DU/1960/168"⟩, ⟨829, "DU/1983/173"⟩, ⟨838, "DU/1960/168"⟩, ⟨945, "DU/2009/419"⟩, ⟨1034, "DU/2001/1381"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_97

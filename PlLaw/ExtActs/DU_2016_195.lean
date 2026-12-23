import PlLaw.Ext

/-! DU/2016/195: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_195
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2002/1673" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2003/1176" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2005/1365" => .uchylony
  | "DU/2005/565" => .obowiazujacy
  | "DU/2007/1378" => .obowiazujacy
  | "DU/2009/1052" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2011/235" => .obowiazujacy
  | "DU/2011/814" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2015/1359" => .obowiazujacy
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/1818" => .obowiazujacy
  | "DU/2024/858" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨7, "DU/2013/1650"⟩, ⟨8, "DU/2003/1176"⟩, ⟨8, "DU/2010/1427"⟩, ⟨11, "DU/2013/1650"⟩, ⟨12, "DU/2013/1650"⟩, ⟨15, "DU/2013/1650"⟩, ⟨16, "DU/2013/1650"⟩, ⟨18, "DU/1997/776"⟩, ⟨19, "DU/2004/2135"⟩, ⟨23, "DU/2017/59"⟩, ⟨23, "DU/2011/814"⟩, ⟨23, "DU/2009/1052"⟩, ⟨24, "DU/2009/1052"⟩, ⟨39, "DU/1998/887"⟩, ⟨39, "DU/2011/235"⟩, ⟨40, "DU/1998/887"⟩, ⟨41, "DU/1998/887"⟩, ⟨42, "DU/2018/646"⟩, ⟨42, "DU/1998/887"⟩, ⟨43, "DU/1999/636"⟩, ⟨43, "DU/2002/1673"⟩, ⟨44, "DU/2004/2135"⟩, ⟨45, "DU/1991/24"⟩, ⟨46, "DU/1998/887"⟩, ⟨54, "DU/2002/1679"⟩, ⟨57, "DU/2003/1176"⟩, ⟨58, "DU/2003/1176"⟩, ⟨81, "DU/2011/887"⟩, ⟨150, "DU/2011/1175"⟩, ⟨166, "DU/2011/887"⟩, ⟨167, "DU/2013/1650"⟩, ⟨181, "DU/2016/1579"⟩, ⟨189, "DU/2005/565"⟩, ⟨214, "DU/2003/2255"⟩, ⟨221, "DU/2010/1427"⟩, ⟨229, "DU/2011/814"⟩, ⟨248, "DU/2003/2255"⟩, ⟨249, "DU/2007/1378"⟩, ⟨260, "DU/2010/1427"⟩, ⟨275, "DU/2011/1175"⟩, ⟨286, "DU/2019/1818"⟩, ⟨286, "DU/2004/593"⟩, ⟨287, "DU/2019/1818"⟩, ⟨290, "DU/2011/1175"⟩, ⟨292, "DU/2011/1175"⟩, ⟨320, "DU/2011/887"⟩, ⟨338, "DU/2010/1427"⟩, ⟨367, "DU/2004/593"⟩, ⟨374, "DU/2011/814"⟩, ⟨384, "DU/2011/1175"⟩, ⟨406, "DU/2024/858"⟩, ⟨409, "DU/1998/887"⟩, ⟨422, "DU/1960/168"⟩, ⟨423, "DU/1960/168"⟩, ⟨424, "DU/2002/1270"⟩, ⟨431, "DU/2009/1240"⟩, ⟨439, "DU/2009/1240"⟩, ⟨465, "DU/2011/887"⟩, ⟨466, "DU/2011/887"⟩, ⟨468, "DU/2015/1359"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨482, "DU/2005/1365"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_195

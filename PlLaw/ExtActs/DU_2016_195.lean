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
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/1818" => .obowiazujacy
  | "DU/2024/858" => .obowiazujacy
  | "DU/2025/619" => .obowiazujacy
  | "DU/2026/203" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨6, "DU/2013/1650"⟩, ⟨6, "DU/2003/1176"⟩, ⟨6, "DU/2010/1427"⟩, ⟨9, "DU/2013/1650"⟩, ⟨10, "DU/2013/1650"⟩, ⟨13, "DU/2013/1650"⟩, ⟨14, "DU/2013/1650"⟩, ⟨15, "DU/1997/776"⟩, ⟨15, "DU/2004/2135"⟩, ⟨15, "DU/2017/59"⟩, ⟨15, "DU/2011/814"⟩, ⟨15, "DU/2009/1052"⟩, ⟨25, "DU/1998/887"⟩, ⟨25, "DU/2011/235"⟩, ⟨26, "DU/1998/887"⟩, ⟨27, "DU/1998/887"⟩, ⟨28, "DU/2018/646"⟩, ⟨28, "DU/1998/887"⟩, ⟨29, "DU/1999/636"⟩, ⟨29, "DU/2002/1673"⟩, ⟨30, "DU/2004/2135"⟩, ⟨31, "DU/1991/24"⟩, ⟨32, "DU/1998/887"⟩, ⟨39, "DU/2002/1679"⟩, ⟨41, "DU/2003/1176"⟩, ⟨62, "DU/2011/887"⟩, ⟨126, "DU/2011/1175"⟩, ⟨141, "DU/2011/887"⟩, ⟨141, "DU/2013/1650"⟩, ⟨153, "DU/2016/1579"⟩, ⟨161, "DU/2005/565"⟩, ⟨186, "DU/2003/2255"⟩, ⟨192, "DU/2010/1427"⟩, ⟨197, "DU/2011/814"⟩, ⟨214, "DU/2003/2255"⟩, ⟨226, "DU/2010/1427"⟩, ⟨241, "DU/2011/1175"⟩, ⟨252, "DU/2019/1818"⟩, ⟨252, "DU/2004/593"⟩, ⟨253, "DU/2019/1818"⟩, ⟨256, "DU/2011/1175"⟩, ⟨258, "DU/2011/1175"⟩, ⟨285, "DU/2011/887"⟩, ⟨300, "DU/2010/1427"⟩, ⟨328, "DU/2004/593"⟩, ⟨334, "DU/2011/814"⟩, ⟨338, "DU/2011/1175"⟩, ⟨361, "DU/2024/858"⟩, ⟨363, "DU/1998/887"⟩, ⟨376, "DU/1960/168"⟩, ⟨377, "DU/1960/168"⟩, ⟨378, "DU/2002/1270"⟩, ⟨385, "DU/2009/1240"⟩, ⟨392, "DU/2009/1240"⟩, ⟨401, "DU/2011/887"⟩, ⟨421, "DU/2025/619"⟩, ⟨422, "DU/2026/203"⟩, ⟨448, "DU/2003/2255"⟩, ⟨449, "DU/2007/1378"⟩, ⟨450, "DU/2004/593"⟩, ⟨451, "DU/2011/887"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨416, "DU/2005/1365"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_195

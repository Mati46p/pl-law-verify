import PlLaw.Ext

/-! DU/2024/858: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2024_858
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1996/32" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2002/1673" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2003/1176" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2011/235" => .obowiazujacy
  | "DU/2011/814" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2014/1863" => .obowiazujacy
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2016/195" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/1818" => .obowiazujacy
  | "DU/2021/2270" => .uchylony
  | "DU/2022/2687" => .obowiazujacy
  | "DU/2022/2754" => .obowiazujacy
  | "DU/2022/583" => .obowiazujacy
  | "DU/2023/1429" => .obowiazujacy
  | "DU/2024/858" => .obowiazujacy
  | "DU/2025/1083" => .obowiazujacy
  | "DU/2025/619" => .obowiazujacy
  | "DU/2026/203" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1966/151"⟩, ⟨2, "DU/2011/235"⟩, ⟨3, "DU/2023/1429"⟩, ⟨3, "DU/2024/858"⟩, ⟨5, "DU/2011/235"⟩, ⟨6, "DU/2022/2687"⟩, ⟨6, "DU/2024/858"⟩, ⟨7, "DU/1991/350"⟩, ⟨10, "DU/1996/32"⟩, ⟨11, "DU/1997/776"⟩, ⟨12, "DU/1998/1118"⟩, ⟨15, "DU/2003/2255"⟩, ⟨16, "DU/2004/593"⟩, ⟨27, "DU/2004/2135"⟩, ⟨27, "DU/2016/195"⟩, ⟨27, "DU/2023/1429"⟩, ⟨28, "DU/2009/1240"⟩, ⟨33, "DU/2011/235"⟩, ⟨47, "DU/2003/873"⟩, ⟨51, "DU/2009/1240"⟩, ⟨57, "DU/2011/814"⟩, ⟨58, "DU/2011/887"⟩, ⟨71, "DU/2014/1863"⟩, ⟨72, "DU/2016/195"⟩, ⟨75, "DU/2022/583"⟩, ⟨78, "DU/2024/858"⟩, ⟨91, "DU/2022/2754"⟩, ⟨93, "DU/2025/619"⟩, ⟨95, "DU/2025/1083"⟩, ⟨97, "DU/2026/203"⟩, ⟨97, "DU/2024/858"⟩, ⟨107, "DU/2003/1176"⟩, ⟨108, "DU/2003/1176"⟩, ⟨110, "DU/2011/235"⟩, ⟨114, "DU/2003/873"⟩, ⟨120, "DU/1998/887"⟩, ⟨121, "DU/1999/636"⟩, ⟨121, "DU/2002/1673"⟩, ⟨121, "DU/1974/141"⟩, ⟨122, "DU/2004/2135"⟩, ⟨123, "DU/1991/24"⟩, ⟨124, "DU/2002/1679"⟩, ⟨131, "DU/2013/1650"⟩, ⟨134, "DU/2013/1650"⟩, ⟨135, "DU/2013/1650"⟩, ⟨138, "DU/2013/1650"⟩, ⟨140, "DU/2013/1650"⟩, ⟨148, "DU/2011/887"⟩, ⟨153, "DU/1998/887"⟩, ⟨156, "DU/2018/646"⟩, ⟨157, "DU/1991/24"⟩, ⟨177, "DU/2003/1176"⟩, ⟨177, "DU/2010/1427"⟩, ⟨180, "DU/2011/235"⟩, ⟨189, "DU/2011/1175"⟩, ⟨200, "DU/2013/1650"⟩, ⟨203, "DU/2013/1650"⟩, ⟨204, "DU/2013/1650"⟩, ⟨207, "DU/2013/1650"⟩, ⟨209, "DU/2013/1650"⟩, ⟨263, "DU/2011/1175"⟩, ⟨276, "DU/2013/1650"⟩, ⟨304, "DU/2011/1175"⟩, ⟨316, "DU/2013/1650"⟩, ⟨335, "DU/2016/1579"⟩, ⟨356, "DU/2003/2255"⟩, ⟨359, "DU/2010/1427"⟩, ⟨370, "DU/2019/1818"⟩, ⟨370, "DU/2004/593"⟩, ⟨371, "DU/2019/1818"⟩, ⟨373, "DU/2011/1175"⟩, ⟨375, "DU/2011/1175"⟩, ⟨403, "DU/1997/776"⟩, ⟨420, "DU/2010/1427"⟩, ⟨422, "DU/1997/776"⟩, ⟨426, "DU/2011/887"⟩, ⟨448, "DU/2010/1427"⟩, ⟨452, "DU/2011/1175"⟩, ⟨455, "DU/2004/593"⟩, ⟨498, "DU/1998/887"⟩, ⟨504, "DU/1960/168"⟩, ⟨505, "DU/1960/168"⟩, ⟨506, "DU/2002/1270"⟩, ⟨507, "DU/2002/1270"⟩, ⟨548, "DU/2006/1658"⟩, ⟨576, "DU/2026/203"⟩, ⟨576, "DU/2025/1083"⟩, ⟨577, "DU/2025/619"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨2, "DU/2021/2270"⟩, ⟨5, "DU/2021/2270"⟩, ⟨22, "DU/2004/1001"⟩, ⟨571, "DU/2021/2270"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_858

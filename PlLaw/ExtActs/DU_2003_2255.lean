import PlLaw.Ext

/-! DU/2003/2255: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_2255
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/59" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1974/157" => .uchylony
  | "DU/1982/19" => .obowiazujacy
  | "DU/1984/268" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2003/1176" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2007/1378" => .obowiazujacy
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2010/857" => .obowiazujacy
  | "DU/2011/1092" => .obowiazujacy
  | "DU/2011/814" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2014/567" => .obowiazujacy
  | "DU/2015/693" => .obowiazujacy
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2016/195" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2019/1818" => .obowiazujacy
  | "DU/2019/303" => .obowiazujacy
  | "DU/2023/658" => .obowiazujacy
  | "DU/2025/1158" => .obowiazujacy
  | "DU/2025/620" => .obowiazujacy
  | "DU/2026/203" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨7, "DU/2013/1650"⟩, ⟨7, "DU/2003/1176"⟩, ⟨7, "DU/2010/1427"⟩, ⟨10, "DU/2013/1650"⟩, ⟨11, "DU/2013/1650"⟩, ⟨14, "DU/2013/1650"⟩, ⟨16, "DU/2013/1650"⟩, ⟨28, "DU/1991/350"⟩, ⟨40, "DU/1974/141"⟩, ⟨45, "DU/2018/1668"⟩, ⟨45, "DU/2010/857"⟩, ⟨48, "DU/1982/19"⟩, ⟨58, "DU/1991/425"⟩, ⟨58, "DU/2018/1668"⟩, ⟨59, "DU/1991/350"⟩, ⟨60, "DU/2015/693"⟩, ⟨64, "DU/1991/350"⟩, ⟨65, "DU/1991/350"⟩, ⟨66, "DU/1991/350"⟩, ⟨67, "DU/1991/350"⟩, ⟨81, "DU/2003/1176"⟩, ⟨84, "DU/2014/567"⟩, ⟨105, "DU/2019/303"⟩, ⟨105, "DU/2023/658"⟩, ⟨107, "DU/1991/24"⟩, ⟨107, "DU/1998/887"⟩, ⟨113, "DU/2018/1668"⟩, ⟨118, "DU/2019/303"⟩, ⟨120, "DU/1991/24"⟩, ⟨125, "DU/2018/1668"⟩, ⟨156, "DU/1984/268"⟩, ⟨292, "DU/1964/59"⟩, ⟨305, "DU/2002/1679"⟩, ⟨312, "DU/2014/567"⟩, ⟨316, "DU/2014/567"⟩, ⟨318, "DU/2019/1818"⟩, ⟨327, "DU/1974/141"⟩, ⟨354, "DU/2025/620"⟩, ⟨360, "DU/1974/141"⟩, ⟨363, "DU/2014/567"⟩, ⟨383, "DU/2019/1818"⟩, ⟨384, "DU/2019/1818"⟩, ⟨413, "DU/2011/1092"⟩, ⟨415, "DU/1964/59"⟩, ⟨433, "DU/1991/350"⟩, ⟨438, "DU/2011/887"⟩, ⟨443, "DU/2019/1818"⟩, ⟨443, "DU/2004/593"⟩, ⟨444, "DU/2019/1818"⟩, ⟨446, "DU/2019/1818"⟩, ⟨470, "DU/2005/565"⟩, ⟨473, "DU/2005/565"⟩, ⟨474, "DU/2016/1579"⟩, ⟨482, "DU/2010/1427"⟩, ⟨487, "DU/2011/814"⟩, ⟨499, "DU/2007/1378"⟩, ⟨503, "DU/2016/195"⟩, ⟨512, "DU/2010/1427"⟩, ⟨542, "DU/1991/350"⟩, ⟨555, "DU/1997/776"⟩, ⟨557, "DU/1997/776"⟩, ⟨574, "DU/1997/776"⟩, ⟨590, "DU/2010/1427"⟩, ⟨621, "DU/2014/567"⟩, ⟨658, "DU/2014/567"⟩, ⟨675, "DU/1960/168"⟩, ⟨676, "DU/1960/168"⟩, ⟨757, "DU/1964/296"⟩, ⟨758, "DU/1960/168"⟩, ⟨766, "DU/1997/776"⟩, ⟨768, "DU/1997/776"⟩, ⟨809, "DU/1964/296"⟩, ⟨826, "DU/2026/203"⟩, ⟨836, "DU/2025/1158"⟩, ⟨844, "DU/2003/2255"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨778, "DU/1974/157"⟩, ⟨822, "DU/1974/157"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_2255

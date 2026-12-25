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
  | "DU/2025/620" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨7, "DU/2013/1650"⟩, ⟨8, "DU/2003/1176"⟩, ⟨8, "DU/2010/1427"⟩, ⟨11, "DU/2013/1650"⟩, ⟨12, "DU/2013/1650"⟩, ⟨15, "DU/2013/1650"⟩, ⟨17, "DU/2013/1650"⟩, ⟨29, "DU/1991/350"⟩, ⟨41, "DU/1974/141"⟩, ⟨46, "DU/2018/1668"⟩, ⟨46, "DU/2010/857"⟩, ⟨49, "DU/1982/19"⟩, ⟨59, "DU/1991/425"⟩, ⟨59, "DU/2018/1668"⟩, ⟨60, "DU/1991/350"⟩, ⟨61, "DU/2015/693"⟩, ⟨65, "DU/1991/350"⟩, ⟨66, "DU/1991/350"⟩, ⟨67, "DU/1991/350"⟩, ⟨68, "DU/1991/350"⟩, ⟨83, "DU/2003/1176"⟩, ⟨84, "DU/2003/1176"⟩, ⟨87, "DU/2014/567"⟩, ⟨108, "DU/2019/303"⟩, ⟨108, "DU/2023/658"⟩, ⟨110, "DU/1991/24"⟩, ⟨110, "DU/1998/887"⟩, ⟨116, "DU/2018/1668"⟩, ⟨121, "DU/2019/303"⟩, ⟨123, "DU/1991/24"⟩, ⟨128, "DU/2018/1668"⟩, ⟨159, "DU/1984/268"⟩, ⟨296, "DU/1964/59"⟩, ⟨308, "DU/2002/1679"⟩, ⟨315, "DU/2014/567"⟩, ⟨319, "DU/2014/567"⟩, ⟨321, "DU/2019/1818"⟩, ⟨330, "DU/1974/141"⟩, ⟨357, "DU/2025/620"⟩, ⟨363, "DU/1974/141"⟩, ⟨366, "DU/2014/567"⟩, ⟨386, "DU/2019/1818"⟩, ⟨387, "DU/2019/1818"⟩, ⟨416, "DU/2011/1092"⟩, ⟨418, "DU/1964/59"⟩, ⟨436, "DU/1991/350"⟩, ⟨442, "DU/2011/887"⟩, ⟨448, "DU/2019/1818"⟩, ⟨448, "DU/2004/593"⟩, ⟨449, "DU/2019/1818"⟩, ⟨451, "DU/2019/1818"⟩, ⟨473, "DU/2005/565"⟩, ⟨475, "DU/2005/565"⟩, ⟨476, "DU/2016/1579"⟩, ⟨485, "DU/2010/1427"⟩, ⟨490, "DU/2011/814"⟩, ⟨507, "DU/2007/1378"⟩, ⟨511, "DU/2016/195"⟩, ⟨520, "DU/2010/1427"⟩, ⟨550, "DU/1991/350"⟩, ⟨563, "DU/1997/776"⟩, ⟨565, "DU/1997/776"⟩, ⟨582, "DU/1997/776"⟩, ⟨602, "DU/2010/1427"⟩, ⟨633, "DU/2014/567"⟩, ⟨675, "DU/2014/567"⟩, ⟨692, "DU/1960/168"⟩, ⟨693, "DU/1960/168"⟩, ⟨788, "DU/1964/296"⟩, ⟨789, "DU/1960/168"⟩, ⟨797, "DU/1997/776"⟩, ⟨799, "DU/1997/776"⟩, ⟨840, "DU/1964/296"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨809, "DU/1974/157"⟩, ⟨853, "DU/1974/157"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_2255

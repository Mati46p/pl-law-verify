import PlLaw.Ext

/-! DU/2018/2245: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_2245
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1967/220" => .uchylony
  | "DU/1974/141" => .obowiazujacy
  | "DU/1980/18" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1989/92" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1991/234" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/83" => .obowiazujacy
  | "DU/1997/593" => .obowiazujacy
  | "DU/1997/724" => .obowiazujacy
  | "DU/1997/740" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2002/1674" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/1936" => .obowiazujacy
  | "DU/2003/1966" => .uchylony
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/1800" => .uchylony
  | "DU/2004/593" => .obowiazujacy
  | "DU/2006/1225" => .obowiazujacy
  | "DU/2009/1052" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/523" => .obowiazujacy
  | "DU/2011/1368" => .obowiazujacy
  | "DU/2011/151" => .obowiazujacy
  | "DU/2011/814" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2015/1569" => .obowiazujacy
  | "DU/2015/222" => .obowiazujacy
  | "DU/2015/266" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2016/64" => .obowiazujacy
  | "DU/2017/1051" => .obowiazujacy
  | "DU/2017/2203" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2017/60" => .obowiazujacy
  | "DU/2017/819" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/2245" => .obowiazujacy
  | "DU/2019/761" => .obowiazujacy
  | "DU/2022/1116" => .obowiazujacy
  | "DU/2024/1933" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2017/59"⟩, ⟨267, "DU/1991/425"⟩, ⟨519, "DU/1974/141"⟩, ⟨527, "DU/1980/18"⟩, ⟨528, "DU/1982/19"⟩, ⟨576, "DU/1989/92"⟩, ⟨577, "DU/1990/179"⟩, ⟨578, "DU/1991/350"⟩, ⟨579, "DU/2009/1052"⟩, ⟨579, "DU/2017/59"⟩, ⟨589, "DU/1992/86"⟩, ⟨590, "DU/2009/1052"⟩, ⟨590, "DU/2017/59"⟩, ⟨597, "DU/1994/83"⟩, ⟨598, "DU/1994/414"⟩, ⟨599, "DU/1997/593"⟩, ⟨600, "DU/1997/724"⟩, ⟨601, "DU/1997/740"⟩, ⟨602, "DU/1998/1118"⟩, ⟨603, "DU/2001/1371"⟩, ⟨606, "DU/2002/676"⟩, ⟨607, "DU/2002/1674"⟩, ⟨608, "DU/2003/789"⟩, ⟨612, "DU/2003/1568"⟩, ⟨613, "DU/2003/1936"⟩, ⟨617, "DU/2004/593"⟩, ⟨644, "DU/2006/1225"⟩, ⟨645, "DU/2009/1240"⟩, ⟨646, "DU/2010/523"⟩, ⟨647, "DU/2011/151"⟩, ⟨678, "DU/2011/814"⟩, ⟨730, "DU/2011/981"⟩, ⟨735, "DU/2011/887"⟩, ⟨738, "DU/2011/1368"⟩, ⟨739, "DU/2015/222"⟩, ⟨740, "DU/2015/266"⟩, ⟨741, "DU/2015/478"⟩, ⟨742, "DU/2015/1569"⟩, ⟨750, "DU/2016/64"⟩, ⟨781, "DU/2016/1947"⟩, ⟨782, "DU/2017/60"⟩, ⟨790, "DU/2018/2245"⟩, ⟨791, "DU/2018/2245"⟩, ⟨813, "DU/2017/819"⟩, ⟨816, "DU/2017/1051"⟩, ⟨817, "DU/2017/2203"⟩, ⟨914, "DU/2018/138"⟩, ⟨915, "DU/2018/1668"⟩, ⟨982, "DU/2009/1240"⟩, ⟨989, "DU/1991/234"⟩, ⟨1251, "DU/1960/168"⟩, ⟨1288, "DU/2024/1933"⟩, ⟨1291, "DU/2019/761"⟩, ⟨1291, "DU/2022/1116"⟩, ⟨1291, "DU/2024/1933"⟩, ⟨1298, "DU/2024/1933"⟩, ⟨1331, "DU/1974/141"⟩, ⟨1332, "DU/1974/141"⟩, ⟨1349, "DU/2024/1933"⟩, ⟨1361, "DU/2024/1933"⟩, ⟨1362, "DU/2024/1933"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨518, "DU/1967/220"⟩, ⟨614, "DU/2003/1966"⟩, ⟨618, "DU/2004/1001"⟩, ⟨641, "DU/2004/1800"⟩, ⟨1306, "DU/2004/1001"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_2245

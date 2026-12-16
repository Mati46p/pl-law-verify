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
def okRefs : List ExtRef := [⟨0, "DU/2017/59"⟩, ⟨184, "DU/1974/141"⟩, ⟨196, "DU/2016/64"⟩, ⟨227, "DU/2011/151"⟩, ⟨283, "DU/1991/425"⟩, ⟨541, "DU/1974/141"⟩, ⟨549, "DU/1980/18"⟩, ⟨550, "DU/1982/19"⟩, ⟨559, "DU/2017/59"⟩, ⟨582, "DU/2017/59"⟩, ⟨590, "DU/1989/92"⟩, ⟨590, "DU/2017/59"⟩, ⟨591, "DU/1990/179"⟩, ⟨592, "DU/1991/350"⟩, ⟨593, "DU/2009/1052"⟩, ⟨593, "DU/2017/59"⟩, ⟨602, "DU/2009/1052"⟩, ⟨603, "DU/1992/86"⟩, ⟨604, "DU/2009/1052"⟩, ⟨604, "DU/2017/59"⟩, ⟨611, "DU/1994/83"⟩, ⟨612, "DU/1994/414"⟩, ⟨613, "DU/1997/593"⟩, ⟨614, "DU/1997/724"⟩, ⟨615, "DU/1997/740"⟩, ⟨616, "DU/1998/1118"⟩, ⟨616, "DU/2017/59"⟩, ⟨617, "DU/2001/1371"⟩, ⟨618, "DU/2017/59"⟩, ⟨618, "DU/2011/151"⟩, ⟨620, "DU/2002/676"⟩, ⟨621, "DU/2002/1674"⟩, ⟨622, "DU/2003/789"⟩, ⟨626, "DU/2003/1568"⟩, ⟨627, "DU/2003/1936"⟩, ⟨631, "DU/2004/593"⟩, ⟨639, "DU/2017/59"⟩, ⟨655, "DU/1991/425"⟩, ⟨659, "DU/2006/1225"⟩, ⟨660, "DU/2009/1240"⟩, ⟨661, "DU/2010/523"⟩, ⟨662, "DU/2011/151"⟩, ⟨680, "DU/1974/141"⟩, ⟨690, "DU/2017/59"⟩, ⟨693, "DU/2011/814"⟩, ⟨746, "DU/2011/981"⟩, ⟨751, "DU/2011/887"⟩, ⟨754, "DU/2011/1368"⟩, ⟨755, "DU/2015/222"⟩, ⟨756, "DU/2015/266"⟩, ⟨757, "DU/2015/478"⟩, ⟨758, "DU/2015/1569"⟩, ⟨767, "DU/2016/64"⟩, ⟨797, "DU/2017/59"⟩, ⟨798, "DU/2016/1947"⟩, ⟨799, "DU/2017/60"⟩, ⟨807, "DU/2018/2245"⟩, ⟨808, "DU/2018/2245"⟩, ⟨830, "DU/2017/819"⟩, ⟨833, "DU/2017/1051"⟩, ⟨834, "DU/2017/2203"⟩, ⟨897, "DU/1974/141"⟩, ⟨915, "DU/2009/1240"⟩, ⟨936, "DU/2018/138"⟩, ⟨937, "DU/2018/1668"⟩, ⟨1000, "DU/2009/1240"⟩, ⟨1007, "DU/1991/234"⟩, ⟨1253, "DU/1960/168"⟩, ⟨1290, "DU/2024/1933"⟩, ⟨1293, "DU/2019/761"⟩, ⟨1293, "DU/2022/1116"⟩, ⟨1293, "DU/2024/1933"⟩, ⟨1299, "DU/2024/1933"⟩, ⟨1326, "DU/1974/141"⟩, ⟨1327, "DU/1974/141"⟩, ⟨1345, "DU/2024/1933"⟩, ⟨1357, "DU/2024/1933"⟩, ⟨1358, "DU/2024/1933"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨255, "DU/2004/1001"⟩, ⟨540, "DU/1967/220"⟩, ⟨628, "DU/2003/1966"⟩, ⟨632, "DU/2004/1001"⟩, ⟨656, "DU/2004/1800"⟩, ⟨1308, "DU/2004/1001"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_2245

import PlLaw.Ext

/-! DU/2019/1818: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1818
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1991/493" => .obowiazujacy
  | "DU/1994/535" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2003/1143" => .obowiazujacy
  | "DU/2003/1268" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/177" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2005/1485" => .obowiazujacy
  | "DU/2005/1493" => .obowiazujacy
  | "DU/2007/1378" => .obowiazujacy
  | "DU/2010/857" => .obowiazujacy
  | "DU/2011/235" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2014/1863" => .obowiazujacy
  | "DU/2014/567" => .obowiazujacy
  | "DU/2015/1777" => .obowiazujacy
  | "DU/2015/1916" => .obowiazujacy
  | "DU/2016/1860" => .obowiazujacy
  | "DU/2016/195" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2019/1818" => .obowiazujacy
  | "DU/2019/2020" => .obowiazujacy
  | "DU/2025/620" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1982/230"⟩, ⟨1, "DU/1991/350"⟩, ⟨1, "DU/2019/1818"⟩, ⟨2, "DU/1991/425"⟩, ⟨3, "DU/1997/602"⟩, ⟨4, "DU/1997/776"⟩, ⟨4, "DU/2019/1818"⟩, ⟨5, "DU/1997/926"⟩, ⟨6, "DU/1998/887"⟩, ⟨14, "DU/2001/1381"⟩, ⟨14, "DU/2019/1818"⟩, ⟨14, "DU/2004/2135"⟩, ⟨14, "DU/2004/593"⟩, ⟨15, "DU/2003/1143"⟩, ⟨21, "DU/2003/1268"⟩, ⟨22, "DU/2003/2255"⟩, ⟨33, "DU/2004/535"⟩, ⟨34, "DU/2004/593"⟩, ⟨49, "DU/2019/1818"⟩, ⟨75, "DU/2019/1818"⟩, ⟨93, "DU/2004/2135"⟩, ⟨104, "DU/2005/1485"⟩, ⟨105, "DU/2005/1493"⟩, ⟨106, "DU/2007/1378"⟩, ⟨111, "DU/2011/887"⟩, ⟨127, "DU/2014/567"⟩, ⟨130, "DU/2016/195"⟩, ⟨136, "DU/2016/1860"⟩, ⟨137, "DU/2017/59"⟩, ⟨138, "DU/2018/1668"⟩, ⟨139, "DU/2025/620"⟩, ⟨139, "DU/2019/1818"⟩, ⟨162, "DU/2011/887"⟩, ⟨163, "DU/2005/1493"⟩, ⟨164, "DU/2004/593"⟩, ⟨165, "DU/2004/2135"⟩, ⟨166, "DU/1994/535"⟩, ⟨167, "DU/2015/1916"⟩, ⟨168, "DU/1982/230"⟩, ⟨169, "DU/2005/1485"⟩, ⟨170, "DU/1997/776"⟩, ⟨171, "DU/2017/59"⟩, ⟨171, "DU/2025/620"⟩, ⟨172, "DU/2003/1143"⟩, ⟨173, "DU/1991/493"⟩, ⟨174, "DU/2010/857"⟩, ⟨175, "DU/2015/1777"⟩, ⟨176, "DU/2011/235"⟩, ⟨177, "DU/2014/1863"⟩, ⟨226, "DU/2003/873"⟩, ⟨228, "DU/2011/654"⟩, ⟨244, "DU/1974/141"⟩, ⟨245, "DU/1974/141"⟩, ⟨269, "DU/2003/873"⟩, ⟨278, "DU/2003/873"⟩, ⟨284, "DU/2004/593"⟩, ⟨303, "DU/2003/873"⟩, ⟨317, "DU/2004/593"⟩, ⟨342, "DU/2004/593"⟩, ⟨344, "DU/2004/593"⟩, ⟨346, "DU/2004/593"⟩, ⟨348, "DU/2004/593"⟩, ⟨360, "DU/2003/873"⟩, ⟨382, "DU/2004/593"⟩, ⟨450, "DU/1960/168"⟩, ⟨483, "DU/2025/620"⟩, ⟨484, "DU/2019/2020"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨76, "DU/2004/1001"⟩, ⟨227, "DU/2004/177"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1818

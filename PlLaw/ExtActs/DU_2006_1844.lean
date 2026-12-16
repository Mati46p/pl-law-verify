import PlLaw.Ext

/-! DU/2006/1844: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_1844
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/95" => .obowiazujacy
  | "DU/1994/83" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/2001/733" => .obowiazujacy
  | "DU/2001/734" => .obowiazujacy
  | "DU/2002/1922" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2008/1459" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2014/1200" => .obowiazujacy
  | "DU/2015/1705" => .uchylony
  | "DU/2015/1777" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2016/1860" => .obowiazujacy
  | "DU/2018/1540" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2021/11" => .obowiazujacy
  | "DU/2021/223" => .obowiazujacy
  | "DU/2023/28" => .obowiazujacy
  | "DU/2025/1077" => .obowiazujacy
  | "DU/2025/680" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨12, "DU/2004/593"⟩, ⟨13, "DU/2004/593"⟩, ⟨14, "DU/2004/593"⟩, ⟨15, "DU/2001/733"⟩, ⟨31, "DU/2003/873"⟩, ⟨35, "DU/1995/654"⟩, ⟨35, "DU/2021/11"⟩, ⟨37, "DU/1995/654"⟩, ⟨38, "DU/2001/733"⟩, ⟨39, "DU/2005/1539"⟩, ⟨40, "DU/2001/733"⟩, ⟨41, "DU/1995/654"⟩, ⟨42, "DU/1990/95"⟩, ⟨42, "DU/1998/578"⟩, ⟨43, "DU/1990/95"⟩, ⟨45, "DU/2015/478"⟩, ⟨57, "DU/2005/1539"⟩, ⟨59, "DU/2008/1459"⟩, ⟨61, "DU/2003/873"⟩, ⟨62, "DU/2003/873"⟩, ⟨63, "DU/2003/873"⟩, ⟨64, "DU/2003/873"⟩, ⟨65, "DU/2003/873"⟩, ⟨67, "DU/2004/593"⟩, ⟨69, "DU/2003/873"⟩, ⟨70, "DU/2003/873"⟩, ⟨91, "DU/1995/654"⟩, ⟨92, "DU/1995/654"⟩, ⟨97, "DU/1995/654"⟩, ⟨108, "DU/1997/741"⟩, ⟨113, "DU/1997/741"⟩, ⟨116, "DU/1995/654"⟩, ⟨119, "DU/1995/654"⟩, ⟨132, "DU/1995/654"⟩, ⟨134, "DU/2018/1540"⟩, ⟨135, "DU/2021/223"⟩, ⟨136, "DU/2023/28"⟩, ⟨139, "DU/2021/223"⟩, ⟨140, "DU/1990/95"⟩, ⟨156, "DU/2003/873"⟩, ⟨169, "DU/2009/1240"⟩, ⟨171, "DU/2008/1459"⟩, ⟨172, "DU/2008/1459"⟩, ⟨172, "DU/2018/1668"⟩, ⟨193, "DU/1995/654"⟩, ⟨194, "DU/2001/734"⟩, ⟨197, "DU/1995/654"⟩, ⟨202, "DU/2001/733"⟩, ⟨208, "DU/2001/733"⟩, ⟨209, "DU/2001/733"⟩, ⟨211, "DU/2001/733"⟩, ⟨216, "DU/1995/654"⟩, ⟨217, "DU/2001/733"⟩, ⟨220, "DU/2019/2019"⟩, ⟨227, "DU/1994/83"⟩, ⟨242, "DU/2005/565"⟩, ⟨243, "DU/2005/565"⟩, ⟨254, "DU/2002/1922"⟩, ⟨299, "DU/1995/654"⟩, ⟨300, "DU/1995/654"⟩, ⟨301, "DU/1995/654"⟩, ⟨307, "DU/2015/1777"⟩, ⟨307, "DU/2016/1860"⟩, ⟨312, "DU/2018/1540"⟩, ⟨313, "DU/2021/223"⟩, ⟨314, "DU/2023/28"⟩, ⟨324, "DU/2008/1459"⟩, ⟨332, "DU/2015/478"⟩, ⟨351, "DU/1997/741"⟩, ⟨354, "DU/1997/741"⟩, ⟨377, "DU/1995/654"⟩, ⟨394, "DU/1995/654"⟩, ⟨399, "DU/2014/1200"⟩, ⟨420, "DU/1997/741"⟩, ⟨438, "DU/1995/654"⟩, ⟨441, "DU/2008/1459"⟩, ⟨481, "DU/1995/654"⟩, ⟨492, "DU/2006/1658"⟩, ⟨499, "DU/2025/1077"⟩, ⟨505, "DU/2025/680"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨128, "DU/2015/1705"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_1844

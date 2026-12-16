import PlLaw.Ext

/-! DU/2026/986: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2026_986
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1995/654" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2006/1844" => .obowiazujacy
  | "DU/2006/651" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2014/567" => .obowiazujacy
  | "DU/2015/1705" => .uchylony
  | "DU/2017/1529" => .obowiazujacy
  | "DU/2017/2217" => .obowiazujacy
  | "DU/2018/2192" => .obowiazujacy
  | "DU/2019/1818" => .obowiazujacy
  | "DU/2022/1812" => .obowiazujacy
  | "DU/2023/1429" => .obowiazujacy
  | "DU/2026/986" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨10, "DU/2004/593"⟩, ⟨13, "DU/2009/417"⟩, ⟨14, "DU/2009/417"⟩, ⟨15, "DU/1997/776"⟩, ⟨17, "DU/2011/654"⟩, ⟨36, "DU/2019/1818"⟩, ⟨42, "DU/2022/1812"⟩, ⟨61, "DU/2004/2135"⟩, ⟨62, "DU/2004/2135"⟩, ⟨75, "DU/2019/1818"⟩, ⟨76, "DU/2004/593"⟩, ⟨77, "DU/2017/2217"⟩, ⟨166, "DU/2003/2255"⟩, ⟨167, "DU/1998/1118"⟩, ⟨172, "DU/2014/567"⟩, ⟨174, "DU/2023/1429"⟩, ⟨175, "DU/2004/593"⟩, ⟨177, "DU/2004/593"⟩, ⟨179, "DU/2004/593"⟩, ⟨195, "DU/2009/1240"⟩, ⟨210, "DU/1995/654"⟩, ⟨211, "DU/2026/986"⟩, ⟨213, "DU/2004/593"⟩, ⟨217, "DU/2004/2135"⟩, ⟨221, "DU/2006/651"⟩, ⟨221, "DU/2026/986"⟩, ⟨222, "DU/2006/1844"⟩, ⟨222, "DU/2026/986"⟩, ⟨223, "DU/2011/1039"⟩, ⟨224, "DU/2017/1529"⟩, ⟨224, "DU/2026/986"⟩, ⟨225, "DU/2018/2192"⟩, ⟨226, "DU/2022/1812"⟩, ⟨226, "DU/2026/986"⟩, ⟨266, "DU/1995/654"⟩, ⟨266, "DU/2006/651"⟩, ⟨266, "DU/2017/1529"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨211, "DU/2015/1705"⟩, ⟨212, "DU/2015/1705"⟩, ⟨221, "DU/2015/1705"⟩, ⟨222, "DU/2015/1705"⟩, ⟨224, "DU/2015/1705"⟩, ⟨226, "DU/2015/1705"⟩, ⟨264, "DU/2015/1705"⟩, ⟨266, "DU/2015/1705"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2026_986

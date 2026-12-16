import PlLaw.Ext

/-! DU/2022/2140: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_2140
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/59" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/228" => .uchylony
  | "DU/1991/24" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2000/69" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2003/844" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2006/651" => .obowiazujacy
  | "DU/2007/1378" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/235" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2014/1863" => .obowiazujacy
  | "DU/2016/1860" => .obowiazujacy
  | "DU/2016/195" => .obowiazujacy
  | "DU/2017/2217" => .obowiazujacy
  | "DU/2021/1981" => .obowiazujacy
  | "DU/2021/2270" => .uchylony
  | "DU/2022/1812" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2011/887"⟩, ⟨27, "DU/2017/2217"⟩, ⟨157, "DU/2003/873"⟩, ⟨174, "DU/1964/59"⟩, ⟨177, "DU/1964/296"⟩, ⟨182, "DU/1974/141"⟩, ⟨194, "DU/1991/24"⟩, ⟨200, "DU/1999/636"⟩, ⟨201, "DU/2000/69"⟩, ⟨201, "DU/2011/887"⟩, ⟨202, "DU/2003/2255"⟩, ⟨212, "DU/2004/593"⟩, ⟨214, "DU/2011/887"⟩, ⟨216, "DU/2004/2135"⟩, ⟨219, "DU/2006/651"⟩, ⟨220, "DU/2007/1378"⟩, ⟨221, "DU/2011/235"⟩, ⟨233, "DU/2014/1863"⟩, ⟨258, "DU/2016/195"⟩, ⟨261, "DU/2016/1860"⟩, ⟨264, "DU/2021/1981"⟩, ⟨264, "DU/2003/844"⟩, ⟨271, "DU/2022/1812"⟩, ⟨311, "DU/2009/1240"⟩, ⟨374, "DU/1964/59"⟩, ⟨374, "DU/1999/636"⟩, ⟨374, "DU/2004/593"⟩, ⟨374, "DU/2006/651"⟩, ⟨374, "DU/2014/1863"⟩, ⟨374, "DU/2021/1981"⟩, ⟨374, "DU/2022/1812"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨213, "DU/2004/1001"⟩, ⟨265, "DU/2021/2270"⟩, ⟨284, "DU/1982/228"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_2140

import PlLaw.Ext

/-! DU/2022/1812: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_1812
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/210" => .obowiazujacy
  | "DU/1991/493" => .obowiazujacy
  | "DU/1994/535" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/2003/1143" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2006/651" => .obowiazujacy
  | "DU/2007/331" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/1092" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/2212" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/1818" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2022/1079" => .obowiazujacy
  | "DU/2025/620" => .obowiazujacy
  | "DU/2026/986" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨8, "DU/2017/59"⟩, ⟨8, "DU/1991/493"⟩, ⟨8, "DU/2018/2212"⟩, ⟨9, "DU/1997/776"⟩, ⟨9, "DU/2003/1143"⟩, ⟨10, "DU/2007/331"⟩, ⟨16, "DU/2003/873"⟩, ⟨17, "DU/2003/873"⟩, ⟨19, "DU/2025/620"⟩, ⟨20, "DU/2025/620"⟩, ⟨21, "DU/2025/620"⟩, ⟨23, "DU/2025/620"⟩, ⟨24, "DU/1997/776"⟩, ⟨25, "DU/2003/1143"⟩, ⟨26, "DU/2004/593"⟩, ⟨27, "DU/2003/2255"⟩, ⟨28, "DU/2011/887"⟩, ⟨28, "DU/2004/593"⟩, ⟨29, "DU/1994/535"⟩, ⟨31, "DU/2026/986"⟩, ⟨35, "DU/2019/1818"⟩, ⟨36, "DU/2025/620"⟩, ⟨39, "DU/2003/873"⟩, ⟨40, "DU/2018/646"⟩, ⟨42, "DU/2007/331"⟩, ⟨52, "DU/2003/2255"⟩, ⟨69, "DU/2003/873"⟩, ⟨70, "DU/2006/651"⟩, ⟨80, "DU/1982/210"⟩, ⟨117, "DU/2011/1092"⟩, ⟨162, "DU/2025/620"⟩, ⟨163, "DU/1997/776"⟩, ⟨164, "DU/2009/1240"⟩, ⟨165, "DU/1997/776"⟩, ⟨166, "DU/1997/776"⟩, ⟨168, "DU/2019/2019"⟩, ⟨168, "DU/2009/1240"⟩, ⟨171, "DU/2019/2019"⟩, ⟨172, "DU/2019/2019"⟩, ⟨182, "DU/2006/1658"⟩, ⟨194, "DU/2003/1143"⟩, ⟨196, "DU/2006/1658"⟩, ⟨213, "DU/2003/873"⟩, ⟨214, "DU/2003/873"⟩, ⟨215, "DU/2009/1240"⟩, ⟨219, "DU/2004/1291"⟩, ⟨248, "DU/1960/168"⟩, ⟨263, "DU/2009/1240"⟩, ⟨320, "DU/2009/1240"⟩, ⟨357, "DU/2009/1240"⟩, ⟨358, "DU/1974/141"⟩, ⟨363, "DU/2006/1658"⟩, ⟨364, "DU/2006/1658"⟩, ⟨396, "DU/2009/1240"⟩, ⟨399, "DU/2003/873"⟩, ⟨399, "DU/2022/1079"⟩, ⟨400, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_1812

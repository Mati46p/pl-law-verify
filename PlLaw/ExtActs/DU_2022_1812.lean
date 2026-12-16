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
  | "DU/2004/1001" => .uchylony
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2006/651" => .obowiazujacy
  | "DU/2007/331" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/1092" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2015/1705" => .uchylony
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/2212" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/1818" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2022/1079" => .obowiazujacy
  | "DU/2024/1635" => .obowiazujacy
  | "DU/2025/620" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨8, "DU/2017/59"⟩, ⟨8, "DU/1991/493"⟩, ⟨8, "DU/2018/2212"⟩, ⟨9, "DU/1997/776"⟩, ⟨9, "DU/2003/1143"⟩, ⟨10, "DU/2007/331"⟩, ⟨16, "DU/2003/873"⟩, ⟨17, "DU/2003/873"⟩, ⟨18, "DU/2025/620"⟩, ⟨20, "DU/2025/620"⟩, ⟨21, "DU/1997/776"⟩, ⟨22, "DU/2003/1143"⟩, ⟨23, "DU/2004/593"⟩, ⟨24, "DU/2003/2255"⟩, ⟨25, "DU/2011/887"⟩, ⟨25, "DU/2004/593"⟩, ⟨26, "DU/1994/535"⟩, ⟨32, "DU/2019/1818"⟩, ⟨32, "DU/2025/620"⟩, ⟨35, "DU/2003/873"⟩, ⟨36, "DU/2018/646"⟩, ⟨39, "DU/2007/331"⟩, ⟨49, "DU/2003/2255"⟩, ⟨66, "DU/2003/873"⟩, ⟨67, "DU/2006/651"⟩, ⟨77, "DU/1982/210"⟩, ⟨114, "DU/2011/1092"⟩, ⟨158, "DU/2025/620"⟩, ⟨159, "DU/1997/776"⟩, ⟨160, "DU/2009/1240"⟩, ⟨161, "DU/1997/776"⟩, ⟨162, "DU/1997/776"⟩, ⟨164, "DU/2019/2019"⟩, ⟨164, "DU/2009/1240"⟩, ⟨167, "DU/2019/2019"⟩, ⟨168, "DU/2019/2019"⟩, ⟨178, "DU/2006/1658"⟩, ⟨190, "DU/2003/1143"⟩, ⟨192, "DU/2006/1658"⟩, ⟨209, "DU/2003/873"⟩, ⟨210, "DU/2003/873"⟩, ⟨211, "DU/2009/1240"⟩, ⟨214, "DU/2004/1291"⟩, ⟨243, "DU/1960/168"⟩, ⟨258, "DU/2009/1240"⟩, ⟨315, "DU/2009/1240"⟩, ⟨352, "DU/2009/1240"⟩, ⟨353, "DU/1974/141"⟩, ⟨358, "DU/2006/1658"⟩, ⟨359, "DU/2006/1658"⟩, ⟨391, "DU/2009/1240"⟩, ⟨394, "DU/2003/873"⟩, ⟨394, "DU/2022/1079"⟩, ⟨395, "DU/2009/1240"⟩, ⟨457, "DU/2024/1635"⟩, ⟨458, "DU/1997/776"⟩, ⟨459, "DU/2004/593"⟩, ⟨460, "DU/2019/2019"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨28, "DU/2015/1705"⟩, ⟨461, "DU/2004/1001"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_1812

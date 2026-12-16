import PlLaw.Ext

/-! DU/2025/1846: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2025_1846
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1981/101" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2003/594" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2005/1414" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2007/331" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2024/1907" => .obowiazujacy
  | "DU/2025/1846" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨8, "DU/2000/1037"⟩, ⟨10, "DU/1992/86"⟩, ⟨11, "DU/2000/1037"⟩, ⟨12, "DU/2005/1538"⟩, ⟨13, "DU/2007/331"⟩, ⟨14, "DU/2019/2019"⟩, ⟨21, "DU/2019/2019"⟩, ⟨24, "DU/1997/939"⟩, ⟨25, "DU/1997/939"⟩, ⟨26, "DU/2004/1546"⟩, ⟨27, "DU/2004/1546"⟩, ⟨31, "DU/2024/1907"⟩, ⟨43, "DU/2009/1240"⟩, ⟨45, "DU/2006/1658"⟩, ⟨54, "DU/2006/1658"⟩, ⟨75, "DU/2006/1658"⟩, ⟨82, "DU/2006/1658"⟩, ⟨83, "DU/2016/2259"⟩, ⟨95, "DU/1981/101"⟩, ⟨97, "DU/2005/1414"⟩, ⟨123, "DU/1997/348"⟩, ⟨141, "DU/1992/86"⟩, ⟨142, "DU/2025/1846"⟩, ⟨144, "DU/1997/943"⟩, ⟨145, "DU/2003/594"⟩, ⟨146, "DU/2006/1658"⟩, ⟨150, "DU/2025/1846"⟩, ⟨160, "DU/2025/1846"⟩, ⟨162, "DU/2025/1846"⟩, ⟨165, "DU/2009/1240"⟩, ⟨180, "DU/1992/86"⟩, ⟨180, "DU/2006/1658"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2025_1846

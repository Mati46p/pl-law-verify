import PlLaw.Ext

/-! DU/2023/1834: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1834
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/36" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/709" => .obowiazujacy
  | "DU/2016/904" => .obowiazujacy
  | "DU/2022/1138" => .uchylony
  | "DU/2022/1900" => .uchylony
  | "DU/2022/2305" => .uchylony
  | "DU/2022/2448" => .uchylony
  | "DU/2022/2528" => .uchylony
  | "DU/2022/2600" => .obowiazujacy
  | "DU/2022/2632" => .uchylony
  | "DU/2022/655" => .obowiazujacy
  | "DU/2023/1136" => .uchylony
  | "DU/2023/1280" => .uchylony
  | "DU/2023/1429" => .obowiazujacy
  | "DU/2023/1489" => .obowiazujacy
  | "DU/2023/1615" => .obowiazujacy
  | "DU/2023/1723" => .obowiazujacy
  | "DU/2023/240" => .obowiazujacy
  | "DU/2023/347" => .obowiazujacy
  | "DU/2023/403" => .obowiazujacy
  | "DU/2023/641" => .obowiazujacy
  | "DU/2023/658" => .obowiazujacy
  | "DU/2023/81" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/553"⟩, ⟨4, "DU/2023/347"⟩, ⟨4, "DU/2023/658"⟩, ⟨4, "DU/2023/1429"⟩, ⟨4, "DU/1994/36"⟩, ⟨5, "DU/2023/1429"⟩, ⟨5, "DU/1994/214"⟩, ⟨6, "DU/2001/1189"⟩, ⟨7, "DU/2002/676"⟩, ⟨25, "DU/2023/240"⟩, ⟨25, "DU/2023/347"⟩, ⟨25, "DU/2023/1723"⟩, ⟨25, "DU/2006/708"⟩, ⟨31, "DU/2006/709"⟩, ⟨36, "DU/2023/1489"⟩, ⟨36, "DU/2016/904"⟩, ⟨41, "DU/2023/347"⟩, ⟨41, "DU/2023/641"⟩, ⟨41, "DU/2023/1615"⟩, ⟨41, "DU/2022/655"⟩, ⟨45, "DU/2022/2600"⟩, ⟨45, "DU/2023/403"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/1138"⟩, ⟨4, "DU/2022/2528"⟩, ⟨5, "DU/2023/1280"⟩, ⟨6, "DU/2022/2448"⟩, ⟨7, "DU/2023/1136"⟩, ⟨25, "DU/2022/1900"⟩, ⟨31, "DU/2023/81"⟩, ⟨36, "DU/2022/2632"⟩, ⟨41, "DU/2022/2305"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1834

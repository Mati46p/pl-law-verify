import PlLaw.Ext

/-! DU/2022/1561: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_1561
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/425" => .obowiazujacy
  | "DU/1994/388" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/733" => .obowiazujacy
  | "DU/2002/1922" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2006/1354" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2021/1048" => .uchylony
  | "DU/2021/403" => .obowiazujacy
  | "DU/2022/101" => .uchylony
  | "DU/2022/1138" => .uchylony
  | "DU/2022/1561" => .obowiazujacy
  | "DU/2022/2230" => .uchylony
  | "DU/2022/2324" => .uchylony
  | "DU/2022/2456" => .obowiazujacy
  | "DU/2023/1088" => .obowiazujacy
  | "DU/2023/390" => .uchylony
  | "DU/2023/553" => .obowiazujacy
  | "DU/2023/658" => .obowiazujacy
  | "DU/2023/682" => .uchylony
  | "DU/2023/725" => .obowiazujacy
  | "DU/2023/742" => .uchylony
  | "DU/2023/852" => .obowiazujacy
  | "DU/2023/967" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2021/403"⟩, ⟨0, "DU/2022/1561"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2006/1354"⟩, ⟨1, "DU/2022/1561"⟩, ⟨9, "DU/1994/388"⟩, ⟨10, "DU/2023/553"⟩, ⟨10, "DU/2023/967"⟩, ⟨10, "DU/1994/414"⟩, ⟨11, "DU/2023/725"⟩, ⟨11, "DU/2001/733"⟩, ⟨16, "DU/2022/1561"⟩, ⟨16, "DU/2022/2456"⟩, ⟨16, "DU/2002/1922"⟩, ⟨23, "DU/2023/658"⟩, ⟨23, "DU/2023/852"⟩, ⟨23, "DU/2003/2255"⟩, ⟨24, "DU/2023/1088"⟩, ⟨24, "DU/1991/425"⟩, ⟨24, "DU/2018/1668"⟩, ⟨26, "DU/1997/939"⟩, ⟨43, "DU/1997/553"⟩, ⟨65, "DU/1994/414"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨9, "DU/2021/1048"⟩, ⟨10, "DU/2023/682"⟩, ⟨16, "DU/2022/101"⟩, ⟨23, "DU/2023/390"⟩, ⟨24, "DU/2022/2230"⟩, ⟨24, "DU/2023/742"⟩, ⟨26, "DU/2022/2324"⟩, ⟨43, "DU/2022/1138"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_1561

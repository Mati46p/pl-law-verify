import PlLaw.Ext

/-! DU/2014/567: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2014_567
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/24" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2012/1548" => .obowiazujacy
  | "DU/2013/1557" => .obowiazujacy
  | "DU/2014/567" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/1818" => .obowiazujacy
  | "DU/2020/1297" => .uchylony
  | "DU/2023/1270" => .uchylony
  | "DU/2023/1429" => .obowiazujacy
  | "DU/2023/390" => .uchylony
  | "DU/2023/658" => .obowiazujacy
  | "DU/2024/146" => .uchylony
  | "DU/2024/90" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2023/1429"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2014/567"⟩, ⟨1, "DU/2023/1429"⟩, ⟨4, "DU/2012/1548"⟩, ⟨4, "DU/2013/1557"⟩, ⟨6, "DU/2023/658"⟩, ⟨6, "DU/2023/1429"⟩, ⟨6, "DU/2003/2255"⟩, ⟨7, "DU/2003/2255"⟩, ⟨16, "DU/1991/24"⟩, ⟨23, "DU/2003/2255"⟩, ⟨27, "DU/2019/1818"⟩, ⟨29, "DU/2019/1818"⟩, ⟨38, "DU/2003/2255"⟩, ⟨41, "DU/2003/2255"⟩, ⟨42, "DU/2003/2255"⟩, ⟨43, "DU/2003/2255"⟩, ⟨45, "DU/2004/2135"⟩, ⟨46, "DU/2012/1548"⟩, ⟨48, "DU/2004/2135"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/1297"⟩, ⟨6, "DU/2023/390"⟩, ⟨16, "DU/2024/90"⟩, ⟨45, "DU/2024/146"⟩, ⟨48, "DU/2023/1270"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2014_567

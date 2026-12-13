import PlLaw.Ext

/-! DU/2023/1938: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1938
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2005/1485" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2011/696" => .obowiazujacy
  | "DU/2022/2301" => .uchylony
  | "DU/2022/2561" => .uchylony
  | "DU/2022/2600" => .obowiazujacy
  | "DU/2022/974" => .obowiazujacy
  | "DU/2023/1284" => .uchylony
  | "DU/2023/1693" => .obowiazujacy
  | "DU/2023/172" => .uchylony
  | "DU/2023/1733" => .obowiazujacy
  | "DU/2023/1859" => .obowiazujacy
  | "DU/2023/605" => .obowiazujacy
  | "DU/2023/650" => .obowiazujacy
  | "DU/2023/826" => .uchylony
  | "DU/2023/901" => .uchylony
  | "DU/2023/909" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2023/1733"⟩, ⟨0, "DU/2011/696"⟩, ⟨12, "DU/2004/2135"⟩, ⟨13, "DU/2004/2135"⟩, ⟨173, "DU/2023/605"⟩, ⟨173, "DU/2023/650"⟩, ⟨173, "DU/2023/1859"⟩, ⟨173, "DU/2001/1381"⟩, ⟨201, "DU/2023/1693"⟩, ⟨201, "DU/2004/593"⟩, ⟨202, "DU/2004/2135"⟩, ⟨268, "DU/2023/909"⟩, ⟨268, "DU/2008/1570"⟩, ⟨285, "DU/2022/974"⟩, ⟨317, "DU/2022/2600"⟩, ⟨317, "DU/2005/1485"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/826"⟩, ⟨173, "DU/2022/2301"⟩, ⟨201, "DU/2023/901"⟩, ⟨202, "DU/2022/2561"⟩, ⟨268, "DU/2023/1284"⟩, ⟨317, "DU/2023/172"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1938

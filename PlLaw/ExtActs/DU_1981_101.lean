import PlLaw.Ext

/-! DU/1981/101: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1981_101
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1972/269" => .uchylony
  | "DU/1973/276" => .uchylony
  | "DU/1981/101" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/733" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2022/1215" => .uchylony
  | "DU/2022/1459" => .obowiazujacy
  | "DU/2022/1561" => .obowiazujacy
  | "DU/2022/172" => .uchylony
  | "DU/2022/2290" => .uchylony
  | "DU/2022/2456" => .obowiazujacy
  | "DU/2022/975" => .obowiazujacy
  | "DU/2023/181" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/1981/101"⟩, ⟨1, "DU/2022/1459"⟩, ⟨2, "DU/2023/181"⟩, ⟨4, "DU/2022/1459"⟩, ⟨5, "DU/2023/181"⟩, ⟨31, "DU/2023/181"⟩, ⟨31, "DU/1982/214"⟩, ⟨50, "DU/2022/975"⟩, ⟨50, "DU/2022/1561"⟩, ⟨50, "DU/2022/2456"⟩, ⟨50, "DU/2001/733"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/1215"⟩, ⟨6, "DU/1972/269"⟩, ⟨6, "DU/1973/276"⟩, ⟨31, "DU/2022/2290"⟩, ⟨50, "DU/2022/172"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1981_101

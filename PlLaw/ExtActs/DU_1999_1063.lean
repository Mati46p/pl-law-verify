import PlLaw.Ext

/-! DU/1999/1063: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1999_1063
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/461" => .obowiazujacy
  | "DU/1997/483" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1999/1063" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2003/1152" => .obowiazujacy
  | "DU/2006/1471" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/946" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2023/2500" => .uchylony
  | "DU/2023/807" => .uchylony
  | "DU/2024/1248" => .obowiazujacy
  | "DU/2024/1251" => .obowiazujacy
  | "DU/2024/1530" => .uchylony
  | "DU/2024/1565" => .obowiazujacy
  | "DU/2024/1572" => .obowiazujacy
  | "DU/2024/1635" => .obowiazujacy
  | "DU/2024/388" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2024/1248"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/1999/1063"⟩, ⟨1, "DU/2024/1248"⟩, ⟨4, "DU/1997/483"⟩, ⟨4, "DU/2001/319"⟩, ⟨4, "DU/2006/1471"⟩, ⟨4, "DU/2009/946"⟩, ⟨40, "DU/2024/1635"⟩, ⟨40, "DU/1990/461"⟩, ⟨122, "DU/2024/1251"⟩, ⟨122, "DU/1997/602"⟩, ⟨123, "DU/2024/1565"⟩, ⟨123, "DU/2003/1152"⟩, ⟨145, "DU/2024/1572"⟩, ⟨145, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/807"⟩, ⟨40, "DU/2024/388"⟩, ⟨123, "DU/2023/2500"⟩, ⟨145, "DU/2024/1530"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1999_1063

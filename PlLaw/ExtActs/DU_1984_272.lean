import PlLaw.Ext

/-! DU/1984/272: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1984_272
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1953/7" => .uchylony
  | "DU/1964/93" => .obowiazujacy
  | "DU/1984/272" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2011/13" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/8" => .uchylony
  | "DU/2023/1266" => .uchylony
  | "DU/2023/1640" => .uchylony
  | "DU/2023/1720" => .obowiazujacy
  | "DU/2023/1860" => .obowiazujacy
  | "DU/2023/2778" => .uchylony
  | "DU/2024/1222" => .obowiazujacy
  | "DU/2024/728" => .uchylony
  | "DU/2024/731" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2023/1720"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/1984/272"⟩, ⟨1, "DU/2023/1720"⟩, ⟨15, "DU/2011/13"⟩, ⟨59, "DU/2023/1860"⟩, ⟨59, "DU/2024/1222"⟩, ⟨59, "DU/2001/1353"⟩, ⟨173, "DU/2024/467"⟩, ⟨173, "DU/2024/1222"⟩, ⟨173, "DU/2012/1529"⟩, ⟨286, "DU/2024/731"⟩, ⟨286, "DU/2001/1371"⟩, ⟨432, "DU/1964/93"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/8"⟩, ⟨15, "DU/2023/2778"⟩, ⟨59, "DU/2023/1266"⟩, ⟨173, "DU/2023/1640"⟩, ⟨286, "DU/2024/728"⟩, ⟨436, "DU/1953/7"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1984_272

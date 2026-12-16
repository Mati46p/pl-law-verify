import PlLaw.Ext

/-! DU/1999/689: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1999_689
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1989/104" => .obowiazujacy
  | "DU/1993/211" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1999/689" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2020/2261" => .obowiazujacy
  | "DU/2022/1233" => .uchylony
  | "DU/2023/1270" => .uchylony
  | "DU/2023/1608" => .uchylony
  | "DU/2024/1089" => .obowiazujacy
  | "DU/2024/1228" => .obowiazujacy
  | "DU/2024/1320" => .uchylony
  | "DU/2024/1370" => .uchylony
  | "DU/2024/17" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2024/1089"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/1999/689"⟩, ⟨1, "DU/2024/1089"⟩, ⟨23, "DU/1997/943"⟩, ⟨24, "DU/2019/2019"⟩, ⟨29, "DU/1993/211"⟩, ⟨36, "DU/2024/1228"⟩, ⟨36, "DU/1997/553"⟩, ⟨40, "DU/2020/2261"⟩, ⟨40, "DU/1989/104"⟩, ⟨118, "DU/1964/93"⟩, ⟨194, "DU/2009/1240"⟩, ⟨205, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/1608"⟩, ⟨23, "DU/2024/1370"⟩, ⟨24, "DU/2024/1320"⟩, ⟨29, "DU/2022/1233"⟩, ⟨36, "DU/2024/17"⟩, ⟨194, "DU/2023/1270"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1999_689

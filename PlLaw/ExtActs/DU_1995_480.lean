import PlLaw.Ext

/-! DU/1995/480: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1995_480
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1946/17" => .obowiazujacy
  | "DU/1964/59" => .obowiazujacy
  | "DU/1989/155" => .obowiazujacy
  | "DU/1990/191" => .obowiazujacy
  | "DU/1993/34" => .obowiazujacy
  | "DU/1995/480" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2015/169" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2022/1700" => .obowiazujacy
  | "DU/2022/1722" => .obowiazujacy
  | "DU/2023/265" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2015/169"⟩, ⟨0, "DU/2022/1700"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/1995/480"⟩, ⟨1, "DU/2022/1700"⟩, ⟨49, "DU/1964/59"⟩, ⟨131, "DU/2022/1722"⟩, ⟨131, "DU/1993/34"⟩, ⟨178, "DU/1946/17"⟩, ⟨180, "DU/1990/191"⟩, ⟨188, "DU/2023/265"⟩, ⟨188, "DU/1989/155"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1995_480

import PlLaw.Ext

/-! DU/2011/432: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_432
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1965/290" => .uchylony
  | "DU/1995/417" => .obowiazujacy
  | "DU/1999/532" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2003/585" => .obowiazujacy
  | "DU/2011/432" => .obowiazujacy
  | "DU/2015/1792" => .uchylony
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2021/1805" => .uchylony
  | "DU/2022/1235" => .uchylony
  | "DU/2022/1715" => .obowiazujacy
  | "DU/2022/1846" => .obowiazujacy
  | "DU/2022/2185" => .obowiazujacy
  | "DU/2022/2337" => .obowiazujacy
  | "DU/2022/2642" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2022/2337"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2011/432"⟩, ⟨1, "DU/2022/2337"⟩, ⟨121, "DU/2003/585"⟩, ⟨188, "DU/1964/296"⟩, ⟨200, "DU/2022/1715"⟩, ⟨200, "DU/2022/1846"⟩, ⟨200, "DU/2022/2185"⟩, ⟨200, "DU/2022/2642"⟩, ⟨200, "DU/2002/1112"⟩, ⟨204, "DU/1995/417"⟩, ⟨204, "DU/1999/532"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2015/1792"⟩, ⟨188, "DU/2021/1805"⟩, ⟨200, "DU/2022/1235"⟩, ⟨204, "DU/1965/290"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_432

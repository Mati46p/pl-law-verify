import PlLaw.Ext

/-! DU/1996/775: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1996_775
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1981/122" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1985/99" => .uchylony
  | "DU/1989/163" => .obowiazujacy
  | "DU/1990/180" => .uchylony
  | "DU/1990/298" => .uchylony
  | "DU/1990/88" => .uchylony
  | "DU/1991/464" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/1996/404" => .uchylony
  | "DU/1996/405" => .uchylony
  | "DU/1996/406" => .obowiazujacy
  | "DU/1996/489" => .uchylony
  | "DU/1996/492" => .obowiazujacy
  | "DU/1996/493" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/497" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1981/122"⟩, ⟨5, "DU/1983/173"⟩, ⟨14, "DU/1989/163"⟩, ⟨24, "DU/1991/464"⟩, ⟨25, "DU/1994/627"⟩, ⟨26, "DU/1995/439"⟩, ⟨51, "DU/1996/406"⟩, ⟨52, "DU/1996/492"⟩, ⟨55, "DU/1996/561"⟩, ⟨56, "DU/1996/496"⟩, ⟨59, "DU/1996/497"⟩, ⟨64, "DU/1996/561"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨11, "DU/1985/99"⟩, ⟨15, "DU/1990/88"⟩, ⟨20, "DU/1990/180"⟩, ⟨32, "DU/1996/404"⟩, ⟨39, "DU/1996/405"⟩, ⟨53, "DU/1996/493"⟩, ⟨55, "DU/1990/298"⟩, ⟨85, "DU/1996/489"⟩, ⟨86, "DU/1985/99"⟩, ⟨88, "DU/1996/405"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1996_775

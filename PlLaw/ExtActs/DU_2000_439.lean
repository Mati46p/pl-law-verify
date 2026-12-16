import PlLaw.Ext

/-! DU/2000/439: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_439
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/124" => .obowiazujacy
  | "DU/1983/33" => .obowiazujacy
  | "DU/1986/202" => .uchylony
  | "DU/1990/206" => .obowiazujacy
  | "DU/1995/17" => .uchylony
  | "DU/1996/367" => .obowiazujacy
  | "DU/1997/153" => .uchylony
  | "DU/1997/471" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1999/853" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1982/124"⟩, ⟨0, "DU/1982/187"⟩, ⟨0, "DU/1983/33"⟩, ⟨0, "DU/1990/206"⟩, ⟨0, "DU/1996/367"⟩, ⟨0, "DU/1997/471"⟩, ⟨0, "DU/1997/943"⟩, ⟨0, "DU/1998/668"⟩, ⟨0, "DU/1999/853"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1986/202"⟩, ⟨0, "DU/1995/17"⟩, ⟨0, "DU/1997/153"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_439

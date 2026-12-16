import PlLaw.Ext

/-! DU/2007/1172: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_1172
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/408" => .uchylony
  | "DU/1991/75" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/681" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2001/1050" => .uchylony
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2002/1661" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2007/922" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2004/2135"⟩, ⟨232, "DU/1991/75"⟩, ⟨238, "DU/1995/439"⟩, ⟨239, "DU/1997/152"⟩, ⟨240, "DU/1997/681"⟩, ⟨249, "DU/2001/1381"⟩, ⟨252, "DU/2002/1661"⟩, ⟨253, "DU/2006/1410"⟩, ⟨254, "DU/2007/922"⟩, ⟨271, "DU/1999/636"⟩, ⟨282, "DU/2004/2135"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨233, "DU/1991/408"⟩, ⟨241, "DU/2001/1050"⟩, ⟨283, "DU/2001/1050"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_1172

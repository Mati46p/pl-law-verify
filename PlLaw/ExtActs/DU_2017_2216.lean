import PlLaw.Ext

/-! DU/2017/2216: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_2216
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2004/386" => .obowiazujacy
  | "DU/2004/76" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2017/1006" => .uchylony
  | "DU/2017/1503" => .obowiazujacy
  | "DU/2017/1853" => .uchylony
  | "DU/2017/43" => .uchylony
  | "DU/2017/60" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2017/60"⟩, ⟨0, "DU/2017/937"⟩, ⟨0, "DU/2009/11"⟩, ⟨17, "DU/2017/1503"⟩, ⟨17, "DU/2004/386"⟩, ⟨24, "DU/2004/76"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/43"⟩, ⟨17, "DU/2017/1006"⟩, ⟨24, "DU/2017/1853"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_2216

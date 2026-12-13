import PlLaw.Ext

/-! DU/2014/1468: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2014_1468
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2003/2221" => .obowiazujacy
  | "DU/2004/76" => .obowiazujacy
  | "DU/2011/868" => .uchylony
  | "DU/2012/243" => .obowiazujacy
  | "DU/2012/86" => .uchylony
  | "DU/2013/1537" => .obowiazujacy
  | "DU/2014/1190" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨6, "DU/2013/1537"⟩, ⟨6, "DU/2004/76"⟩, ⟨7, "DU/2004/76"⟩, ⟨44, "DU/2012/243"⟩, ⟨44, "DU/2012/1258"⟩, ⟨44, "DU/2003/2221"⟩, ⟨95, "DU/2014/1190"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨6, "DU/2012/86"⟩, ⟨44, "DU/2011/868"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2014_1468

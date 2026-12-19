import PlLaw.Ext

/-! DU/2018/107: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_107
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1999/999" => .obowiazujacy
  | "DU/2003/1176" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/1807" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2012/161" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2016/195" => .obowiazujacy
  | "DU/2016/868" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2013/1650"⟩, ⟨14, "DU/2003/1176"⟩, ⟨25, "DU/2003/2255"⟩, ⟨40, "DU/2004/2135"⟩, ⟨41, "DU/2006/1635"⟩, ⟨44, "DU/2012/161"⟩, ⟨44, "DU/1999/999"⟩, ⟨45, "DU/2011/887"⟩, ⟨48, "DU/2016/195"⟩, ⟨49, "DU/2016/868"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨26, "DU/2004/1001"⟩, ⟨37, "DU/2004/1807"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_107

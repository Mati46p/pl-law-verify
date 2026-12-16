import PlLaw.Ext

/-! DU/2018/697: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_697
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1950/336" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2005/1485" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2011/696" => .obowiazujacy
  | "DU/2015/1991" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1950/336"⟩, ⟨0, "DU/1997/152"⟩, ⟨0, "DU/2001/1381"⟩, ⟨1, "DU/1997/152"⟩, ⟨2, "DU/1998/887"⟩, ⟨2, "DU/1999/636"⟩, ⟨3, "DU/2001/1381"⟩, ⟨4, "DU/2004/2135"⟩, ⟨12, "DU/1997/553"⟩, ⟨33, "DU/2005/1485"⟩, ⟨34, "DU/2011/657"⟩, ⟨46, "DU/2001/1381"⟩, ⟨47, "DU/2011/657"⟩, ⟨50, "DU/2011/696"⟩, ⟨57, "DU/2015/1991"⟩, ⟨64, "DU/1950/336"⟩, ⟨64, "DU/2001/1381"⟩, ⟨64, "DU/2011/696"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_697

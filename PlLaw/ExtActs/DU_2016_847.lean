import PlLaw.Ext

/-! DU/2016/847: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_847
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/348" => .obowiazujacy
  | "DU/2001/636" => .obowiazujacy
  | "DU/2010/788" => .uchylony
  | "DU/2012/1059" => .uchylony
  | "DU/2013/1069" => .uchylony
  | "DU/2013/21" => .obowiazujacy
  | "DU/2015/2365" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2015/978" => .obowiazujacy
  | "DU/2016/542" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨4, "DU/2015/478"⟩, ⟨4, "DU/2015/2365"⟩, ⟨6, "DU/1997/348"⟩, ⟨6, "DU/2013/21"⟩, ⟨27, "DU/2015/978"⟩, ⟨27, "DU/2016/542"⟩, ⟨27, "DU/2001/636"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨6, "DU/2012/1059"⟩, ⟨27, "DU/2013/1069"⟩, ⟨31, "DU/2010/788"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_847

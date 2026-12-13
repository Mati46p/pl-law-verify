import PlLaw.Ext

/-! DU/2015/863: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_863
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1971/114" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2000/580" => .obowiazujacy
  | "DU/2007/1366" => .uchylony
  | "DU/2010/960" => .uchylony
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2012/654" => .uchylony
  | "DU/2013/186" => .uchylony
  | "DU/2013/482" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨5, "DU/2000/580"⟩, ⟨6, "DU/2012/1529"⟩, ⟨21, "DU/1999/930"⟩, ⟨21, "DU/1971/114"⟩, ⟨22, "DU/1997/553"⟩, ⟨23, "DU/1997/557"⟩, ⟨92, "DU/1999/930"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨5, "DU/2012/654"⟩, ⟨21, "DU/2013/186"⟩, ⟨21, "DU/2013/482"⟩, ⟨128, "DU/2010/960"⟩, ⟨128, "DU/2007/1366"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_863

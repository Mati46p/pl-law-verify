import PlLaw.Ext

/-! DU/2001/972: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_972
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/117" => .uchylony
  | "DU/1998/1014" => .uchylony
  | "DU/1999/1255" => .obowiazujacy
  | "DU/1999/360" => .obowiazujacy
  | "DU/1999/485" => .uchylony
  | "DU/1999/778" => .obowiazujacy
  | "DU/1999/903" => .uchylony
  | "DU/2000/1041" => .obowiazujacy
  | "DU/2000/1250" => .obowiazujacy
  | "DU/2000/1251" => .uchylony
  | "DU/2000/1315" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/550" => .uchylony
  | "DU/2000/69" => .obowiazujacy
  | "DU/2001/497" => .obowiazujacy
  | "DU/2001/499" => .uchylony
  | "DU/2001/802" => .uchylony
  | "DU/2001/961" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/1999/360"⟩, ⟨2, "DU/1999/778"⟩, ⟨2, "DU/1999/1255"⟩, ⟨2, "DU/2000/69"⟩, ⟨2, "DU/2000/136"⟩, ⟨2, "DU/2000/1041"⟩, ⟨2, "DU/2000/1315"⟩, ⟨2, "DU/2001/497"⟩, ⟨2, "DU/2001/961"⟩, ⟨19, "DU/2000/1250"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨2, "DU/1998/1014"⟩, ⟨2, "DU/1999/485"⟩, ⟨2, "DU/2000/550"⟩, ⟨2, "DU/2000/1251"⟩, ⟨2, "DU/2001/499"⟩, ⟨18, "DU/2001/802"⟩, ⟨18, "DU/1997/117"⟩, ⟨19, "DU/1999/903"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_972

import PlLaw.Ext

/-! DU/2001/1116: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_1116
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1996/492" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/1014" => .uchylony
  | "DU/1999/1255" => .obowiazujacy
  | "DU/1999/360" => .obowiazujacy
  | "DU/1999/483" => .uchylony
  | "DU/1999/485" => .uchylony
  | "DU/1999/778" => .obowiazujacy
  | "DU/1999/928" => .uchylony
  | "DU/1999/929" => .uchylony
  | "DU/2000/1041" => .obowiazujacy
  | "DU/2000/1158" => .obowiazujacy
  | "DU/2000/1251" => .uchylony
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/1314" => .obowiazujacy
  | "DU/2000/1315" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/489" => .uchylony
  | "DU/2000/550" => .uchylony
  | "DU/2000/69" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2000/816" => .obowiazujacy
  | "DU/2000/852" => .uchylony
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1082" => .uchylony
  | "DU/2001/18" => .obowiazujacy
  | "DU/2001/43" => .obowiazujacy
  | "DU/2001/475" => .uchylony
  | "DU/2001/497" => .obowiazujacy
  | "DU/2001/499" => .uchylony
  | "DU/2001/634" => .uchylony
  | "DU/2001/761" => .obowiazujacy
  | "DU/2001/811" => .obowiazujacy
  | "DU/2001/954" => .uchylony
  | "DU/2001/961" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1999/360"⟩, ⟨0, "DU/1999/778"⟩, ⟨0, "DU/1999/1255"⟩, ⟨0, "DU/2000/69"⟩, ⟨0, "DU/2000/136"⟩, ⟨0, "DU/2000/1041"⟩, ⟨0, "DU/2000/1315"⟩, ⟨0, "DU/2001/497"⟩, ⟨0, "DU/2001/961"⟩, ⟨0, "DU/2001/1070"⟩, ⟨7, "DU/2000/1268"⟩, ⟨7, "DU/1996/492"⟩, ⟨8, "DU/2000/136"⟩, ⟨8, "DU/2000/718"⟩, ⟨8, "DU/2000/816"⟩, ⟨8, "DU/2000/1158"⟩, ⟨8, "DU/2000/1314"⟩, ⟨8, "DU/2001/18"⟩, ⟨8, "DU/2001/43"⟩, ⟨8, "DU/2001/761"⟩, ⟨8, "DU/2001/811"⟩, ⟨8, "DU/1997/943"⟩, ⟨9, "DU/1999/778"⟩, ⟨9, "DU/1999/1255"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1998/1014"⟩, ⟨0, "DU/1999/485"⟩, ⟨0, "DU/2000/550"⟩, ⟨0, "DU/2000/1251"⟩, ⟨0, "DU/2001/499"⟩, ⟨0, "DU/2001/1082"⟩, ⟨7, "DU/1999/929"⟩, ⟨8, "DU/1999/928"⟩, ⟨8, "DU/2000/489"⟩, ⟨8, "DU/2000/550"⟩, ⟨8, "DU/2000/852"⟩, ⟨8, "DU/2001/475"⟩, ⟨8, "DU/2001/634"⟩, ⟨8, "DU/2001/954"⟩, ⟨9, "DU/1999/483"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_1116

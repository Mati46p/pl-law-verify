import PlLaw.Ext

/-! DU/2000/1313: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_1313
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/36" => .obowiazujacy
  | "DU/1995/17" => .uchylony
  | "DU/1997/153" => .uchylony
  | "DU/1997/944" => .uchylony
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1999/1215" => .obowiazujacy
  | "DU/1999/360" => .obowiazujacy
  | "DU/2000/118" => .obowiazujacy
  | "DU/2000/238" => .obowiazujacy
  | "DU/2000/26" => .obowiazujacy
  | "DU/2000/678" => .obowiazujacy
  | "DU/2000/948" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1994/36"⟩, ⟨0, "DU/1996/1"⟩, ⟨0, "DU/1998/1118"⟩, ⟨0, "DU/1999/1215"⟩, ⟨8, "DU/1994/214"⟩, ⟨8, "DU/1998/1118"⟩, ⟨8, "DU/1999/1215"⟩, ⟨18, "DU/1998/1118"⟩, ⟨18, "DU/1999/360"⟩, ⟨18, "DU/1999/774"⟩, ⟨18, "DU/1999/801"⟩, ⟨18, "DU/1999/1215"⟩, ⟨18, "DU/2000/26"⟩, ⟨18, "DU/2000/118"⟩, ⟨18, "DU/2000/238"⟩, ⟨18, "DU/2000/678"⟩, ⟨18, "DU/2000/948"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1995/17"⟩, ⟨0, "DU/1997/153"⟩, ⟨0, "DU/1997/944"⟩, ⟨8, "DU/1995/17"⟩, ⟨8, "DU/1997/153"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_1313

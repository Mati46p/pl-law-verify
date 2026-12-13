import PlLaw.Ext

/-! DU/2001/968: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_968
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1994/537" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1999/1215" => .obowiazujacy
  | "DU/1999/360" => .obowiazujacy
  | "DU/2000/1104" => .obowiazujacy
  | "DU/2000/118" => .obowiazujacy
  | "DU/2000/1228" => .obowiazujacy
  | "DU/2000/1324" => .obowiazujacy
  | "DU/2000/176" => .uchylony
  | "DU/2000/238" => .obowiazujacy
  | "DU/2000/26" => .obowiazujacy
  | "DU/2000/270" => .uchylony
  | "DU/2000/678" => .obowiazujacy
  | "DU/2000/703" => .obowiazujacy
  | "DU/2000/816" => .obowiazujacy
  | "DU/2000/948" => .obowiazujacy
  | "DU/2001/27" => .obowiazujacy
  | "DU/2001/298" => .uchylony
  | "DU/2001/539" => .obowiazujacy
  | "DU/2001/622" => .uchylony
  | "DU/2001/64" => .obowiazujacy
  | "DU/2001/764" => .uchylony
  | "DU/2001/784" => .uchylony
  | "DU/2001/924" => .obowiazujacy
  | "DU/2001/961" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1994/537"⟩, ⟨6, "DU/2000/703"⟩, ⟨6, "DU/2000/816"⟩, ⟨6, "DU/2000/1104"⟩, ⟨6, "DU/2000/1228"⟩, ⟨6, "DU/2000/1324"⟩, ⟨6, "DU/2001/27"⟩, ⟨6, "DU/2001/64"⟩, ⟨6, "DU/2001/539"⟩, ⟨6, "DU/2001/961"⟩, ⟨6, "DU/1991/350"⟩, ⟨7, "DU/1998/1118"⟩, ⟨7, "DU/1999/360"⟩, ⟨7, "DU/1999/774"⟩, ⟨7, "DU/1999/801"⟩, ⟨7, "DU/1999/1215"⟩, ⟨7, "DU/2000/26"⟩, ⟨7, "DU/2000/118"⟩, ⟨7, "DU/2000/238"⟩, ⟨7, "DU/2000/678"⟩, ⟨7, "DU/2000/948"⟩, ⟨7, "DU/2001/64"⟩, ⟨7, "DU/2001/924"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2001/622"⟩, ⟨6, "DU/2000/176"⟩, ⟨6, "DU/2000/270"⟩, ⟨6, "DU/2001/764"⟩, ⟨6, "DU/2001/784"⟩, ⟨7, "DU/2001/298"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_968

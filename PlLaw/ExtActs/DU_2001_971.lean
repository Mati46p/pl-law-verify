import PlLaw.Ext

/-! DU/2001/971: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_971
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/124" => .uchylony
  | "DU/1990/253" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1994/471" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/622" => .obowiazujacy
  | "DU/1996/74" => .uchylony
  | "DU/1997/153" => .uchylony
  | "DU/1997/43" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/734" => .obowiazujacy
  | "DU/1997/775" => .obowiazujacy
  | "DU/1998/1014" => .uchylony
  | "DU/1998/1060" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/1126" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/1998/602" => .uchylony
  | "DU/2000/1009" => .obowiazujacy
  | "DU/2000/1041" => .obowiazujacy
  | "DU/2000/1165" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/306" => .obowiazujacy
  | "DU/2000/550" => .uchylony
  | "DU/2000/552" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2000/985" => .obowiazujacy
  | "DU/2001/497" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1990/253"⟩, ⟨0, "DU/1997/43"⟩, ⟨0, "DU/1998/1118"⟩, ⟨0, "DU/2000/136"⟩, ⟨0, "DU/2000/306"⟩, ⟨0, "DU/2000/1165"⟩, ⟨0, "DU/2001/497"⟩, ⟨1, "DU/1996/261"⟩, ⟨1, "DU/1996/496"⟩, ⟨1, "DU/1996/622"⟩, ⟨1, "DU/1997/43"⟩, ⟨1, "DU/1997/679"⟩, ⟨1, "DU/1997/686"⟩, ⟨1, "DU/1997/734"⟩, ⟨1, "DU/1997/775"⟩, ⟨1, "DU/1998/1126"⟩, ⟨1, "DU/2000/306"⟩, ⟨1, "DU/2000/552"⟩, ⟨1, "DU/2000/718"⟩, ⟨1, "DU/2000/985"⟩, ⟨1, "DU/2000/1009"⟩, ⟨1, "DU/2000/1041"⟩, ⟨1, "DU/2001/497"⟩, ⟨1, "DU/1990/95"⟩, ⟨4, "DU/1998/578"⟩, ⟨4, "DU/2000/136"⟩, ⟨4, "DU/2000/306"⟩, ⟨4, "DU/2000/552"⟩, ⟨4, "DU/2000/718"⟩, ⟨4, "DU/2000/985"⟩, ⟨4, "DU/2000/1009"⟩, ⟨4, "DU/2000/1041"⟩, ⟨4, "DU/2001/497"⟩, ⟨7, "DU/1998/576"⟩, ⟨7, "DU/1998/1060"⟩, ⟨7, "DU/1998/1126"⟩, ⟨7, "DU/2000/136"⟩, ⟨7, "DU/2000/306"⟩, ⟨7, "DU/2000/718"⟩, ⟨7, "DU/2000/985"⟩, ⟨7, "DU/2000/1009"⟩, ⟨7, "DU/2000/1041"⟩, ⟨7, "DU/2001/497"⟩, ⟨10, "DU/1998/1060"⟩, ⟨10, "DU/2001/497"⟩, ⟨16, "DU/2001/497"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1990/124"⟩, ⟨0, "DU/1994/471"⟩, ⟨0, "DU/1997/153"⟩, ⟨1, "DU/1996/74"⟩, ⟨1, "DU/1998/1014"⟩, ⟨4, "DU/1998/1014"⟩, ⟨7, "DU/1998/1014"⟩, ⟨7, "DU/2000/550"⟩, ⟨10, "DU/1998/602"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_971

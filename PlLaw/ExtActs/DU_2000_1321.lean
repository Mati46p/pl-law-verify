import PlLaw.Ext

/-! DU/2000/1321: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_1321
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1987/202" => .uchylony
  | "DU/1991/131" => .obowiazujacy
  | "DU/1994/96" => .uchylony
  | "DU/1995/243" => .obowiazujacy
  | "DU/1995/515" => .obowiazujacy
  | "DU/1996/145" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1997/117" => .uchylony
  | "DU/1997/406" => .uchylony
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/726" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/577" => .uchylony
  | "DU/1999/778" => .obowiazujacy
  | "DU/1999/928" => .uchylony
  | "DU/2000/1158" => .obowiazujacy
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/1314" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/268" => .obowiazujacy
  | "DU/2000/489" => .uchylony
  | "DU/2000/550" => .uchylony
  | "DU/2000/718" => .obowiazujacy
  | "DU/2000/816" => .obowiazujacy
  | "DU/2000/852" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨23, "DU/1960/168"⟩, ⟨24, "DU/1960/168"⟩, ⟨25, "DU/1960/168"⟩, ⟨26, "DU/1960/168"⟩, ⟨313, "DU/1991/131"⟩, ⟨313, "DU/1995/31"⟩, ⟨313, "DU/1995/243"⟩, ⟨313, "DU/1997/726"⟩, ⟨313, "DU/1999/778"⟩, ⟨313, "DU/2000/1268"⟩, ⟨314, "DU/2000/136"⟩, ⟨314, "DU/2000/718"⟩, ⟨314, "DU/2000/816"⟩, ⟨314, "DU/2000/1158"⟩, ⟨314, "DU/2000/1314"⟩, ⟨314, "DU/1997/943"⟩, ⟨319, "DU/1999/778"⟩, ⟨319, "DU/2000/136"⟩, ⟨319, "DU/2000/268"⟩, ⟨319, "DU/2000/718"⟩, ⟨322, "DU/1995/515"⟩, ⟨322, "DU/1996/496"⟩, ⟨322, "DU/1997/554"⟩, ⟨322, "DU/1997/943"⟩, ⟨333, "DU/1974/141"⟩, ⟨348, "DU/1995/515"⟩, ⟨348, "DU/1996/496"⟩, ⟨348, "DU/1997/554"⟩, ⟨348, "DU/1997/943"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨126, "DU/1997/117"⟩, ⟨313, "DU/1994/96"⟩, ⟨313, "DU/1996/145"⟩, ⟨314, "DU/1999/928"⟩, ⟨314, "DU/2000/489"⟩, ⟨314, "DU/2000/550"⟩, ⟨314, "DU/2000/852"⟩, ⟨319, "DU/1998/577"⟩, ⟨319, "DU/2000/550"⟩, ⟨322, "DU/1987/202"⟩, ⟨322, "DU/1997/406"⟩, ⟨322, "DU/2000/489"⟩, ⟨348, "DU/1987/202"⟩, ⟨348, "DU/1997/406"⟩, ⟨348, "DU/2000/489"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_1321

import PlLaw.Ext

/-! DU/2001/45: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_45
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/408" => .uchylony
  | "DU/1992/315" => .uchylony
  | "DU/1994/591" => .obowiazujacy
  | "DU/1995/2" => .uchylony
  | "DU/1995/221" => .uchylony
  | "DU/1995/682" => .uchylony
  | "DU/1996/110" => .obowiazujacy
  | "DU/1997/1041" => .obowiazujacy
  | "DU/1997/661" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1998/1112" => .uchylony
  | "DU/1998/1115" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/756" => .obowiazujacy
  | "DU/1999/255" => .uchylony
  | "DU/1999/935" => .uchylony
  | "DU/2000/1193" => .obowiazujacy
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/28" => .uchylony
  | "DU/2000/489" => .uchylony
  | "DU/2000/948" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/770"⟩, ⟨4, "DU/1994/591"⟩, ⟨4, "DU/1996/110"⟩, ⟨4, "DU/1997/661"⟩, ⟨4, "DU/1997/769"⟩, ⟨4, "DU/1997/1041"⟩, ⟨4, "DU/1998/668"⟩, ⟨4, "DU/1998/756"⟩, ⟨4, "DU/1998/1115"⟩, ⟨4, "DU/2000/136"⟩, ⟨4, "DU/2000/948"⟩, ⟨4, "DU/2000/1193"⟩, ⟨4, "DU/2000/1268"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1995/2"⟩, ⟨0, "DU/1995/221"⟩, ⟨0, "DU/1998/1112"⟩, ⟨4, "DU/1991/408"⟩, ⟨4, "DU/1992/315"⟩, ⟨4, "DU/1995/682"⟩, ⟨4, "DU/1999/255"⟩, ⟨4, "DU/1999/935"⟩, ⟨4, "DU/2000/28"⟩, ⟨4, "DU/2000/489"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_45

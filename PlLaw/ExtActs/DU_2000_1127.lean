import PlLaw.Ext

/-! DU/2000/1127: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_1127
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/234" => .obowiazujacy
  | "DU/1991/235" => .obowiazujacy
  | "DU/1991/236" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/148" => .obowiazujacy
  | "DU/1996/2" => .uchylony
  | "DU/1996/283" => .uchylony
  | "DU/1997/518" => .obowiazujacy
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/589" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/717" => .obowiazujacy
  | "DU/1998/94" => .uchylony
  | "DU/1999/1152" => .obowiazujacy
  | "DU/1999/6" => .obowiazujacy
  | "DU/1999/802" => .uchylony
  | "DU/2000/239" => .obowiazujacy
  | "DU/2000/489" => .uchylony
  | "DU/2000/700" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1998/668"⟩, ⟨0, "DU/1998/717"⟩, ⟨0, "DU/1999/1152"⟩, ⟨0, "DU/2000/239"⟩, ⟨0, "DU/1974/141"⟩, ⟨42, "DU/1991/234"⟩, ⟨42, "DU/1994/163"⟩, ⟨42, "DU/1996/110"⟩, ⟨42, "DU/1996/355"⟩, ⟨42, "DU/1996/723"⟩, ⟨42, "DU/1997/518"⟩, ⟨42, "DU/1997/554"⟩, ⟨42, "DU/1997/589"⟩, ⟨42, "DU/1997/769"⟩, ⟨42, "DU/1999/6"⟩, ⟨47, "DU/1991/235"⟩, ⟨47, "DU/1996/148"⟩, ⟨47, "DU/1997/769"⟩, ⟨47, "DU/2000/700"⟩, ⟨50, "DU/1991/236"⟩, ⟨50, "DU/1997/518"⟩, ⟨50, "DU/1997/554"⟩, ⟨51, "DU/1974/141"⟩, ⟨52, "DU/1974/141"⟩, ⟨53, "DU/1974/141"⟩, ⟨54, "DU/1974/141"⟩, ⟨59, "DU/1974/141"⟩, ⟨60, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1998/94"⟩, ⟨0, "DU/2000/489"⟩, ⟨42, "DU/1996/2"⟩, ⟨42, "DU/1996/283"⟩, ⟨50, "DU/1999/802"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_1127

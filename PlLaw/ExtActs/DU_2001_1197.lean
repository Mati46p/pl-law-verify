import PlLaw.Ext

/-! DU/2001/1197: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_1197
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/31" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/600" => .obowiazujacy
  | "DU/1995/243" => .obowiazujacy
  | "DU/1996/409" => .obowiazujacy
  | "DU/1996/704" => .obowiazujacy
  | "DU/1997/24" => .obowiazujacy
  | "DU/1997/44" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/780" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/983" => .uchylony
  | "DU/1999/685" => .obowiazujacy
  | "DU/2000/1041" => .obowiazujacy
  | "DU/2000/1156" => .uchylony
  | "DU/2000/1158" => .obowiazujacy
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/1315" => .obowiazujacy
  | "DU/2000/550" => .uchylony
  | "DU/2000/983" => .obowiazujacy
  | "DU/2001/1085" => .obowiazujacy
  | "DU/2001/497" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/44"⟩, ⟨0, "DU/1997/770"⟩, ⟨0, "DU/1999/685"⟩, ⟨0, "DU/2000/1268"⟩, ⟨23, "DU/1991/31"⟩, ⟨23, "DU/1991/444"⟩, ⟨23, "DU/1992/86"⟩, ⟨23, "DU/1994/600"⟩, ⟨23, "DU/1996/409"⟩, ⟨23, "DU/1996/704"⟩, ⟨23, "DU/1997/24"⟩, ⟨23, "DU/1997/689"⟩, ⟨23, "DU/1997/770"⟩, ⟨23, "DU/1998/668"⟩, ⟨23, "DU/1998/1058"⟩, ⟨23, "DU/2000/983"⟩, ⟨23, "DU/2000/1041"⟩, ⟨23, "DU/2000/1315"⟩, ⟨24, "DU/1995/243"⟩, ⟨25, "DU/2000/1041"⟩, ⟨25, "DU/2000/1158"⟩, ⟨25, "DU/2001/497"⟩, ⟨25, "DU/2001/1085"⟩, ⟨25, "DU/1997/44"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨23, "DU/1997/780"⟩, ⟨23, "DU/1998/983"⟩, ⟨24, "DU/2000/1156"⟩, ⟨25, "DU/2000/550"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_1197

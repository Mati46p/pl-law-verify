import PlLaw.Ext

/-! DU/2000/70: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_70
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1961/159" => .uchylony
  | "DU/1961/30" => .uchylony
  | "DU/1964/93" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/1995/299" => .uchylony
  | "DU/1995/433" => .obowiazujacy
  | "DU/1995/504" => .obowiazujacy
  | "DU/1996/268" => .obowiazujacy
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/775" => .obowiazujacy
  | "DU/1997/31" => .obowiazujacy
  | "DU/1997/349" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/678" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/940" => .obowiazujacy
  | "DU/1998/1126" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/669" => .obowiazujacy
  | "DU/1998/872" => .obowiazujacy
  | "DU/1999/1063" => .obowiazujacy
  | "DU/1999/484" => .obowiazujacy
  | "DU/1999/966" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/741"⟩, ⟨0, "DU/1998/668"⟩, ⟨0, "DU/1999/484"⟩, ⟨0, "DU/1999/966"⟩, ⟨148, "DU/1964/93"⟩, ⟨176, "DU/1995/504"⟩, ⟨176, "DU/1996/268"⟩, ⟨176, "DU/1996/496"⟩, ⟨176, "DU/1996/775"⟩, ⟨176, "DU/1997/349"⟩, ⟨176, "DU/1997/484"⟩, ⟨176, "DU/1998/668"⟩, ⟨176, "DU/1999/484"⟩, ⟨176, "DU/1991/464"⟩, ⟨177, "DU/1995/433"⟩, ⟨177, "DU/1996/496"⟩, ⟨177, "DU/1997/31"⟩, ⟨177, "DU/1997/506"⟩, ⟨177, "DU/1997/678"⟩, ⟨177, "DU/1998/668"⟩, ⟨177, "DU/1999/964"⟩, ⟨177, "DU/1999/1063"⟩, ⟨182, "DU/1997/940"⟩, ⟨182, "DU/1998/669"⟩, ⟨186, "DU/1998/872"⟩, ⟨186, "DU/1998/1126"⟩, ⟨187, "DU/1997/741"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨150, "DU/1961/30"⟩, ⟨150, "DU/1961/159"⟩, ⟨176, "DU/1995/299"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_70

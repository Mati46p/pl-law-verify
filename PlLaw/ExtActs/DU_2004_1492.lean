import PlLaw.Ext

/-! DU/2004/1492: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2004_1492
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1989/163" => .obowiazujacy
  | "DU/1990/191" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1994/388" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2001/24" => .obowiazujacy
  | "DU/2001/42" => .obowiazujacy
  | "DU/2002/253" => .obowiazujacy
  | "DU/2003/1152" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/741"⟩, ⟨3, "DU/1990/191"⟩, ⟨3, "DU/2001/24"⟩, ⟨215, "DU/1989/163"⟩, ⟨229, "DU/1990/191"⟩, ⟨230, "DU/1991/444"⟩, ⟨231, "DU/1994/388"⟩, ⟨234, "DU/2001/42"⟩, ⟨235, "DU/2001/24"⟩, ⟨236, "DU/2002/253"⟩, ⟨242, "DU/2003/717"⟩, ⟨262, "DU/2003/1152"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_1492

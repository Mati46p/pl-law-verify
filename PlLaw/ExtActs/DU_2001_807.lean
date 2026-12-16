import PlLaw.Ext

/-! DU/2001/807: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_807
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1996/561" => .obowiazujacy
  | "DU/1996/775" => .obowiazujacy
  | "DU/1997/673" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/945" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/1999/1178" => .uchylony
  | "DU/2000/1315" => .obowiazujacy
  | "DU/2000/306" => .obowiazujacy
  | "DU/2000/383" => .obowiazujacy
  | "DU/2000/703" => .obowiazujacy
  | "DU/2000/948" => .obowiazujacy
  | "DU/2001/637" => .obowiazujacy
  | "DU/2001/745" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1996/561"⟩, ⟨0, "DU/1996/775"⟩, ⟨0, "DU/1997/184"⟩, ⟨0, "DU/1997/603"⟩, ⟨0, "DU/1997/673"⟩, ⟨0, "DU/1997/770"⟩, ⟨0, "DU/1997/926"⟩, ⟨0, "DU/1998/668"⟩, ⟨0, "DU/1999/400"⟩, ⟨0, "DU/2000/180"⟩, ⟨0, "DU/2000/306"⟩, ⟨0, "DU/2000/383"⟩, ⟨0, "DU/2000/703"⟩, ⟨0, "DU/2000/948"⟩, ⟨0, "DU/2000/1315"⟩, ⟨0, "DU/2001/637"⟩, ⟨0, "DU/2001/745"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1997/945"⟩, ⟨0, "DU/1999/1178"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_807

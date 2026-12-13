import PlLaw.Ext

/-! DU/2001/637: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_637
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1993/202" => .uchylony
  | "DU/1993/82" => .obowiazujacy
  | "DU/1994/385" => .obowiazujacy
  | "DU/1996/235" => .obowiazujacy
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1996/775" => .obowiazujacy
  | "DU/1997/164" => .obowiazujacy
  | "DU/1997/298" => .uchylony
  | "DU/1997/673" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1997/945" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/1999/1178" => .uchylony
  | "DU/2000/1315" => .obowiazujacy
  | "DU/2000/1319" => .uchylony
  | "DU/2000/306" => .obowiazujacy
  | "DU/2000/383" => .obowiazujacy
  | "DU/2000/703" => .obowiazujacy
  | "DU/2000/948" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1993/82"⟩, ⟨0, "DU/1996/235"⟩, ⟨0, "DU/1996/496"⟩, ⟨0, "DU/1996/561"⟩, ⟨0, "DU/1997/603"⟩, ⟨0, "DU/1997/943"⟩, ⟨3, "DU/1994/385"⟩, ⟨3, "DU/1997/164"⟩, ⟨3, "DU/1997/691"⟩, ⟨4, "DU/1996/561"⟩, ⟨4, "DU/1996/775"⟩, ⟨4, "DU/1997/184"⟩, ⟨4, "DU/1997/603"⟩, ⟨4, "DU/1997/673"⟩, ⟨4, "DU/1997/770"⟩, ⟨4, "DU/1997/926"⟩, ⟨4, "DU/1998/668"⟩, ⟨4, "DU/1999/400"⟩, ⟨4, "DU/2000/180"⟩, ⟨4, "DU/2000/306"⟩, ⟨4, "DU/2000/383"⟩, ⟨4, "DU/2000/703"⟩, ⟨4, "DU/2000/948"⟩, ⟨4, "DU/2000/1315"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨3, "DU/1993/202"⟩, ⟨3, "DU/1997/298"⟩, ⟨3, "DU/2000/1319"⟩, ⟨4, "DU/1997/945"⟩, ⟨4, "DU/1999/1178"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_637

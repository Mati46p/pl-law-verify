import PlLaw.Ext

/-! DU/2002/361: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_361
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/31" => .obowiazujacy
  | "DU/1994/195" => .uchylony
  | "DU/1994/396" => .obowiazujacy
  | "DU/1995/601" => .obowiazujacy
  | "DU/1997/43" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1998/1060" => .obowiazujacy
  | "DU/1998/1119" => .uchylony
  | "DU/1998/602" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/847" => .uchylony
  | "DU/1998/983" => .uchylony
  | "DU/1999/1044" => .uchylony
  | "DU/2000/1041" => .obowiazujacy
  | "DU/2000/306" => .obowiazujacy
  | "DU/2001/1591" => .uchylony
  | "DU/2001/1623" => .obowiazujacy
  | "DU/2001/459" => .obowiazujacy
  | "DU/2001/497" => .obowiazujacy
  | "DU/2001/971" => .obowiazujacy
  | "DU/2002/220" => .obowiazujacy
  | "DU/2002/84" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨20, "DU/2002/220"⟩, ⟨20, "DU/1990/95"⟩, ⟨26, "DU/1998/1060"⟩, ⟨26, "DU/2001/497"⟩, ⟨26, "DU/2001/971"⟩, ⟨26, "DU/2002/220"⟩, ⟨67, "DU/1991/31"⟩, ⟨76, "DU/1994/396"⟩, ⟨76, "DU/1995/601"⟩, ⟨76, "DU/2000/306"⟩, ⟨76, "DU/2001/497"⟩, ⟨95, "DU/1964/93"⟩, ⟨109, "DU/1997/43"⟩, ⟨109, "DU/1997/679"⟩, ⟨109, "DU/1997/770"⟩, ⟨109, "DU/1998/668"⟩, ⟨123, "DU/2000/1041"⟩, ⟨123, "DU/2001/459"⟩, ⟨123, "DU/2001/574"⟩, ⟨123, "DU/2001/1623"⟩, ⟨146, "DU/1994/396"⟩, ⟨146, "DU/1995/601"⟩, ⟨146, "DU/2000/306"⟩, ⟨146, "DU/2001/497"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨20, "DU/2001/1591"⟩, ⟨26, "DU/1998/602"⟩, ⟨67, "DU/2002/84"⟩, ⟨76, "DU/1994/195"⟩, ⟨76, "DU/1998/847"⟩, ⟨76, "DU/1999/1044"⟩, ⟨123, "DU/1998/983"⟩, ⟨123, "DU/1998/1119"⟩, ⟨146, "DU/1994/195"⟩, ⟨146, "DU/1998/847"⟩, ⟨146, "DU/1999/1044"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_361

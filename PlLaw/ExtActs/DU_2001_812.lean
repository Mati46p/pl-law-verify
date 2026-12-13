import PlLaw.Ext

/-! DU/2001/812: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_812
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/442" => .uchylony
  | "DU/1999/1178" => .uchylony
  | "DU/1999/572" => .uchylony
  | "DU/1999/703" => .obowiazujacy
  | "DU/1999/931" => .obowiazujacy
  | "DU/1999/95" => .uchylony
  | "DU/2000/1103" => .obowiazujacy
  | "DU/2000/1193" => .obowiazujacy
  | "DU/2000/1216" => .uchylony
  | "DU/2000/1250" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/462" => .obowiazujacy
  | "DU/2000/816" => .obowiazujacy
  | "DU/2000/958" => .obowiazujacy
  | "DU/2001/143" => .obowiazujacy
  | "DU/2001/247" => .uchylony
  | "DU/2001/298" => .uchylony
  | "DU/2001/509" => .obowiazujacy
  | "DU/2001/580" => .uchylony
  | "DU/2001/679" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/1999/703"⟩, ⟨24, "DU/2000/958"⟩, ⟨24, "DU/2000/1193"⟩, ⟨24, "DU/2001/509"⟩, ⟨40, "DU/2000/1250"⟩, ⟨48, "DU/2000/1250"⟩, ⟨72, "DU/1999/931"⟩, ⟨72, "DU/2000/816"⟩, ⟨72, "DU/2000/1103"⟩, ⟨72, "DU/2001/143"⟩, ⟨72, "DU/2000/1250"⟩, ⟨117, "DU/2000/136"⟩, ⟨117, "DU/2000/462"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨24, "DU/1999/1178"⟩, ⟨24, "DU/2001/679"⟩, ⟨72, "DU/1999/572"⟩, ⟨72, "DU/2000/1216"⟩, ⟨72, "DU/1991/442"⟩, ⟨96, "DU/1991/442"⟩, ⟨117, "DU/1999/95"⟩, ⟨117, "DU/2001/247"⟩, ⟨117, "DU/2001/298"⟩, ⟨117, "DU/2001/580"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_812

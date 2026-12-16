import PlLaw.Ext

/-! DU/2000/1041: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_1041
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/31" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1994/509" => .uchylony
  | "DU/1996/405" => .uchylony
  | "DU/1997/153" => .uchylony
  | "DU/1998/1014" => .uchylony
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/1998/872" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1998/983" => .uchylony
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/550" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨24, "DU/1990/95"⟩, ⟨25, "DU/1991/31"⟩, ⟨36, "DU/1998/578"⟩, ⟨37, "DU/1998/576"⟩, ⟨38, "DU/1998/872"⟩, ⟨39, "DU/1998/887"⟩, ⟨41, "DU/2000/136"⟩, ⟨45, "DU/1991/444"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1998/983"⟩, ⟨31, "DU/1994/509"⟩, ⟨34, "DU/1996/405"⟩, ⟨35, "DU/1997/153"⟩, ⟨40, "DU/1998/1014"⟩, ⟨42, "DU/2000/550"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_1041

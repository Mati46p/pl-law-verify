import PlLaw.Ext

/-! DU/1992/84: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1992_84
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/117" => .obowiazujacy
  | "DU/1982/267" => .uchylony
  | "DU/1983/68" => .uchylony
  | "DU/1984/268" => .obowiazujacy
  | "DU/1986/1" => .uchylony
  | "DU/1989/190" => .obowiazujacy
  | "DU/1990/19" => .uchylony
  | "DU/1990/206" => .obowiazujacy
  | "DU/1990/298" => .uchylony
  | "DU/1990/390" => .obowiazujacy
  | "DU/1990/506" => .uchylony
  | "DU/1990/58" => .uchylony
  | "DU/1990/59" => .uchylony
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/372" => .uchylony
  | "DU/1991/422" => .uchylony
  | "DU/1991/450" => .uchylony
  | "DU/1991/457" => .uchylony
  | "DU/1991/491" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1990/206"⟩, ⟨0, "DU/1974/117"⟩, ⟨5, "DU/1984/268"⟩, ⟨5, "DU/1989/190"⟩, ⟨5, "DU/1990/206"⟩, ⟨5, "DU/1990/390"⟩, ⟨5, "DU/1991/24"⟩, ⟨5, "DU/1991/350"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1983/68"⟩, ⟨0, "DU/1991/450"⟩, ⟨5, "DU/1982/267"⟩, ⟨5, "DU/1986/1"⟩, ⟨5, "DU/1990/58"⟩, ⟨5, "DU/1990/506"⟩, ⟨5, "DU/1991/422"⟩, ⟨8, "DU/1990/19"⟩, ⟨8, "DU/1990/59"⟩, ⟨8, "DU/1990/298"⟩, ⟨8, "DU/1991/372"⟩, ⟨8, "DU/1991/457"⟩, ⟨8, "DU/1991/491"⟩, ⟨18, "DU/1991/457"⟩, ⟨48, "DU/1991/450"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1992_84

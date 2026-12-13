import PlLaw.Ext

/-! DU/2000/1: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_1
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1975/105" => .uchylony
  | "DU/1983/144" => .uchylony
  | "DU/1989/192" => .obowiazujacy
  | "DU/1990/206" => .obowiazujacy
  | "DU/1991/422" => .uchylony
  | "DU/1995/17" => .uchylony
  | "DU/1995/439" => .obowiazujacy
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/461" => .obowiazujacy
  | "DU/1996/775" => .obowiazujacy
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨83, "DU/1995/439"⟩, ⟨83, "DU/1996/775"⟩, ⟨83, "DU/1997/554"⟩, ⟨83, "DU/1997/769"⟩, ⟨83, "DU/1998/632"⟩, ⟨83, "DU/1998/668"⟩, ⟨126, "DU/1989/192"⟩, ⟨126, "DU/1990/206"⟩, ⟨126, "DU/1996/110"⟩, ⟨126, "DU/1996/461"⟩, ⟨126, "DU/1998/668"⟩, ⟨126, "DU/1998/1118"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨126, "DU/1983/144"⟩, ⟨126, "DU/1991/422"⟩, ⟨126, "DU/1995/17"⟩, ⟨126, "DU/1975/105"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_1

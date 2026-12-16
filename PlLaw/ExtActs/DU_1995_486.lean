import PlLaw.Ext

/-! DU/1995/486: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1995_486
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1981/58" => .obowiazujacy
  | "DU/1985/162" => .uchylony
  | "DU/1985/50" => .uchylony
  | "DU/1985/99" => .uchylony
  | "DU/1989/192" => .obowiazujacy
  | "DU/1990/198" => .obowiazujacy
  | "DU/1991/127" => .uchylony
  | "DU/1991/446" => .uchylony
  | "DU/1991/464" => .obowiazujacy
  | "DU/1993/212" => .obowiazujacy
  | "DU/1993/629" => .uchylony
  | "DU/1994/118" => .uchylony
  | "DU/1994/384" => .uchylony
  | "DU/1994/388" => .obowiazujacy
  | "DU/1994/415" => .uchylony
  | "DU/1994/601" => .uchylony
  | "DU/1994/96" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1981/58"⟩, ⟨0, "DU/1989/192"⟩, ⟨0, "DU/1990/198"⟩, ⟨8, "DU/1991/464"⟩, ⟨8, "DU/1993/212"⟩, ⟨8, "DU/1994/388"⟩, ⟨12, "DU/1991/464"⟩, ⟨12, "DU/1993/212"⟩, ⟨12, "DU/1994/388"⟩, ⟨14, "DU/1981/58"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1985/50"⟩, ⟨0, "DU/1985/162"⟩, ⟨8, "DU/1991/127"⟩, ⟨8, "DU/1991/446"⟩, ⟨8, "DU/1993/629"⟩, ⟨8, "DU/1994/96"⟩, ⟨8, "DU/1994/118"⟩, ⟨8, "DU/1994/384"⟩, ⟨8, "DU/1994/415"⟩, ⟨8, "DU/1994/601"⟩, ⟨8, "DU/1985/99"⟩, ⟨12, "DU/1991/127"⟩, ⟨12, "DU/1991/446"⟩, ⟨12, "DU/1993/629"⟩, ⟨12, "DU/1994/96"⟩, ⟨12, "DU/1994/118"⟩, ⟨12, "DU/1994/384"⟩, ⟨12, "DU/1994/415"⟩, ⟨12, "DU/1994/601"⟩, ⟨12, "DU/1985/99"⟩, ⟨13, "DU/1985/99"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1995_486

import PlLaw.Ext

/-! DU/1994/363: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1994_363
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1985/99" => .uchylony
  | "DU/1990/191" => .obowiazujacy
  | "DU/1990/253" => .obowiazujacy
  | "DU/1990/541" => .obowiazujacy
  | "DU/1991/127" => .uchylony
  | "DU/1991/151" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/446" => .uchylony
  | "DU/1991/464" => .obowiazujacy
  | "DU/1992/20" => .obowiazujacy
  | "DU/1992/254" => .obowiazujacy
  | "DU/1992/455" => .uchylony
  | "DU/1992/85" => .obowiazujacy
  | "DU/1993/180" => .obowiazujacy
  | "DU/1993/212" => .obowiazujacy
  | "DU/1993/29" => .obowiazujacy
  | "DU/1993/629" => .uchylony
  | "DU/1994/118" => .uchylony
  | "DU/1994/285" => .obowiazujacy
  | "DU/1994/3" => .obowiazujacy
  | "DU/1994/96" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/1991/444"⟩, ⟨3, "DU/1992/85"⟩, ⟨3, "DU/1992/254"⟩, ⟨3, "DU/1994/3"⟩, ⟨3, "DU/1991/464"⟩, ⟨3, "DU/1993/23"⟩, ⟨3, "DU/1993/29"⟩, ⟨4, "DU/1991/464"⟩, ⟨4, "DU/1993/212"⟩, ⟨5, "DU/1990/191"⟩, ⟨5, "DU/1990/253"⟩, ⟨5, "DU/1990/541"⟩, ⟨5, "DU/1991/151"⟩, ⟨5, "DU/1992/20"⟩, ⟨5, "DU/1993/180"⟩, ⟨5, "DU/1994/3"⟩, ⟨5, "DU/1994/285"⟩, ⟨45, "DU/1994/3"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨4, "DU/1991/127"⟩, ⟨4, "DU/1991/446"⟩, ⟨4, "DU/1992/455"⟩, ⟨4, "DU/1993/629"⟩, ⟨4, "DU/1994/96"⟩, ⟨4, "DU/1994/118"⟩, ⟨4, "DU/1985/99"⟩, ⟨44, "DU/1985/99"⟩, ⟨48, "DU/1991/446"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1994_363

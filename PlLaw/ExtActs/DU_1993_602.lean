import PlLaw.Ext

/-! DU/1993/602: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1993_602
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/117" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1983/33" => .obowiazujacy
  | "DU/1983/68" => .uchylony
  | "DU/1988/132" => .obowiazujacy
  | "DU/1989/192" => .obowiazujacy
  | "DU/1989/24" => .uchylony
  | "DU/1990/197" => .obowiazujacy
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/206" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1991/450" => .uchylony
  | "DU/1991/75" => .obowiazujacy
  | "DU/1992/254" => .obowiazujacy
  | "DU/1992/84" => .obowiazujacy
  | "DU/1992/85" => .obowiazujacy
  | "DU/1993/583" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1990/198"⟩, ⟨0, "DU/1990/206"⟩, ⟨0, "DU/1992/84"⟩, ⟨0, "DU/1974/117"⟩, ⟨3, "DU/1982/19"⟩, ⟨3, "DU/1982/187"⟩, ⟨3, "DU/1982/214"⟩, ⟨3, "DU/1983/33"⟩, ⟨3, "DU/1988/132"⟩, ⟨3, "DU/1989/192"⟩, ⟨3, "DU/1990/197"⟩, ⟨3, "DU/1990/206"⟩, ⟨3, "DU/1990/423"⟩, ⟨3, "DU/1991/425"⟩, ⟨3, "DU/1992/252"⟩, ⟨3, "DU/1992/254"⟩, ⟨3, "DU/1992/451"⟩, ⟨4, "DU/1991/75"⟩, ⟨4, "DU/1992/85"⟩, ⟨4, "DU/1993/133"⟩, ⟨5, "DU/1992/84"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1983/68"⟩, ⟨0, "DU/1991/450"⟩, ⟨3, "DU/1989/24"⟩, ⟨3, "DU/1991/450"⟩, ⟨4, "DU/1991/450"⟩, ⟨5, "DU/1991/450"⟩, ⟨5, "DU/1993/583"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1993_602

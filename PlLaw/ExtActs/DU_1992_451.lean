import PlLaw.Ext

/-! DU/1992/451: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1992_451
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/66" => .uchylony
  | "DU/1968/165" => .uchylony
  | "DU/1974/83" => .uchylony
  | "DU/1981/84" => .uchylony
  | "DU/1981/85" => .uchylony
  | "DU/1982/19" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1982/61" => .uchylony
  | "DU/1983/293" => .uchylony
  | "DU/1983/33" => .obowiazujacy
  | "DU/1985/59" => .uchylony
  | "DU/1988/132" => .obowiazujacy
  | "DU/1988/136" => .uchylony
  | "DU/1989/161" => .uchylony
  | "DU/1989/178" => .obowiazujacy
  | "DU/1989/192" => .obowiazujacy
  | "DU/1989/24" => .uchylony
  | "DU/1990/121" => .obowiazujacy
  | "DU/1990/197" => .obowiazujacy
  | "DU/1990/206" => .obowiazujacy
  | "DU/1990/307" => .uchylony
  | "DU/1991/234" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1991/450" => .uchylony
  | "DU/1992/254" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨41, "DU/1982/19"⟩, ⟨41, "DU/1982/187"⟩, ⟨41, "DU/1982/214"⟩, ⟨41, "DU/1983/33"⟩, ⟨41, "DU/1988/132"⟩, ⟨41, "DU/1989/192"⟩, ⟨41, "DU/1990/197"⟩, ⟨41, "DU/1990/206"⟩, ⟨41, "DU/1990/423"⟩, ⟨41, "DU/1991/425"⟩, ⟨41, "DU/1992/252"⟩, ⟨41, "DU/1992/254"⟩, ⟨42, "DU/1982/214"⟩, ⟨42, "DU/1984/187"⟩, ⟨42, "DU/1988/132"⟩, ⟨42, "DU/1989/178"⟩, ⟨42, "DU/1990/121"⟩, ⟨42, "DU/1991/234"⟩, ⟨42, "DU/1991/400"⟩, ⟨42, "DU/1991/425"⟩, ⟨42, "DU/1992/254"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨3, "DU/1960/66"⟩, ⟨3, "DU/1968/165"⟩, ⟨3, "DU/1982/61"⟩, ⟨4, "DU/1974/83"⟩, ⟨5, "DU/1983/293"⟩, ⟨32, "DU/1960/66"⟩, ⟨32, "DU/1968/165"⟩, ⟨32, "DU/1982/61"⟩, ⟨33, "DU/1981/84"⟩, ⟨34, "DU/1981/85"⟩, ⟨35, "DU/1985/59"⟩, ⟨36, "DU/1988/136"⟩, ⟨37, "DU/1989/161"⟩, ⟨38, "DU/1990/307"⟩, ⟨41, "DU/1989/24"⟩, ⟨41, "DU/1991/450"⟩, ⟨42, "DU/1989/24"⟩, ⟨46, "DU/1990/307"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1992_451

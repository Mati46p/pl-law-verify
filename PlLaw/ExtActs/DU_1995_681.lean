import PlLaw.Ext

/-! DU/1995/681: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1995_681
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
  | "DU/1993/602" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/385" => .obowiazujacy
  | "DU/1994/482" => .obowiazujacy
  | "DU/1994/509" => .uchylony
  | "DU/1994/537" => .obowiazujacy
  | "DU/1994/547" => .obowiazujacy
  | "DU/1995/17" => .uchylony
  | "DU/1995/473" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1992/84"⟩, ⟨0, "DU/1993/602"⟩, ⟨0, "DU/1994/385"⟩, ⟨0, "DU/1995/473"⟩, ⟨12, "DU/1990/198"⟩, ⟨12, "DU/1990/206"⟩, ⟨12, "DU/1992/84"⟩, ⟨12, "DU/1993/602"⟩, ⟨12, "DU/1994/37"⟩, ⟨12, "DU/1974/117"⟩, ⟨16, "DU/1982/19"⟩, ⟨16, "DU/1982/187"⟩, ⟨16, "DU/1982/214"⟩, ⟨16, "DU/1983/33"⟩, ⟨16, "DU/1988/132"⟩, ⟨16, "DU/1989/192"⟩, ⟨16, "DU/1990/197"⟩, ⟨16, "DU/1990/206"⟩, ⟨16, "DU/1990/423"⟩, ⟨16, "DU/1991/425"⟩, ⟨16, "DU/1992/252"⟩, ⟨16, "DU/1992/254"⟩, ⟨16, "DU/1992/451"⟩, ⟨16, "DU/1993/602"⟩, ⟨16, "DU/1994/163"⟩, ⟨16, "DU/1994/547"⟩, ⟨19, "DU/1991/75"⟩, ⟨19, "DU/1992/85"⟩, ⟨19, "DU/1993/133"⟩, ⟨19, "DU/1993/602"⟩, ⟨19, "DU/1993/645"⟩, ⟨19, "DU/1994/482"⟩, ⟨22, "DU/1994/537"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1991/450"⟩, ⟨0, "DU/1993/583"⟩, ⟨0, "DU/1995/17"⟩, ⟨12, "DU/1983/68"⟩, ⟨12, "DU/1991/450"⟩, ⟨12, "DU/1995/17"⟩, ⟨16, "DU/1989/24"⟩, ⟨16, "DU/1991/450"⟩, ⟨16, "DU/1994/509"⟩, ⟨19, "DU/1991/450"⟩, ⟨19, "DU/1995/17"⟩, ⟨23, "DU/1995/17"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1995_681

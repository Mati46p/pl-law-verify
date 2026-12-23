import PlLaw.Ext

/-! DU/1996/367: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1996_367
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/124" => .obowiazujacy
  | "DU/1983/33" => .obowiazujacy
  | "DU/1984/241" => .uchylony
  | "DU/1985/137" => .uchylony
  | "DU/1985/138" => .uchylony
  | "DU/1985/98" => .uchylony
  | "DU/1986/202" => .uchylony
  | "DU/1990/206" => .obowiazujacy
  | "DU/1991/470" => .uchylony
  | "DU/1993/213" => .obowiazujacy
  | "DU/1994/25" => .uchylony
  | "DU/1994/355" => .uchylony
  | "DU/1994/421" => .uchylony
  | "DU/1994/48" => .uchylony
  | "DU/1994/509" => .uchylony
  | "DU/1994/593" => .obowiazujacy
  | "DU/1994/70" => .uchylony
  | "DU/1995/163" => .uchylony
  | "DU/1995/17" => .uchylony
  | "DU/1995/406" => .uchylony
  | "DU/1995/59" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨26, "DU/1993/213"⟩, ⟨26, "DU/1994/593"⟩, ⟨26, "DU/1995/59"⟩, ⟨31, "DU/1982/124"⟩, ⟨31, "DU/1982/187"⟩, ⟨31, "DU/1983/33"⟩, ⟨31, "DU/1990/206"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1994/70"⟩, ⟨0, "DU/1994/509"⟩, ⟨0, "DU/1995/163"⟩, ⟨0, "DU/1985/138"⟩, ⟨22, "DU/1994/48"⟩, ⟨22, "DU/1995/163"⟩, ⟨22, "DU/1984/241"⟩, ⟨26, "DU/1991/470"⟩, ⟨26, "DU/1985/98"⟩, ⟨27, "DU/1994/25"⟩, ⟨27, "DU/1994/355"⟩, ⟨27, "DU/1994/421"⟩, ⟨27, "DU/1994/509"⟩, ⟨27, "DU/1995/163"⟩, ⟨27, "DU/1995/406"⟩, ⟨27, "DU/1985/137"⟩, ⟨31, "DU/1986/202"⟩, ⟨31, "DU/1995/17"⟩, ⟨32, "DU/1985/138"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1996_367

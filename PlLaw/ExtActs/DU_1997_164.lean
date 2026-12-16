import PlLaw.Ext

/-! DU/1997/164: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_164
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1983/32" => .uchylony
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/450" => .uchylony
  | "DU/1992/229" => .uchylony
  | "DU/1992/443" => .uchylony
  | "DU/1992/84" => .obowiazujacy
  | "DU/1993/583" => .uchylony
  | "DU/1993/602" => .obowiazujacy
  | "DU/1994/385" => .obowiazujacy
  | "DU/1995/154" => .uchylony
  | "DU/1995/17" => .uchylony
  | "DU/1995/473" => .obowiazujacy
  | "DU/1995/681" => .obowiazujacy
  | "DU/1996/395" => .obowiazujacy
  | "DU/1996/461" => .obowiazujacy
  | "DU/1996/636" => .uchylony
  | "DU/1996/687" => .uchylony
  | "DU/1997/153" => .uchylony
  | "DU/1997/164" => .obowiazujacy
  | "DU/1997/676" => .uchylony
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/351" => .uchylony
  | "DU/1998/473" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1999/801"⟩, ⟨0, "DU/1997/164"⟩, ⟨1, "DU/1997/691"⟩, ⟨2, "DU/1999/801"⟩, ⟨4, "DU/1997/164"⟩, ⟨5, "DU/1997/691"⟩, ⟨6, "DU/1999/801"⟩, ⟨19, "DU/1990/95"⟩, ⟨20, "DU/1992/84"⟩, ⟨20, "DU/1993/602"⟩, ⟨20, "DU/1994/385"⟩, ⟨20, "DU/1995/473"⟩, ⟨20, "DU/1995/681"⟩, ⟨20, "DU/1996/395"⟩, ⟨20, "DU/1996/461"⟩, ⟨20, "DU/1997/164"⟩, ⟨20, "DU/1997/725"⟩, ⟨20, "DU/1997/943"⟩, ⟨23, "DU/1994/385"⟩, ⟨23, "DU/1997/164"⟩, ⟨23, "DU/1998/1118"⟩, ⟨46, "DU/1990/95"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨15, "DU/1992/229"⟩, ⟨15, "DU/1992/443"⟩, ⟨20, "DU/1991/450"⟩, ⟨20, "DU/1993/583"⟩, ⟨20, "DU/1995/17"⟩, ⟨20, "DU/1996/636"⟩, ⟨20, "DU/1996/687"⟩, ⟨20, "DU/1997/676"⟩, ⟨20, "DU/1998/351"⟩, ⟨21, "DU/1991/450"⟩, ⟨22, "DU/1995/154"⟩, ⟨22, "DU/1997/153"⟩, ⟨22, "DU/1998/473"⟩, ⟨22, "DU/1983/32"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_164

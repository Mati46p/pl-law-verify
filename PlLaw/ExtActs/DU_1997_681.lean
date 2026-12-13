import PlLaw.Ext

/-! DU/1997/681: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_681
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/408" => .uchylony
  | "DU/1991/452" => .uchylony
  | "DU/1992/315" => .uchylony
  | "DU/1993/211" => .obowiazujacy
  | "DU/1993/68" => .uchylony
  | "DU/1994/591" => .obowiazujacy
  | "DU/1995/682" => .uchylony
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/496" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/153" => .uchylony
  | "DU/1997/272" => .obowiazujacy
  | "DU/1997/369" => .uchylony
  | "DU/1997/468" => .uchylony
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/661" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨14, "DU/1993/211"⟩, ⟨14, "DU/1996/496"⟩, ⟨14, "DU/1997/152"⟩, ⟨14, "DU/1997/272"⟩, ⟨14, "DU/1997/554"⟩, ⟨47, "DU/1964/93"⟩, ⟨98, "DU/1994/591"⟩, ⟨98, "DU/1996/110"⟩, ⟨98, "DU/1997/661"⟩, ⟨181, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨14, "DU/1991/452"⟩, ⟨14, "DU/1993/68"⟩, ⟨14, "DU/1997/369"⟩, ⟨98, "DU/1991/408"⟩, ⟨98, "DU/1992/315"⟩, ⟨98, "DU/1995/682"⟩, ⟨149, "DU/1991/408"⟩, ⟨171, "DU/1997/153"⟩, ⟨171, "DU/1997/468"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_681

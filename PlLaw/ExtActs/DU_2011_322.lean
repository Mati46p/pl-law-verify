import PlLaw.Ext

/-! DU/2011/322: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_322
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1993/211" => .obowiazujacy
  | "DU/1996/55" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/84" => .uchylony
  | "DU/2006/1043" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨89, "DU/1964/93"⟩, ⟨96, "DU/1964/93"⟩, ⟨98, "DU/1960/168"⟩, ⟨114, "DU/1996/55"⟩, ⟨148, "DU/1993/211"⟩, ⟨181, "DU/2006/1043"⟩, ⟨182, "DU/2013/1650"⟩, ⟨183, "DU/2013/1650"⟩, ⟨184, "DU/2013/1650"⟩, ⟨185, "DU/2013/1650"⟩, ⟨188, "DU/2013/1650"⟩, ⟨307, "DU/2001/1148"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨344, "DU/2001/84"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_322

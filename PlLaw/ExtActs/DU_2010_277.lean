import PlLaw.Ext

/-! DU/2010/277: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2010_277
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1995/439" => .obowiazujacy
  | "DU/1997/883" => .uchylony
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2002/1674" => .obowiazujacy
  | "DU/2002/926" => .uchylony
  | "DU/2004/1800" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2006/1043" => .obowiazujacy
  | "DU/2008/848" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨15, "DU/1995/439"⟩, ⟨74, "DU/1995/439"⟩, ⟨161, "DU/2002/1674"⟩, ⟨185, "DU/2001/1148"⟩, ⟨356, "DU/2006/1043"⟩, ⟨459, "DU/2004/2135"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨57, "DU/2004/1800"⟩, ⟨75, "DU/2002/926"⟩, ⟨75, "DU/1997/883"⟩, ⟨185, "DU/2008/848"⟩, ⟨618, "DU/2004/1800"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_277

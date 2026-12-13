import PlLaw.Ext

/-! DU/2004/963: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2004_963
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1997/117" => .uchylony
  | "DU/1999/930" => .obowiazujacy
  | "DU/2000/703" => .obowiazujacy
  | "DU/2000/717" => .obowiazujacy
  | "DU/2001/1149" => .obowiazujacy
  | "DU/2002/1178" => .obowiazujacy
  | "DU/2002/1803" => .obowiazujacy
  | "DU/2002/365" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2002/804" => .obowiazujacy
  | "DU/2003/1302" => .uchylony
  | "DU/2003/774" => .obowiazujacy
  | "DU/2004/257" => .uchylony
  | "DU/2004/623" => .obowiazujacy
  | "DU/2004/894" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨26, "DU/1960/168"⟩, ⟨58, "DU/1960/168"⟩, ⟨186, "DU/1999/930"⟩, ⟨186, "DU/2000/703"⟩, ⟨186, "DU/2000/717"⟩, ⟨186, "DU/2001/82"⟩, ⟨186, "DU/2001/1149"⟩, ⟨186, "DU/2002/365"⟩, ⟨186, "DU/2002/676"⟩, ⟨186, "DU/2002/804"⟩, ⟨186, "DU/2002/1178"⟩, ⟨186, "DU/2002/1803"⟩, ⟨186, "DU/2003/774"⟩, ⟨186, "DU/2003/1569"⟩, ⟨186, "DU/2004/623"⟩, ⟨186, "DU/2004/894"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨5, "DU/1997/117"⟩, ⟨186, "DU/2003/1302"⟩, ⟨186, "DU/2004/257"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_963

import PlLaw.Ext

/-! DU/2009/33: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_33
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1989/92" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1996/410" => .uchylony
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/2003/1143" => .obowiazujacy
  | "DU/2003/1175" => .uchylony
  | "DU/2003/1608" => .obowiazujacy
  | "DU/2004/1252" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2006/1121" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2007/1243" => .obowiazujacy
  | "DU/2007/589" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨299, "DU/1974/141"⟩, ⟨303, "DU/1989/92"⟩, ⟨310, "DU/1991/350"⟩, ⟨319, "DU/1997/152"⟩, ⟨322, "DU/1997/776"⟩, ⟨345, "DU/2003/1143"⟩, ⟨349, "DU/2003/1608"⟩, ⟨350, "DU/2004/593"⟩, ⟨353, "DU/2004/1252"⟩, ⟨356, "DU/2004/2135"⟩, ⟨359, "DU/2006/1121"⟩, ⟨360, "DU/2006/1635"⟩, ⟨363, "DU/2007/589"⟩, ⟨409, "DU/2007/1243"⟩, ⟨434, "DU/1997/152"⟩, ⟨445, "DU/1991/350"⟩, ⟨445, "DU/1997/152"⟩, ⟨445, "DU/2003/1143"⟩, ⟨445, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨3, "DU/2003/1175"⟩, ⟨316, "DU/1996/410"⟩, ⟨342, "DU/2003/1175"⟩, ⟨435, "DU/1996/410"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_33

import PlLaw.Ext

/-! DU/2009/33: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_33
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1989/92" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1996/410" => .uchylony
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2000/948" => .obowiazujacy
  | "DU/2002/1673" => .obowiazujacy
  | "DU/2003/1143" => .obowiazujacy
  | "DU/2003/1175" => .uchylony
  | "DU/2003/1608" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/1252" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2006/1121" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2007/1243" => .obowiazujacy
  | "DU/2007/1378" => .obowiazujacy
  | "DU/2007/589" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨250, "DU/1974/141"⟩, ⟨254, "DU/1989/92"⟩, ⟨261, "DU/1991/350"⟩, ⟨264, "DU/1991/425"⟩, ⟨270, "DU/1997/152"⟩, ⟨273, "DU/1997/776"⟩, ⟨276, "DU/1998/887"⟩, ⟨289, "DU/2000/948"⟩, ⟨290, "DU/2002/1673"⟩, ⟨296, "DU/2003/1143"⟩, ⟨300, "DU/2003/1608"⟩, ⟨301, "DU/2004/593"⟩, ⟨304, "DU/2004/1252"⟩, ⟨307, "DU/2004/2135"⟩, ⟨311, "DU/2006/1121"⟩, ⟨312, "DU/2006/1635"⟩, ⟨315, "DU/2007/589"⟩, ⟨318, "DU/2007/1378"⟩, ⟨360, "DU/2007/1243"⟩, ⟨363, "DU/1995/654"⟩, ⟨385, "DU/1997/152"⟩, ⟨390, "DU/1991/425"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2004/1001"⟩, ⟨267, "DU/1996/410"⟩, ⟨293, "DU/2003/1175"⟩, ⟨386, "DU/1996/410"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_33

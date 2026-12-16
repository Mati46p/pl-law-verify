import PlLaw.Ext

/-! DU/2014/598: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2014_598
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2002/253" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/1252" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2006/1121" => .obowiazujacy
  | "DU/2007/589" => .obowiazujacy
  | "DU/2011/1385" => .obowiazujacy
  | "DU/2013/1291" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/1998/1118"⟩, ⟨187, "DU/1974/141"⟩, ⟨245, "DU/2013/1291"⟩, ⟨252, "DU/1998/887"⟩, ⟨252, "DU/2002/1679"⟩, ⟨291, "DU/1991/350"⟩, ⟨292, "DU/1991/425"⟩, ⟨295, "DU/1992/86"⟩, ⟨296, "DU/2002/253"⟩, ⟨297, "DU/1997/776"⟩, ⟨298, "DU/1998/887"⟩, ⟨303, "DU/2004/593"⟩, ⟨307, "DU/2004/1252"⟩, ⟨314, "DU/2006/1121"⟩, ⟨320, "DU/2007/589"⟩, ⟨323, "DU/2011/1385"⟩, ⟨361, "DU/1991/350"⟩, ⟨361, "DU/2004/593"⟩, ⟨361, "DU/2007/589"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2004/1001"⟩, ⟨321, "DU/2004/1001"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2014_598

import PlLaw.Ext

/-! DU/2011/455: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_455
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/254" => .obowiazujacy
  | "DU/1998/685" => .uchylony
  | "DU/1999/999" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2003/595" => .uchylony
  | "DU/2004/1206" => .obowiazujacy
  | "DU/2005/1365" => .uchylony
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/709" => .obowiazujacy
  | "DU/2010/615" => .uchylony
  | "DU/2010/616" => .obowiazujacy
  | "DU/2010/619" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨129, "DU/1991/350"⟩, ⟨130, "DU/1992/254"⟩, ⟨155, "DU/1999/999"⟩, ⟨156, "DU/2002/676"⟩, ⟨157, "DU/2004/1206"⟩, ⟨160, "DU/2006/708"⟩, ⟨161, "DU/2006/709"⟩, ⟨162, "DU/2006/1592"⟩, ⟨169, "DU/2010/616"⟩, ⟨172, "DU/2010/619"⟩, ⟨212, "DU/1974/141"⟩, ⟨240, "DU/1991/350"⟩, ⟨240, "DU/2006/1592"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2005/1365"⟩, ⟨8, "DU/2003/595"⟩, ⟨81, "DU/2003/595"⟩, ⟨140, "DU/1998/685"⟩, ⟨163, "DU/2010/615"⟩, ⟨166, "DU/2005/1365"⟩, ⟨172, "DU/2005/1365"⟩, ⟨240, "DU/1998/685"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_455

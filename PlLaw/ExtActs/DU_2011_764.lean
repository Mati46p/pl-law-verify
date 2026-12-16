import PlLaw.Ext

/-! DU/2011/764: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_764
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1998/930" => .obowiazujacy
  | "DU/1999/1178" => .uchylony
  | "DU/2003/1175" => .uchylony
  | "DU/2003/1176" => .obowiazujacy
  | "DU/2004/1807" => .uchylony
  | "DU/2004/1808" => .uchylony
  | "DU/2007/1280" => .obowiazujacy
  | "DU/2009/97" => .obowiazujacy
  | "DU/2011/235" => .obowiazujacy
  | "DU/2011/622" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨62, "DU/1991/350"⟩, ⟨63, "DU/1995/439"⟩, ⟨67, "DU/1995/702"⟩, ⟨68, "DU/1998/930"⟩, ⟨73, "DU/2003/1176"⟩, ⟨77, "DU/2007/1280"⟩, ⟨78, "DU/2009/97"⟩, ⟨81, "DU/2011/235"⟩, ⟨82, "DU/2011/622"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2004/1807"⟩, ⟨71, "DU/1999/1178"⟩, ⟨72, "DU/2003/1175"⟩, ⟨74, "DU/2004/1808"⟩, ⟨83, "DU/1999/1178"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_764

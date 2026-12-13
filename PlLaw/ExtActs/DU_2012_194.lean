import PlLaw.Ext

/-! DU/2012/194: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2012_194
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1994/36" => .obowiazujacy
  | "DU/1994/689" => .uchylony
  | "DU/1995/633" => .uchylony
  | "DU/1998/1117" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2000/1071" => .uchylony
  | "DU/2002/1581" => .uchylony
  | "DU/2004/618" => .uchylony
  | "DU/2007/323" => .uchylony
  | "DU/2008/381" => .uchylony
  | "DU/2009/1227" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨29, "DU/1994/36"⟩, ⟨82, "DU/1998/1118"⟩, ⟨115, "DU/1998/1117"⟩, ⟨120, "DU/1998/1118"⟩, ⟨153, "DU/1960/168"⟩, ⟨158, "DU/1998/1118"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨82, "DU/2009/1227"⟩, ⟨153, "DU/2000/1071"⟩, ⟨206, "DU/1994/689"⟩, ⟨206, "DU/1995/633"⟩, ⟨206, "DU/2002/1581"⟩, ⟨207, "DU/2004/618"⟩, ⟨207, "DU/2007/323"⟩, ⟨207, "DU/2008/381"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2012_194

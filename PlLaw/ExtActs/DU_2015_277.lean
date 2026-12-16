import PlLaw.Ext

/-! DU/2015/277: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_277
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1985/49" => .obowiazujacy
  | "DU/1991/335" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2001/25" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/811" => .obowiazujacy
  | "DU/2002/1661" => .obowiazujacy
  | "DU/2004/1807" => .uchylony
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2007/493" => .obowiazujacy
  | "DU/2007/589" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2001/811"⟩, ⟨71, "DU/1985/49"⟩, ⟨75, "DU/1991/335"⟩, ⟨76, "DU/1997/943"⟩, ⟨77, "DU/2001/25"⟩, ⟨78, "DU/2001/627"⟩, ⟨81, "DU/2001/1381"⟩, ⟨82, "DU/2002/1661"⟩, ⟨84, "DU/2006/1635"⟩, ⟨85, "DU/2007/493"⟩, ⟨86, "DU/2007/589"⟩, ⟨87, "DU/2008/1227"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨83, "DU/2004/1807"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_277

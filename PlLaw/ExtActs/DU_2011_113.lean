import PlLaw.Ext

/-! DU/2011/113: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_113
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/398" => .uchylony
  | "DU/1990/95" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/1998/602" => .uchylony
  | "DU/2000/985" => .obowiazujacy
  | "DU/2001/499" => .uchylony
  | "DU/2002/361" => .obowiazujacy
  | "DU/2002/984" => .uchylony
  | "DU/2003/507" => .obowiazujacy
  | "DU/2004/219" => .uchylony
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2010/337" => .obowiazujacy
  | "DU/2011/112" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2011/112"⟩, ⟨1, "DU/1990/95"⟩, ⟨10, "DU/1998/576"⟩, ⟨14, "DU/2011/112"⟩, ⟨17, "DU/1998/578"⟩, ⟨21, "DU/2011/112"⟩, ⟨24, "DU/2000/985"⟩, ⟨27, "DU/2002/361"⟩, ⟨28, "DU/2003/507"⟩, ⟨31, "DU/2011/112"⟩, ⟨35, "DU/2006/1592"⟩, ⟨36, "DU/2010/337"⟩, ⟨36, "DU/2011/112"⟩, ⟨73, "DU/1990/95"⟩, ⟨73, "DU/2002/361"⟩, ⟨73, "DU/2010/337"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨38, "DU/1990/398"⟩, ⟨39, "DU/1998/602"⟩, ⟨40, "DU/2001/499"⟩, ⟨41, "DU/2002/984"⟩, ⟨42, "DU/2004/219"⟩, ⟨44, "DU/1990/398"⟩, ⟨45, "DU/1998/602"⟩, ⟨46, "DU/2001/499"⟩, ⟨47, "DU/2002/984"⟩, ⟨48, "DU/2004/219"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_113

import PlLaw.Ext

/-! DU/2004/1055: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2004_1055
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1989/104" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/1998/602" => .uchylony
  | "DU/2000/985" => .obowiazujacy
  | "DU/2001/1590" => .uchylony
  | "DU/2001/1591" => .uchylony
  | "DU/2001/1592" => .uchylony
  | "DU/2001/855" => .uchylony
  | "DU/2002/1089" => .obowiazujacy
  | "DU/2002/1806" => .obowiazujacy
  | "DU/2002/984" => .uchylony
  | "DU/2003/1547" => .uchylony
  | "DU/2003/874" => .obowiazujacy
  | "DU/2004/219" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨130, "DU/2003/874"⟩, ⟨130, "DU/1989/104"⟩, ⟨131, "DU/1990/95"⟩, ⟨143, "DU/1998/578"⟩, ⟨152, "DU/1998/576"⟩, ⟨161, "DU/2000/985"⟩, ⟨166, "DU/2002/1089"⟩, ⟨166, "DU/2002/1806"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2003/1547"⟩, ⟨0, "DU/2004/219"⟩, ⟨0, "DU/1998/602"⟩, ⟨130, "DU/2001/855"⟩, ⟨131, "DU/2001/1591"⟩, ⟨143, "DU/2001/1592"⟩, ⟨152, "DU/2001/1590"⟩, ⟨166, "DU/2002/984"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_1055

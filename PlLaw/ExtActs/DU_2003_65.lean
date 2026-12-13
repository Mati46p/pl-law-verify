import PlLaw.Ext

/-! DU/2003/65: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_65
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/425" => .obowiazujacy
  | "DU/1995/1" => .uchylony
  | "DU/1996/329" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1997/153" => .uchylony
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/1126" => .obowiazujacy
  | "DU/2000/1104" => .obowiazujacy
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/239" => .obowiazujacy
  | "DU/2000/550" => .uchylony
  | "DU/2001/1080" => .uchylony
  | "DU/2001/1194" => .obowiazujacy
  | "DU/2001/1323" => .obowiazujacy
  | "DU/2001/1405" => .obowiazujacy
  | "DU/2001/1615" => .obowiazujacy
  | "DU/2001/1793" => .obowiazujacy
  | "DU/2001/475" => .uchylony
  | "DU/2001/56" => .uchylony
  | "DU/2001/973" => .uchylony
  | "DU/2002/1673" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2002/1683" => .obowiazujacy
  | "DU/2002/253" => .obowiazujacy
  | "DU/2002/362" => .obowiazujacy
  | "DU/2002/675" => .uchylony
  | "DU/2002/984" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2001/1323"⟩, ⟨0, "DU/2001/1405"⟩, ⟨0, "DU/2001/1793"⟩, ⟨0, "DU/2002/253"⟩, ⟨0, "DU/2002/1673"⟩, ⟨0, "DU/2002/1679"⟩, ⟨73, "DU/1996/496"⟩, ⟨73, "DU/1997/943"⟩, ⟨73, "DU/1998/759"⟩, ⟨73, "DU/1998/1126"⟩, ⟨73, "DU/2000/136"⟩, ⟨73, "DU/2000/239"⟩, ⟨73, "DU/2000/1104"⟩, ⟨73, "DU/2000/1268"⟩, ⟨73, "DU/2000/1320"⟩, ⟨73, "DU/2001/1194"⟩, ⟨73, "DU/2001/1615"⟩, ⟨73, "DU/2002/362"⟩, ⟨73, "DU/2002/1185"⟩, ⟨73, "DU/2002/1683"⟩, ⟨73, "DU/1991/425"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2001/56"⟩, ⟨0, "DU/2001/475"⟩, ⟨0, "DU/2001/973"⟩, ⟨0, "DU/2001/1080"⟩, ⟨0, "DU/2002/675"⟩, ⟨0, "DU/2002/984"⟩, ⟨0, "DU/1995/1"⟩, ⟨73, "DU/1996/329"⟩, ⟨73, "DU/1997/153"⟩, ⟨73, "DU/2000/550"⟩, ⟨73, "DU/2002/984"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_65

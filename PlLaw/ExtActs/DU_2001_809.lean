import PlLaw.Ext

/-! DU/2001/809: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_809
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1966/151" => .obowiazujacy
  | "DU/1981/23" => .uchylony
  | "DU/1985/276" => .uchylony
  | "DU/1989/178" => .obowiazujacy
  | "DU/1991/161" => .uchylony
  | "DU/1992/78" => .obowiazujacy
  | "DU/1993/127" => .obowiazujacy
  | "DU/1995/426" => .obowiazujacy
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/189" => .obowiazujacy
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/680" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/1126" => .obowiazujacy
  | "DU/1998/717" => .obowiazujacy
  | "DU/1999/483" => .uchylony
  | "DU/2000/1193" => .obowiazujacy
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/1315" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1989/178"⟩, ⟨0, "DU/1996/110"⟩, ⟨0, "DU/1996/496"⟩, ⟨0, "DU/1998/717"⟩, ⟨0, "DU/1998/1126"⟩, ⟨50, "DU/1992/78"⟩, ⟨50, "DU/1993/127"⟩, ⟨50, "DU/1995/426"⟩, ⟨50, "DU/1996/189"⟩, ⟨50, "DU/1996/680"⟩, ⟨50, "DU/1997/926"⟩, ⟨50, "DU/1997/943"⟩, ⟨50, "DU/1998/1126"⟩, ⟨50, "DU/2000/1193"⟩, ⟨50, "DU/2000/1268"⟩, ⟨50, "DU/2000/1315"⟩, ⟨50, "DU/1966/151"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1985/276"⟩, ⟨0, "DU/1999/483"⟩, ⟨0, "DU/1981/23"⟩, ⟨50, "DU/1991/161"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_809

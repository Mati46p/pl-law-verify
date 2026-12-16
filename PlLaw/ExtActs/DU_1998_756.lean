import PlLaw.Ext

/-! DU/1998/756: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1998_756
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/267" => .uchylony
  | "DU/1985/170" => .uchylony
  | "DU/1985/49" => .obowiazujacy
  | "DU/1990/506" => .uchylony
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/408" => .uchylony
  | "DU/1992/86" => .obowiazujacy
  | "DU/1995/163" => .uchylony
  | "DU/1995/474" => .uchylony
  | "DU/1997/153" => .uchylony
  | "DU/1997/681" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨171, "DU/1985/49"⟩, ⟨176, "DU/1991/24"⟩, ⟨183, "DU/1991/350"⟩, ⟨202, "DU/1992/86"⟩, ⟨207, "DU/1997/681"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1997/153"⟩, ⟨168, "DU/1982/267"⟩, ⟨174, "DU/1985/170"⟩, ⟨175, "DU/1990/506"⟩, ⟨199, "DU/1991/408"⟩, ⟨205, "DU/1995/163"⟩, ⟨206, "DU/1995/474"⟩, ⟨208, "DU/1997/153"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1998_756

import PlLaw.Ext

/-! DU/2014/1328: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2014_1328
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1996/32" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/930" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2012/1282" => .uchylony
  | "DU/2012/361" => .uchylony
  | "DU/2012/749" => .uchylony
  | "DU/2013/186" => .uchylony
  | "DU/2013/763" => .uchylony
  | "DU/2014/1138" => .obowiazujacy
  | "DU/2014/851" => .uchylony
  | "DU/2014/915" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2014/915"⟩, ⟨0, "DU/2014/1138"⟩, ⟨0, "DU/1992/86"⟩, ⟨84, "DU/1991/350"⟩, ⟨172, "DU/1997/926"⟩, ⟨173, "DU/1998/930"⟩, ⟨180, "DU/1999/930"⟩, ⟨183, "DU/2006/1635"⟩, ⟨201, "DU/1996/32"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2014/851"⟩, ⟨84, "DU/2012/361"⟩, ⟨172, "DU/2012/749"⟩, ⟨180, "DU/2013/186"⟩, ⟨183, "DU/2012/1282"⟩, ⟨201, "DU/2013/763"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2014_1328

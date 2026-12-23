import PlLaw.Ext

/-! DU/2000/1193: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_1193
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1966/151" => .obowiazujacy
  | "DU/1991/161" => .uchylony
  | "DU/1991/512" => .uchylony
  | "DU/1992/78" => .obowiazujacy
  | "DU/1993/127" => .obowiazujacy
  | "DU/1994/1" => .uchylony
  | "DU/1995/426" => .obowiazujacy
  | "DU/1996/189" => .obowiazujacy
  | "DU/1996/42" => .obowiazujacy
  | "DU/1996/43" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/680" => .obowiazujacy
  | "DU/1996/703" => .obowiazujacy
  | "DU/1997/153" => .uchylony
  | "DU/1997/349" => .obowiazujacy
  | "DU/1997/751" => .uchylony
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/940" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/1015" => .uchylony
  | "DU/1998/1126" => .obowiazujacy
  | "DU/1998/756" => .obowiazujacy
  | "DU/1999/1178" => .uchylony
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/306" => .obowiazujacy
  | "DU/2000/702" => .obowiazujacy
  | "DU/2000/948" => .obowiazujacy
  | "DU/2000/958" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/769"⟩, ⟨0, "DU/2000/702"⟩, ⟨0, "DU/2000/948"⟩, ⟨64, "DU/1995/426"⟩, ⟨64, "DU/1996/189"⟩, ⟨64, "DU/1996/496"⟩, ⟨64, "DU/1996/703"⟩, ⟨64, "DU/1997/349"⟩, ⟨64, "DU/1997/770"⟩, ⟨64, "DU/1997/940"⟩, ⟨64, "DU/1998/756"⟩, ⟨64, "DU/2000/306"⟩, ⟨64, "DU/2000/948"⟩, ⟨64, "DU/2000/1037"⟩, ⟨67, "DU/1992/78"⟩, ⟨67, "DU/1993/127"⟩, ⟨67, "DU/1995/426"⟩, ⟨67, "DU/1996/189"⟩, ⟨67, "DU/1996/680"⟩, ⟨67, "DU/1997/926"⟩, ⟨67, "DU/1997/943"⟩, ⟨67, "DU/1998/1126"⟩, ⟨67, "DU/1966/151"⟩, ⟨68, "DU/1996/42"⟩, ⟨68, "DU/1997/770"⟩, ⟨71, "DU/2000/958"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1998/1015"⟩, ⟨0, "DU/1999/1178"⟩, ⟨64, "DU/1991/512"⟩, ⟨64, "DU/1994/1"⟩, ⟨64, "DU/1996/43"⟩, ⟨64, "DU/1997/153"⟩, ⟨64, "DU/1997/751"⟩, ⟨67, "DU/1991/161"⟩, ⟨71, "DU/1999/1178"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_1193

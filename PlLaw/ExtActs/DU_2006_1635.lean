import PlLaw.Ext

/-! DU/2006/1635: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_1635
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/31" => .obowiazujacy
  | "DU/1991/91" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2000/960" => .uchylony
  | "DU/2002/369" => .uchylony
  | "DU/2003/1966" => .uchylony
  | "DU/2003/717" => .obowiazujacy
  | "DU/2004/2532" => .uchylony
  | "DU/2004/2603" => .uchylony
  | "DU/2005/115" => .obowiazujacy
  | "DU/2005/1199" => .obowiazujacy
  | "DU/2005/1272" => .uchylony
  | "DU/2005/1418" => .obowiazujacy
  | "DU/2005/1458" => .obowiazujacy
  | "DU/2005/1485" => .obowiazujacy
  | "DU/2005/2104" => .uchylony
  | "DU/2005/447" => .obowiazujacy
  | "DU/2005/550" => .obowiazujacy
  | "DU/2005/60" => .uchylony
  | "DU/2005/757" => .obowiazujacy
  | "DU/2005/788" => .obowiazujacy
  | "DU/2005/954" => .obowiazujacy
  | "DU/2006/1011" => .obowiazujacy
  | "DU/2006/1043" => .obowiazujacy
  | "DU/2006/1437" => .obowiazujacy
  | "DU/2006/1601" => .obowiazujacy
  | "DU/2006/360" => .obowiazujacy
  | "DU/2006/844" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨19, "DU/1997/741"⟩, ⟨23, "DU/2005/1418"⟩, ⟨23, "DU/2006/1437"⟩, ⟨81, "DU/2006/1601"⟩, ⟨81, "DU/1991/31"⟩, ⟨85, "DU/1991/91"⟩, ⟨86, "DU/1997/926"⟩, ⟨91, "DU/1999/930"⟩, ⟨92, "DU/2003/717"⟩, ⟨93, "DU/2006/1011"⟩, ⟨100, "DU/2005/115"⟩, ⟨100, "DU/2005/447"⟩, ⟨100, "DU/2005/550"⟩, ⟨100, "DU/2005/757"⟩, ⟨100, "DU/2005/788"⟩, ⟨100, "DU/2005/954"⟩, ⟨100, "DU/2005/1199"⟩, ⟨100, "DU/2005/1418"⟩, ⟨100, "DU/2005/1458"⟩, ⟨100, "DU/2005/1485"⟩, ⟨100, "DU/2006/360"⟩, ⟨100, "DU/2006/1043"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨19, "DU/2004/2603"⟩, ⟨81, "DU/2006/844"⟩, ⟨85, "DU/2002/369"⟩, ⟨86, "DU/2005/60"⟩, ⟨93, "DU/2003/1966"⟩, ⟨93, "DU/2005/2104"⟩, ⟨100, "DU/2004/2532"⟩, ⟨100, "DU/2005/1272"⟩, ⟨100, "DU/2000/960"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_1635

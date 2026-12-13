import PlLaw.Ext

/-! DU/2008/1237: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2008_1237
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1989/163" => .obowiazujacy
  | "DU/1991/492" => .uchylony
  | "DU/1995/713" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/2001/1079" => .uchylony
  | "DU/2001/1085" => .obowiazujacy
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2001/1623" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/1966" => .uchylony
  | "DU/2003/717" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2005/1066" => .uchylony
  | "DU/2005/1419" => .uchylony
  | "DU/2005/1462" => .obowiazujacy
  | "DU/2005/2027" => .uchylony
  | "DU/2006/1217" => .uchylony
  | "DU/2006/1600" => .obowiazujacy
  | "DU/2007/1238" => .obowiazujacy
  | "DU/2007/125" => .obowiazujacy
  | "DU/2007/437" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2004/880"⟩, ⟨124, "DU/2007/125"⟩, ⟨124, "DU/1989/163"⟩, ⟨129, "DU/2005/1462"⟩, ⟨129, "DU/2006/1600"⟩, ⟨129, "DU/2007/1238"⟩, ⟨129, "DU/1995/713"⟩, ⟨137, "DU/1997/943"⟩, ⟨140, "DU/2003/717"⟩, ⟨145, "DU/2006/1600"⟩, ⟨146, "DU/2001/1085"⟩, ⟨146, "DU/2001/1189"⟩, ⟨146, "DU/2001/1623"⟩, ⟨146, "DU/2002/1112"⟩, ⟨146, "DU/2003/717"⟩, ⟨146, "DU/2003/1568"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨124, "DU/2005/2027"⟩, ⟨124, "DU/2006/1217"⟩, ⟨129, "DU/2005/1066"⟩, ⟨137, "DU/2007/437"⟩, ⟨145, "DU/2005/1419"⟩, ⟨146, "DU/2001/1079"⟩, ⟨146, "DU/2003/1966"⟩, ⟨146, "DU/1991/492"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2008_1237

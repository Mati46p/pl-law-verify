import PlLaw.Ext

/-! DU/2007/1170: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_1170
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/179" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/883" => .uchylony
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2002/926" => .uchylony
  | "DU/2003/1175" => .uchylony
  | "DU/2004/864" => .obowiazujacy
  | "DU/2005/1417" => .uchylony
  | "DU/2005/908" => .uchylony
  | "DU/2006/1043" => .obowiazujacy
  | "DU/2006/1122" => .obowiazujacy
  | "DU/2006/1585" => .uchylony
  | "DU/2006/1600" => .obowiazujacy
  | "DU/2006/1694" => .uchylony
  | "DU/2007/1170" => .obowiazujacy
  | "DU/2007/277" => .uchylony
  | "DU/2007/390" => .obowiazujacy
  | "DU/2007/818" => .obowiazujacy
  | "DU/2007/981" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨27, "DU/2007/818"⟩, ⟨27, "DU/2007/1170"⟩, ⟨50, "DU/1997/602"⟩, ⟨71, "DU/1997/555"⟩, ⟨200, "DU/2006/1043"⟩, ⟨200, "DU/2007/818"⟩, ⟨202, "DU/2007/390"⟩, ⟨202, "DU/2007/818"⟩, ⟨202, "DU/2007/981"⟩, ⟨202, "DU/1990/179"⟩, ⟨204, "DU/2006/1600"⟩, ⟨204, "DU/2007/818"⟩, ⟨204, "DU/2001/1189"⟩, ⟨209, "DU/2007/818"⟩, ⟨251, "DU/2006/1122"⟩, ⟨259, "DU/2004/864"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨20, "DU/2002/926"⟩, ⟨20, "DU/1997/883"⟩, ⟨27, "DU/2006/1694"⟩, ⟨27, "DU/2003/1175"⟩, ⟨42, "DU/2003/1175"⟩, ⟨50, "DU/2005/908"⟩, ⟨90, "DU/1997/883"⟩, ⟨92, "DU/1997/883"⟩, ⟨95, "DU/2005/1417"⟩, ⟨174, "DU/1997/883"⟩, ⟨175, "DU/1997/883"⟩, ⟨183, "DU/1997/883"⟩, ⟨202, "DU/2007/277"⟩, ⟨203, "DU/2002/926"⟩, ⟨203, "DU/1997/883"⟩, ⟨204, "DU/2006/1585"⟩, ⟨209, "DU/2006/1694"⟩, ⟨209, "DU/2003/1175"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_1170

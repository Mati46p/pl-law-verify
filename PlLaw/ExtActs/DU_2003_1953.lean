import PlLaw.Ext

/-! DU/2003/1953: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_1953
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1985/60" => .obowiazujacy
  | "DU/1991/31" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/780" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/983" => .uchylony
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/838" => .uchylony
  | "DU/2000/958" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2002/1671" => .uchylony
  | "DU/2002/1683" => .obowiazujacy
  | "DU/2002/1826" => .uchylony
  | "DU/2002/2057" => .uchylony
  | "DU/2002/253" => .obowiazujacy
  | "DU/2002/365" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2002/804" => .obowiazujacy
  | "DU/2002/84" => .uchylony
  | "DU/2002/984" => .uchylony
  | "DU/2003/1039" => .obowiazujacy
  | "DU/2003/1152" => .obowiazujacy
  | "DU/2003/1190" => .obowiazujacy
  | "DU/2003/1302" => .uchylony
  | "DU/2003/1452" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/1840" => .obowiazujacy
  | "DU/2003/515" => .uchylony
  | "DU/2003/717" => .obowiazujacy
  | "DU/2003/874" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2000/958"⟩, ⟨0, "DU/2001/1371"⟩, ⟨0, "DU/2002/253"⟩, ⟨0, "DU/2002/365"⟩, ⟨0, "DU/2002/554"⟩, ⟨0, "DU/2002/676"⟩, ⟨0, "DU/2002/804"⟩, ⟨0, "DU/2003/717"⟩, ⟨0, "DU/1985/60"⟩, ⟨73, "DU/2002/1683"⟩, ⟨73, "DU/2003/874"⟩, ⟨73, "DU/2003/1039"⟩, ⟨73, "DU/2003/1840"⟩, ⟨73, "DU/1991/31"⟩, ⟨74, "DU/2003/1152"⟩, ⟨74, "DU/2003/1190"⟩, ⟨74, "DU/2003/1451"⟩, ⟨74, "DU/2003/1568"⟩, ⟨74, "DU/1997/602"⟩, ⟨78, "DU/1998/668"⟩, ⟨78, "DU/2000/136"⟩, ⟨79, "DU/2001/1371"⟩, ⟨79, "DU/2002/253"⟩, ⟨79, "DU/2002/804"⟩, ⟨79, "DU/2003/1452"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2000/838"⟩, ⟨0, "DU/2002/984"⟩, ⟨0, "DU/2002/1826"⟩, ⟨73, "DU/2002/84"⟩, ⟨74, "DU/2003/515"⟩, ⟨74, "DU/2003/1302"⟩, ⟨78, "DU/1997/780"⟩, ⟨78, "DU/1998/983"⟩, ⟨78, "DU/2002/1826"⟩, ⟨78, "DU/2002/2057"⟩, ⟨79, "DU/2002/1671"⟩, ⟨79, "DU/2003/1302"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_1953

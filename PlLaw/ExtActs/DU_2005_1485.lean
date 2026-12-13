import PlLaw.Ext

/-! DU/2005/1485: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_1485
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/1985/49" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1997/468" => .uchylony
  | "DU/1998/575" => .uchylony
  | "DU/2000/960" => .uchylony
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2001/84" => .uchylony
  | "DU/2002/1231" => .uchylony
  | "DU/2003/1143" => .obowiazujacy
  | "DU/2003/198" => .uchylony
  | "DU/2004/1807" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/2390" => .uchylony
  | "DU/2004/2532" => .uchylony
  | "DU/2004/2572" => .uchylony
  | "DU/2004/2703" => .obowiazujacy
  | "DU/2004/533" => .uchylony
  | "DU/2005/1462" => .obowiazujacy
  | "DU/2005/1484" => .uchylony
  | "DU/2005/727" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨19, "DU/2001/1381"⟩, ⟨24, "DU/2004/2703"⟩, ⟨24, "DU/2005/727"⟩, ⟨44, "DU/2003/1143"⟩, ⟨64, "DU/1991/425"⟩, ⟨186, "DU/1974/141"⟩, ⟨207, "DU/2001/1381"⟩, ⟨321, "DU/2001/1381"⟩, ⟨333, "DU/2001/1381"⟩, ⟨376, "DU/2001/1381"⟩, ⟨537, "DU/1982/230"⟩, ⟨540, "DU/1985/49"⟩, ⟨543, "DU/2001/1381"⟩, ⟨545, "DU/2004/2135"⟩, ⟨560, "DU/2003/1143"⟩, ⟨560, "DU/2005/1462"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨19, "DU/2004/533"⟩, ⟨20, "DU/2001/84"⟩, ⟨24, "DU/2004/2390"⟩, ⟨24, "DU/2005/1484"⟩, ⟨64, "DU/2004/2572"⟩, ⟨537, "DU/2002/1231"⟩, ⟨540, "DU/1998/575"⟩, ⟨541, "DU/2004/2532"⟩, ⟨541, "DU/2000/960"⟩, ⟨542, "DU/2001/84"⟩, ⟨543, "DU/2004/533"⟩, ⟨544, "DU/2004/1807"⟩, ⟨560, "DU/2003/198"⟩, ⟨560, "DU/2004/2390"⟩, ⟨560, "DU/1997/468"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_1485

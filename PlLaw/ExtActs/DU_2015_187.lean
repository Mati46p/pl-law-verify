import PlLaw.Ext

/-! DU/2015/187: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_187
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1985/91" => .obowiazujacy
  | "DU/1996/82" => .uchylony
  | "DU/1997/774" => .uchylony
  | "DU/2002/1762" => .uchylony
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2004/625" => .obowiazujacy
  | "DU/2004/866" => .uchylony
  | "DU/2007/404" => .uchylony
  | "DU/2007/514" => .uchylony
  | "DU/2009/121" => .uchylony
  | "DU/2009/1471" => .uchylony
  | "DU/2014/1539" => .uchylony
  | "DU/2014/420" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/1985/91"⟩, ⟨204, "DU/1964/296"⟩, ⟨242, "DU/2004/625"⟩, ⟨267, "DU/2004/1291"⟩, ⟨271, "DU/2004/1291"⟩, ⟨280, "DU/2004/1291"⟩, ⟨292, "DU/2004/1291"⟩, ⟨295, "DU/2004/1291"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨3, "DU/2009/1471"⟩, ⟨117, "DU/2002/1762"⟩, ⟨117, "DU/2004/866"⟩, ⟨117, "DU/1997/774"⟩, ⟨122, "DU/1997/774"⟩, ⟨242, "DU/2014/1539"⟩, ⟨267, "DU/2007/404"⟩, ⟨306, "DU/2014/420"⟩, ⟨311, "DU/1996/82"⟩, ⟨315, "DU/2007/514"⟩, ⟨316, "DU/2009/121"⟩, ⟨324, "DU/2009/121"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_187

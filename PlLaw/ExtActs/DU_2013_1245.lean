import PlLaw.Ext

/-! DU/2013/1245: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2013_1245
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1950/336" => .obowiazujacy
  | "DU/1991/179" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/2001/1083" => .uchylony
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2002/1661" => .obowiazujacy
  | "DU/2004/1529" => .uchylony
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2008/271" => .uchylony
  | "DU/2008/856" => .uchylony
  | "DU/2009/417" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2011/1634" => .uchylony
  | "DU/2011/451" => .obowiazujacy
  | "DU/2012/1133" => .uchylony
  | "DU/2012/1193" => .obowiazujacy
  | "DU/2012/159" => .uchylony
  | "DU/2012/742" => .obowiazujacy
  | "DU/2012/768" => .uchylony
  | "DU/2012/769" => .obowiazujacy
  | "DU/2012/95" => .obowiazujacy
  | "DU/2013/757" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2001/1381"⟩, ⟨75, "DU/1950/336"⟩, ⟨76, "DU/1991/179"⟩, ⟨79, "DU/1997/152"⟩, ⟨81, "DU/2012/769"⟩, ⟨81, "DU/2012/1193"⟩, ⟨81, "DU/2002/1661"⟩, ⟨82, "DU/2006/1410"⟩, ⟨83, "DU/2012/742"⟩, ⟨83, "DU/2009/417"⟩, ⟨86, "DU/2011/451"⟩, ⟨86, "DU/2012/95"⟩, ⟨93, "DU/2011/1039"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2008/271"⟩, ⟨75, "DU/2012/1133"⟩, ⟨76, "DU/2008/856"⟩, ⟨79, "DU/2011/1634"⟩, ⟨80, "DU/2004/1529"⟩, ⟨80, "DU/2001/1083"⟩, ⟨81, "DU/2012/768"⟩, ⟨82, "DU/2013/757"⟩, ⟨83, "DU/2012/159"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2013_1245

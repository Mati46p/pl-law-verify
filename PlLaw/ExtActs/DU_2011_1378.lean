import PlLaw.Ext

/-! DU/2011/1378: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_1378
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/31" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1996/42" => .obowiazujacy
  | "DU/1996/492" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1998/94" => .uchylony
  | "DU/2000/718" => .obowiazujacy
  | "DU/2002/1287" => .obowiazujacy
  | "DU/2002/665" => .uchylony
  | "DU/2003/1151" => .uchylony
  | "DU/2003/199" => .uchylony
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/1807" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2005/60" => .uchylony
  | "DU/2005/684" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2007/1186" => .uchylony
  | "DU/2008/1027" => .uchylony
  | "DU/2008/1390" => .obowiazujacy
  | "DU/2008/291" => .uchylony
  | "DU/2009/100" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2009/1223" => .uchylony
  | "DU/2009/1585" => .uchylony
  | "DU/2010/1447" => .uchylony
  | "DU/2010/1536" => .uchylony
  | "DU/2010/189" => .uchylony
  | "DU/2010/613" => .uchylony
  | "DU/2010/66" => .obowiazujacy
  | "DU/2010/675" => .obowiazujacy
  | "DU/2011/1016" => .obowiazujacy
  | "DU/2011/1172" => .uchylony
  | "DU/2011/1208" => .obowiazujacy
  | "DU/2011/626" => .uchylony
  | "DU/2011/690" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1974/141"⟩, ⟨4, "DU/1991/24"⟩, ⟨7, "DU/1991/31"⟩, ⟨10, "DU/1994/591"⟩, ⟨27, "DU/1996/42"⟩, ⟨32, "DU/1996/492"⟩, ⟨33, "DU/1997/769"⟩, ⟨36, "DU/1997/934"⟩, ⟨37, "DU/1997/926"⟩, ⟨38, "DU/1997/939"⟩, ⟨39, "DU/1998/887"⟩, ⟨48, "DU/2000/718"⟩, ⟨66, "DU/2002/1287"⟩, ⟨67, "DU/2003/873"⟩, ⟨68, "DU/2010/66"⟩, ⟨82, "DU/2004/2135"⟩, ⟨83, "DU/2005/684"⟩, ⟨84, "DU/2006/1635"⟩, ⟨85, "DU/2008/1390"⟩, ⟨86, "DU/2011/1016"⟩, ⟨86, "DU/2011/1208"⟩, ⟨86, "DU/2009/11"⟩, ⟨114, "DU/2009/100"⟩, ⟨114, "DU/2010/675"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1998/94"⟩, ⟨4, "DU/2008/291"⟩, ⟨7, "DU/2010/613"⟩, ⟨10, "DU/2009/1223"⟩, ⟨32, "DU/2003/199"⟩, ⟨33, "DU/2007/1186"⟩, ⟨36, "DU/2010/189"⟩, ⟨37, "DU/2005/60"⟩, ⟨38, "DU/2002/665"⟩, ⟨39, "DU/2009/1585"⟩, ⟨48, "DU/2011/1172"⟩, ⟨67, "DU/2010/1536"⟩, ⟨68, "DU/2003/1151"⟩, ⟨69, "DU/2010/1447"⟩, ⟨69, "DU/2004/1807"⟩, ⟨82, "DU/2008/1027"⟩, ⟨86, "DU/2011/626"⟩, ⟨86, "DU/2011/690"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_1378

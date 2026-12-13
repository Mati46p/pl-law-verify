import PlLaw.Ext

/-! DU/2012/1064: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2012_1064
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1989/92" => .obowiazujacy
  | "DU/1991/234" => .obowiazujacy
  | "DU/1991/235" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1998/94" => .uchylony
  | "DU/2000/1158" => .obowiazujacy
  | "DU/2001/1080" => .uchylony
  | "DU/2001/854" => .uchylony
  | "DU/2002/979" => .uchylony
  | "DU/2004/1001" => .uchylony
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2005/141" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2007/404" => .uchylony
  | "DU/2008/1517" => .uchylony
  | "DU/2008/415" => .uchylony
  | "DU/2008/710" => .uchylony
  | "DU/2009/1241" => .obowiazujacy
  | "DU/2009/712" => .uchylony
  | "DU/2010/465" => .uchylony
  | "DU/2010/615" => .uchylony
  | "DU/2011/1092" => .obowiazujacy
  | "DU/2011/1384" => .uchylony
  | "DU/2011/1644" => .obowiazujacy
  | "DU/2011/455" => .obowiazujacy
  | "DU/2011/721" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨6, "DU/2004/1291"⟩, ⟨7, "DU/1997/776"⟩, ⟨15, "DU/2005/141"⟩, ⟨20, "DU/2009/1241"⟩, ⟨20, "DU/2011/1644"⟩, ⟨20, "DU/2006/1658"⟩, ⟨113, "DU/1991/235"⟩, ⟨113, "DU/1989/92"⟩, ⟨113, "DU/1991/234"⟩, ⟨114, "DU/2006/1658"⟩, ⟨115, "DU/2000/1158"⟩, ⟨131, "DU/2006/1658"⟩, ⟨144, "DU/1974/141"⟩, ⟨148, "DU/2006/1658"⟩, ⟨188, "DU/2006/1658"⟩, ⟨218, "DU/2006/1658"⟩, ⟨265, "DU/2006/1658"⟩, ⟨266, "DU/2000/1158"⟩, ⟨279, "DU/2000/1158"⟩, ⟨286, "DU/2000/1158"⟩, ⟨315, "DU/2000/1158"⟩, ⟨326, "DU/2011/455"⟩, ⟨326, "DU/2011/1092"⟩, ⟨329, "DU/2000/1158"⟩, ⟨330, "DU/2000/1158"⟩, ⟨392, "DU/2000/1158"⟩, ⟨403, "DU/2000/1158"⟩, ⟨420, "DU/2006/1658"⟩, ⟨441, "DU/2006/1658"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨6, "DU/2007/404"⟩, ⟨7, "DU/2011/721"⟩, ⟨13, "DU/2008/415"⟩, ⟨13, "DU/2004/1001"⟩, ⟨20, "DU/2009/712"⟩, ⟨113, "DU/2002/979"⟩, ⟨113, "DU/2001/854"⟩, ⟨113, "DU/2004/1001"⟩, ⟨144, "DU/1998/94"⟩, ⟨169, "DU/2004/1001"⟩, ⟨326, "DU/2001/1080"⟩, ⟨326, "DU/2010/615"⟩, ⟨410, "DU/2004/1001"⟩, ⟨447, "DU/2008/710"⟩, ⟨447, "DU/2008/1517"⟩, ⟨447, "DU/2010/465"⟩, ⟨447, "DU/2011/1384"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2012_1064

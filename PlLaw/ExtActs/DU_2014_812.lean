import PlLaw.Ext

/-! DU/2014/812: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2014_812
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/351" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1995/243" => .obowiazujacy
  | "DU/1998/94" => .uchylony
  | "DU/2000/1321" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/1360" => .obowiazujacy
  | "DU/2002/961" => .uchylony
  | "DU/2003/1936" => .obowiazujacy
  | "DU/2004/213" => .uchylony
  | "DU/2005/2203" => .uchylony
  | "DU/2006/1225" => .obowiazujacy
  | "DU/2007/493" => .obowiazujacy
  | "DU/2007/726" => .uchylony
  | "DU/2009/1380" => .uchylony
  | "DU/2010/914" => .uchylony
  | "DU/2010/935" => .uchylony
  | "DU/2011/1368" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2012/1244" => .uchylony
  | "DU/2013/1232" => .uchylony
  | "DU/2013/1409" => .uchylony
  | "DU/2013/1611" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2013/963" => .uchylony
  | "DU/2013/984" => .obowiazujacy
  | "DU/2014/210" => .uchylony
  | "DU/2014/40" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨14, "DU/1974/141"⟩, ⟨43, "DU/2011/981"⟩, ⟨82, "DU/1991/351"⟩, ⟨98, "DU/2013/984"⟩, ⟨98, "DU/2013/1611"⟩, ⟨98, "DU/2000/1321"⟩, ⟨623, "DU/1991/351"⟩, ⟨628, "DU/1991/351"⟩, ⟨692, "DU/2007/493"⟩, ⟨715, "DU/2013/21"⟩, ⟨730, "DU/2001/627"⟩, ⟨955, "DU/2014/40"⟩, ⟨955, "DU/1994/414"⟩, ⟨1093, "DU/2002/1360"⟩, ⟨1093, "DU/2000/1321"⟩, ⟨1207, "DU/2013/21"⟩, ⟨1255, "DU/2001/627"⟩, ⟨1321, "DU/1994/414"⟩, ⟨1418, "DU/2011/1368"⟩, ⟨1485, "DU/2006/1225"⟩, ⟨1545, "DU/2003/1936"⟩, ⟨1731, "DU/1995/243"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨14, "DU/1998/94"⟩, ⟨82, "DU/2009/1380"⟩, ⟨98, "DU/2013/963"⟩, ⟨585, "DU/2005/2203"⟩, ⟨692, "DU/2014/210"⟩, ⟨730, "DU/2013/1232"⟩, ⟨955, "DU/2013/1409"⟩, ⟨1093, "DU/2010/935"⟩, ⟨1485, "DU/2010/914"⟩, ⟨1731, "DU/2012/1244"⟩, ⟨1735, "DU/2002/961"⟩, ⟨1735, "DU/2004/213"⟩, ⟨1735, "DU/2007/726"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2014_812

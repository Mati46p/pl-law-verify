import PlLaw.Ext

/-! DU/2015/1217: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1217
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2001/298" => .uchylony
  | "DU/2002/676" => .obowiazujacy
  | "DU/2003/1750" => .uchylony
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/710" => .obowiazujacy
  | "DU/2007/1378" => .obowiazujacy
  | "DU/2009/1323" => .uchylony
  | "DU/2010/154" => .uchylony
  | "DU/2010/523" => .obowiazujacy
  | "DU/2011/235" => .obowiazujacy
  | "DU/2012/361" => .uchylony
  | "DU/2013/1340" => .uchylony
  | "DU/2013/1457" => .uchylony
  | "DU/2014/1106" => .uchylony
  | "DU/2014/1402" => .uchylony
  | "DU/2014/1411" => .uchylony
  | "DU/2014/1414" => .uchylony
  | "DU/2014/1415" => .uchylony
  | "DU/2014/159" => .uchylony
  | "DU/2014/170" => .uchylony
  | "DU/2014/1822" => .obowiazujacy
  | "DU/2015/1045" => .obowiazujacy
  | "DU/2015/1066" => .obowiazujacy
  | "DU/2015/114" => .uchylony
  | "DU/2015/149" => .uchylony
  | "DU/2015/355" => .uchylony
  | "DU/2015/357" => .obowiazujacy
  | "DU/2015/693" => .obowiazujacy
  | "DU/2015/704" => .uchylony
  | "DU/2015/859" => .uchylony
  | "DU/2015/990" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2015/693"⟩, ⟨0, "DU/2015/995"⟩, ⟨0, "DU/2003/2255"⟩, ⟨21, "DU/1990/179"⟩, ⟨22, "DU/1990/462"⟩, ⟨23, "DU/2015/1066"⟩, ⟨23, "DU/1991/24"⟩, ⟨35, "DU/1991/350"⟩, ⟨40, "DU/1991/400"⟩, ⟨41, "DU/2015/1066"⟩, ⟨41, "DU/1999/636"⟩, ⟨45, "DU/2002/676"⟩, ⟨46, "DU/2014/1822"⟩, ⟨46, "DU/2015/1066"⟩, ⟨47, "DU/2015/357"⟩, ⟨47, "DU/2015/1066"⟩, ⟨48, "DU/2014/1822"⟩, ⟨48, "DU/2015/1066"⟩, ⟨48, "DU/2006/710"⟩, ⟨49, "DU/2014/1822"⟩, ⟨49, "DU/2015/1066"⟩, ⟨49, "DU/2006/708"⟩, ⟨50, "DU/2007/1378"⟩, ⟨57, "DU/2015/1045"⟩, ⟨58, "DU/2010/523"⟩, ⟨59, "DU/2015/1045"⟩, ⟨59, "DU/2011/235"⟩, ⟨95, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2015/114"⟩, ⟨21, "DU/2015/355"⟩, ⟨22, "DU/2014/1402"⟩, ⟨23, "DU/2015/704"⟩, ⟨35, "DU/2012/361"⟩, ⟨40, "DU/2013/1340"⟩, ⟨41, "DU/2014/159"⟩, ⟨44, "DU/2014/170"⟩, ⟨44, "DU/2001/298"⟩, ⟨45, "DU/2010/154"⟩, ⟨46, "DU/2014/1414"⟩, ⟨46, "DU/2003/1750"⟩, ⟨47, "DU/2015/149"⟩, ⟨47, "DU/2004/1001"⟩, ⟨48, "DU/2014/1106"⟩, ⟨49, "DU/2014/1411"⟩, ⟨50, "DU/2015/859"⟩, ⟨57, "DU/2015/990"⟩, ⟨57, "DU/2009/1323"⟩, ⟨58, "DU/2014/1415"⟩, ⟨59, "DU/2013/1457"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1217

import PlLaw.Ext

/-! DU/2012/1342: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2012_1342
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1966/151" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2006/1121" => .obowiazujacy
  | "DU/2008/1027" => .uchylony
  | "DU/2008/1459" => .obowiazujacy
  | "DU/2008/150" => .uchylony
  | "DU/2008/271" => .uchylony
  | "DU/2008/291" => .uchylony
  | "DU/2009/100" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2009/1223" => .uchylony
  | "DU/2009/1585" => .uchylony
  | "DU/2010/675" => .obowiazujacy
  | "DU/2011/1054" => .uchylony
  | "DU/2011/1378" => .obowiazujacy
  | "DU/2011/397" => .uchylony
  | "DU/2011/626" => .uchylony
  | "DU/2012/1015" => .uchylony
  | "DU/2012/1101" => .obowiazujacy
  | "DU/2012/1166" => .obowiazujacy
  | "DU/2012/361" => .uchylony
  | "DU/2012/749" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2012/1166"⟩, ⟨0, "DU/1966/151"⟩, ⟨1, "DU/1991/24"⟩, ⟨2, "DU/1991/350"⟩, ⟨14, "DU/1992/86"⟩, ⟨26, "DU/1994/591"⟩, ⟨27, "DU/2012/1101"⟩, ⟨27, "DU/1997/926"⟩, ⟨34, "DU/1998/887"⟩, ⟨35, "DU/2000/1037"⟩, ⟨38, "DU/2001/627"⟩, ⟨47, "DU/2001/1381"⟩, ⟨50, "DU/2004/535"⟩, ⟨84, "DU/2004/2135"⟩, ⟨85, "DU/2006/1121"⟩, ⟨86, "DU/2008/1459"⟩, ⟨87, "DU/2009/11"⟩, ⟨106, "DU/2009/100"⟩, ⟨106, "DU/2010/675"⟩, ⟨106, "DU/2011/1378"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2012/1015"⟩, ⟨1, "DU/2008/291"⟩, ⟨2, "DU/2012/361"⟩, ⟨14, "DU/2011/397"⟩, ⟨26, "DU/2009/1223"⟩, ⟨27, "DU/2012/749"⟩, ⟨34, "DU/2009/1585"⟩, ⟨38, "DU/2008/150"⟩, ⟨47, "DU/2008/271"⟩, ⟨50, "DU/2011/1054"⟩, ⟨84, "DU/2008/1027"⟩, ⟨87, "DU/2011/626"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2012_1342

import PlLaw.Ext

/-! DU/2009/157: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_157
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1985/138" => .uchylony
  | "DU/1997/753" => .obowiazujacy
  | "DU/1997/883" => .uchylony
  | "DU/1998/1125" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1082" => .uchylony
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2001/953" => .uchylony
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2002/926" => .uchylony
  | "DU/2003/1750" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/2407" => .obowiazujacy
  | "DU/2005/1314" => .obowiazujacy
  | "DU/2005/1410" => .uchylony
  | "DU/2005/2204" => .uchylony
  | "DU/2007/1676" => .uchylony
  | "DU/2007/433" => .obowiazujacy
  | "DU/2008/1027" => .uchylony
  | "DU/2008/1288" => .uchylony
  | "DU/2008/1308" => .obowiazujacy
  | "DU/2008/1651" => .obowiazujacy
  | "DU/2008/39" => .uchylony
  | "DU/2008/892" => .uchylony
  | "DU/2009/156" => .obowiazujacy
  | "DU/2009/4" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨82, "DU/2001/1070"⟩, ⟨82, "DU/2009/4"⟩, ⟨82, "DU/2009/156"⟩, ⟨93, "DU/2001/1070"⟩, ⟨94, "DU/1998/1125"⟩, ⟨114, "DU/2001/1198"⟩, ⟨184, "DU/2002/1679"⟩, ⟨184, "DU/2004/2407"⟩, ⟨184, "DU/2005/1314"⟩, ⟨214, "DU/2001/1070"⟩, ⟨377, "DU/2002/1679"⟩, ⟨382, "DU/1998/1125"⟩, ⟨393, "DU/2009/4"⟩, ⟨393, "DU/2009/156"⟩, ⟨415, "DU/2008/1651"⟩, ⟨415, "DU/1997/753"⟩, ⟨431, "DU/1998/1125"⟩, ⟨432, "DU/2001/1070"⟩, ⟨466, "DU/2008/1308"⟩, ⟨478, "DU/2004/2135"⟩, ⟨483, "DU/2007/690"⟩, ⟨486, "DU/2001/1070"⟩, ⟨487, "DU/2001/1070"⟩, ⟨488, "DU/2001/1070"⟩, ⟨491, "DU/2001/1070"⟩, ⟨498, "DU/2001/1070"⟩, ⟨499, "DU/2001/1070"⟩, ⟨505, "DU/1997/753"⟩, ⟨506, "DU/1997/753"⟩, ⟨507, "DU/1997/753"⟩, ⟨510, "DU/1997/753"⟩, ⟨531, "DU/1998/1125"⟩, ⟨548, "DU/2007/433"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨82, "DU/2008/39"⟩, ⟨82, "DU/1985/138"⟩, ⟨382, "DU/2001/953"⟩, ⟨391, "DU/2002/926"⟩, ⟨391, "DU/1997/883"⟩, ⟨393, "DU/2008/39"⟩, ⟨393, "DU/1985/138"⟩, ⟨415, "DU/2007/1676"⟩, ⟨460, "DU/2001/1082"⟩, ⟨466, "DU/2008/892"⟩, ⟨466, "DU/2008/1288"⟩, ⟨466, "DU/2003/1750"⟩, ⟨478, "DU/2008/1027"⟩, ⟨548, "DU/2005/1410"⟩, ⟨548, "DU/2005/2204"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_157

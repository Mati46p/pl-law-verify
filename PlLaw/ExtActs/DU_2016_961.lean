import PlLaw.Ext

/-! DU/2016/961: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_961
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2015/1265" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨8, "DU/1991/131"⟩, ⟨9, "DU/2003/717"⟩, ⟨9, "DU/1994/414"⟩, ⟨9, "DU/2008/1227"⟩, ⟨11, "DU/2015/478"⟩, ⟨17, "DU/1997/348"⟩, ⟨18, "DU/1997/348"⟩, ⟨18, "DU/2003/717"⟩, ⟨18, "DU/2015/1265"⟩, ⟨19, "DU/2015/478"⟩, ⟨20, "DU/1997/348"⟩, ⟨31, "DU/2015/1265"⟩, ⟨32, "DU/2003/717"⟩, ⟨33, "DU/2003/717"⟩, ⟨36, "DU/2015/1265"⟩, ⟨37, "DU/2015/1265"⟩, ⟨49, "DU/2004/880"⟩, ⟨78, "DU/2015/1265"⟩, ⟨80, "DU/2003/717"⟩, ⟨82, "DU/2003/717"⟩, ⟨85, "DU/2003/717"⟩, ⟨88, "DU/2003/717"⟩, ⟨92, "DU/2003/717"⟩, ⟨96, "DU/2008/1570"⟩, ⟨99, "DU/2003/717"⟩, ⟨108, "DU/1964/93"⟩, ⟨110, "DU/1960/168"⟩, ⟨112, "DU/1994/414"⟩, ⟨113, "DU/1994/414"⟩, ⟨139, "DU/1997/348"⟩, ⟨154, "DU/2002/1204"⟩, ⟨165, "DU/1997/553"⟩, ⟨185, "DU/2005/565"⟩, ⟨208, "DU/2002/1204"⟩, ⟨210, "DU/2012/1529"⟩, ⟨210, "DU/2002/1204"⟩, ⟨221, "DU/1998/1118"⟩, ⟨234, "DU/1997/926"⟩, ⟨236, "DU/1964/296"⟩, ⟨246, "DU/1994/414"⟩, ⟨250, "DU/1994/414"⟩, ⟨251, "DU/1994/414"⟩, ⟨260, "DU/1960/168"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_961

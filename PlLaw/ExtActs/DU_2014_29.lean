import PlLaw.Ext

/-! DU/2014/29: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2014_29
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2003/1590" => .uchylony
  | "DU/2004/145" => .uchylony
  | "DU/2004/287" => .obowiazujacy
  | "DU/2004/625" => .obowiazujacy
  | "DU/2004/872" => .uchylony
  | "DU/2006/1045" => .obowiazujacy
  | "DU/2006/127" => .obowiazujacy
  | "DU/2007/1033" => .obowiazujacy
  | "DU/2008/1281" => .uchylony
  | "DU/2008/1342" => .uchylony
  | "DU/2009/976" => .obowiazujacy
  | "DU/2010/744" => .uchylony
  | "DU/2011/1016" => .obowiazujacy
  | "DU/2011/278" => .obowiazujacy
  | "DU/2011/622" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2004/625"⟩, ⟨71, "DU/2011/278"⟩, ⟨71, "DU/2004/287"⟩, ⟨81, "DU/2009/976"⟩, ⟨81, "DU/2012/1529"⟩, ⟨82, "DU/2006/127"⟩, ⟨83, "DU/2006/1045"⟩, ⟨84, "DU/2007/1033"⟩, ⟨84, "DU/2011/622"⟩, ⟨84, "DU/2011/1016"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2008/1342"⟩, ⟨61, "DU/2003/1590"⟩, ⟨64, "DU/2004/145"⟩, ⟨71, "DU/2010/744"⟩, ⟨81, "DU/2008/1281"⟩, ⟨81, "DU/2004/872"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2014_29

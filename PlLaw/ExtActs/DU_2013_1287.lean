import PlLaw.Ext

/-! DU/2013/1287: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2013_1287
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/179" => .obowiazujacy
  | "DU/1991/27" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/2002/1069" => .obowiazujacy
  | "DU/2003/1590" => .uchylony
  | "DU/2004/625" => .obowiazujacy
  | "DU/2008/1342" => .uchylony
  | "DU/2008/856" => .uchylony
  | "DU/2009/767" => .uchylony
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2011/1634" => .uchylony
  | "DU/2011/397" => .uchylony
  | "DU/2012/361" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/27"⟩, ⟨6, "DU/1991/179"⟩, ⟨11, "DU/1991/350"⟩, ⟨12, "DU/1992/86"⟩, ⟨17, "DU/1997/152"⟩, ⟨28, "DU/2002/1069"⟩, ⟨30, "DU/2004/625"⟩, ⟨31, "DU/2011/1039"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2009/767"⟩, ⟨6, "DU/2008/856"⟩, ⟨11, "DU/2012/361"⟩, ⟨12, "DU/2011/397"⟩, ⟨17, "DU/2011/1634"⟩, ⟨29, "DU/2003/1590"⟩, ⟨30, "DU/2008/1342"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2013_1287

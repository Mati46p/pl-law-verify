import PlLaw.Ext

/-! DU/2009/458: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_458
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1984/268" => .obowiazujacy
  | "DU/1991/31" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1998/94" => .uchylony
  | "DU/2002/1682" => .obowiazujacy
  | "DU/2003/1966" => .uchylony
  | "DU/2004/2572" => .uchylony
  | "DU/2006/674" => .uchylony
  | "DU/2006/844" => .uchylony
  | "DU/2006/969" => .uchylony
  | "DU/2008/1419" => .uchylony
  | "DU/2008/539" => .uchylony
  | "DU/2008/917" => .obowiazujacy
  | "DU/2009/2" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/425"⟩, ⟨116, "DU/1974/141"⟩, ⟨119, "DU/1982/19"⟩, ⟨122, "DU/1984/268"⟩, ⟨123, "DU/1991/31"⟩, ⟨124, "DU/2002/1682"⟩, ⟨126, "DU/2008/917"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2004/2572"⟩, ⟨116, "DU/1998/94"⟩, ⟨119, "DU/2006/674"⟩, ⟨122, "DU/2006/969"⟩, ⟨123, "DU/2006/844"⟩, ⟨125, "DU/2008/539"⟩, ⟨125, "DU/2008/1419"⟩, ⟨125, "DU/2009/2"⟩, ⟨125, "DU/2003/1966"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_458

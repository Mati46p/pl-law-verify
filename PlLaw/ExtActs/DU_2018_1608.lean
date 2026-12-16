import PlLaw.Ext

/-! DU/2018/1608: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_1608
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/234" => .obowiazujacy
  | "DU/1991/235" => .obowiazujacy
  | "DU/1991/236" => .obowiazujacy
  | "DU/1991/493" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/2002/556" => .obowiazujacy
  | "DU/2003/1608" => .obowiazujacy
  | "DU/2003/844" => .obowiazujacy
  | "DU/2004/1207" => .obowiazujacy
  | "DU/2005/551" => .obowiazujacy
  | "DU/2006/1077" => .obowiazujacy
  | "DU/2008/525" => .uchylony
  | "DU/2013/1291" => .obowiazujacy
  | "DU/2015/1240" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/234"⟩, ⟨49, "DU/1974/141"⟩, ⟨65, "DU/1991/235"⟩, ⟨74, "DU/1991/236"⟩, ⟨75, "DU/1991/493"⟩, ⟨76, "DU/1994/163"⟩, ⟨77, "DU/2002/556"⟩, ⟨78, "DU/2003/844"⟩, ⟨79, "DU/2003/1608"⟩, ⟨80, "DU/2004/1207"⟩, ⟨81, "DU/2005/551"⟩, ⟨82, "DU/2006/1077"⟩, ⟨84, "DU/2013/1291"⟩, ⟨85, "DU/2015/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨83, "DU/2008/525"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_1608

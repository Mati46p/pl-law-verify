import PlLaw.Ext

/-! DU/2014/169: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2014_169
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/450" => .uchylony
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2010/1726" => .obowiazujacy
  | "DU/2011/1707" => .obowiazujacy
  | "DU/2012/1285" => .obowiazujacy
  | "DU/2013/1440" => .uchylony
  | "DU/2013/1442" => .uchylony
  | "DU/2013/1717" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2010/1726"⟩, ⟨0, "DU/2011/1707"⟩, ⟨0, "DU/2012/1285"⟩, ⟨0, "DU/2013/1717"⟩, ⟨0, "DU/2013/1734"⟩, ⟨0, "DU/1998/1118"⟩, ⟨28, "DU/1998/887"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2013/1440"⟩, ⟨28, "DU/2013/1442"⟩, ⟨29, "DU/1991/450"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2014_169

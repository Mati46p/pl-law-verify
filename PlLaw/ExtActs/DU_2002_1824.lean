import PlLaw.Ext

/-! DU/2002/1824: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_1824
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1966/151" => .obowiazujacy
  | "DU/1991/442" => .uchylony
  | "DU/1995/420" => .uchylony
  | "DU/1995/654" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/1998/1014" => .uchylony
  | "DU/2000/1158" => .obowiazujacy
  | "DU/2000/1252" => .obowiazujacy
  | "DU/2000/443" => .obowiazujacy
  | "DU/2000/704" => .uchylony
  | "DU/2000/960" => .uchylony
  | "DU/2002/1177" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/484"⟩, ⟨77, "DU/1966/151"⟩, ⟨85, "DU/1995/654"⟩, ⟨96, "DU/2000/443"⟩, ⟨98, "DU/2000/1158"⟩, ⟨103, "DU/2000/1252"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1, "DU/2000/704"⟩, ⟨1, "DU/2002/1177"⟩, ⟨81, "DU/1991/442"⟩, ⟨84, "DU/1995/420"⟩, ⟨93, "DU/1998/1014"⟩, ⟨97, "DU/2000/960"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_1824

import PlLaw.Ext

/-! DU/2006/1077: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_1077
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1982/210" => .obowiazujacy
  | "DU/1991/234" => .obowiazujacy
  | "DU/1991/236" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1252" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2002/556" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2015/1240" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨4, "DU/2000/1252"⟩, ⟨9, "DU/2012/855"⟩, ⟨10, "DU/1982/210"⟩, ⟨12, "DU/2000/1037"⟩, ⟨17, "DU/1994/591"⟩, ⟨30, "DU/1964/296"⟩, ⟨32, "DU/2000/1037"⟩, ⟨82, "DU/1964/296"⟩, ⟨84, "DU/2000/1037"⟩, ⟨92, "DU/1964/296"⟩, ⟨93, "DU/1964/93"⟩, ⟨93, "DU/1964/296"⟩, ⟨101, "DU/1964/296"⟩, ⟨103, "DU/2002/556"⟩, ⟨139, "DU/1991/234"⟩, ⟨143, "DU/2015/1240"⟩, ⟨187, "DU/1991/236"⟩, ⟨313, "DU/1964/296"⟩, ⟨320, "DU/1991/234"⟩, ⟨335, "DU/2000/1037"⟩, ⟨363, "DU/2001/1148"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_1077

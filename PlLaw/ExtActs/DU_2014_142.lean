import PlLaw.Ext

/-! DU/2014/142: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2014_142
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/934" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2004/1207" => .obowiazujacy
  | "DU/2013/1030" => .uchylony
  | "DU/2013/1442" => .uchylony
  | "DU/2013/1717" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/1997/934"⟩, ⟨84, "DU/2013/1717"⟩, ⟨117, "DU/2004/1207"⟩, ⟨138, "DU/2013/1717"⟩, ⟨139, "DU/2013/1717"⟩, ⟨139, "DU/1998/887"⟩, ⟨185, "DU/2013/1717"⟩, ⟨186, "DU/2013/1717"⟩, ⟨203, "DU/2013/1717"⟩, ⟨251, "DU/2000/1037"⟩, ⟨255, "DU/2000/1037"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨138, "DU/2013/1442"⟩, ⟨251, "DU/2013/1030"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2014_142

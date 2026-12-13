import PlLaw.Ext

/-! DU/2005/1316: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_1316
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1995/420" => .uchylony
  | "DU/2001/1081" => .uchylony
  | "DU/2001/1300" => .uchylony
  | "DU/2002/1661" => .obowiazujacy
  | "DU/2002/1824" => .obowiazujacy
  | "DU/2003/1030" => .uchylony
  | "DU/2003/2124" => .obowiazujacy
  | "DU/2004/1693" => .obowiazujacy
  | "DU/2004/1956" => .uchylony
  | "DU/2004/2442" => .obowiazujacy
  | "DU/2004/889" => .obowiazujacy
  | "DU/2004/959" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1964/93"⟩, ⟨1, "DU/2002/1824"⟩, ⟨1, "DU/2003/2124"⟩, ⟨2, "DU/2004/959"⟩, ⟨2, "DU/2004/1693"⟩, ⟨12, "DU/2002/1661"⟩, ⟨12, "DU/2004/889"⟩, ⟨12, "DU/2004/2442"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1, "DU/2001/1300"⟩, ⟨1, "DU/1995/420"⟩, ⟨2, "DU/2001/1081"⟩, ⟨2, "DU/2003/1030"⟩, ⟨12, "DU/2004/1956"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_1316

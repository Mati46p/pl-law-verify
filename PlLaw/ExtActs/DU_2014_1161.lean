import PlLaw.Ext

/-! DU/2014/1161: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2014_1161
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2012/1314" => .uchylony
  | "DU/2012/591" => .uchylony
  | "DU/2013/1030" => .uchylony
  | "DU/2013/1203" => .uchylony
  | "DU/2013/1442" => .uchylony
  | "DU/2013/2" => .obowiazujacy
  | "DU/2014/101" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/769"⟩, ⟨26, "DU/1964/296"⟩, ⟨27, "DU/2013/2"⟩, ⟨27, "DU/1995/439"⟩, ⟨42, "DU/2013/2"⟩, ⟨42, "DU/1995/702"⟩, ⟨70, "DU/1998/887"⟩, ⟨75, "DU/2014/265"⟩, ⟨75, "DU/2000/1037"⟩, ⟨80, "DU/2013/2"⟩, ⟨80, "DU/1995/702"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2013/1203"⟩, ⟨26, "DU/2014/101"⟩, ⟨27, "DU/2012/591"⟩, ⟨42, "DU/2012/1314"⟩, ⟨70, "DU/2013/1442"⟩, ⟨75, "DU/2013/1030"⟩, ⟨80, "DU/2012/1314"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2014_1161

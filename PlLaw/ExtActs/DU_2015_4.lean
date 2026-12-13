import PlLaw.Ext

/-! DU/2015/4: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_4
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2013/1030" => .uchylony
  | "DU/2013/1203" => .uchylony
  | "DU/2013/330" => .uchylony
  | "DU/2014/101" => .uchylony
  | "DU/2014/1025" => .uchylony
  | "DU/2014/1161" => .obowiazujacy
  | "DU/2014/121" => .uchylony
  | "DU/2014/827" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2014/265"⟩, ⟨0, "DU/2014/1161"⟩, ⟨0, "DU/2000/1037"⟩, ⟨41, "DU/2014/827"⟩, ⟨41, "DU/1964/93"⟩, ⟨42, "DU/1964/296"⟩, ⟨47, "DU/1994/591"⟩, ⟨50, "DU/1997/769"⟩, ⟨64, "DU/2005/1398"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2013/1030"⟩, ⟨41, "DU/2014/121"⟩, ⟨42, "DU/2014/101"⟩, ⟨47, "DU/2013/330"⟩, ⟨50, "DU/2013/1203"⟩, ⟨64, "DU/2014/1025"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_4

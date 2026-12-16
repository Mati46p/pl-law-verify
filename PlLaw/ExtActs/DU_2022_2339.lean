import PlLaw.Ext

/-! DU/2022/2339: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_2339
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2011/715" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2014/1585" => .obowiazujacy
  | "DU/2017/819" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1964/93"⟩, ⟨3, "DU/1964/296"⟩, ⟨8, "DU/1997/553"⟩, ⟨9, "DU/1997/939"⟩, ⟨13, "DU/2006/1119"⟩, ⟨15, "DU/2011/1175"⟩, ⟨16, "DU/2012/855"⟩, ⟨17, "DU/2011/715"⟩, ⟨43, "DU/2014/1585"⟩, ⟨43, "DU/1964/93"⟩, ⟨44, "DU/2017/819"⟩, ⟨58, "DU/1964/93"⟩, ⟨58, "DU/2006/1119"⟩, ⟨58, "DU/2014/1585"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_2339

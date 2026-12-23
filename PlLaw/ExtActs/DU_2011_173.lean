import PlLaw.Ext

/-! DU/2011/173: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_173
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2007/331" => .obowiazujacy
  | "DU/2016/177" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨4, "DU/1964/93"⟩, ⟨5, "DU/1960/168"⟩, ⟨9, "DU/1964/93"⟩, ⟨15, "DU/1960/168"⟩, ⟨16, "DU/1997/926"⟩, ⟨17, "DU/2002/1270"⟩, ⟨18, "DU/2002/1270"⟩, ⟨19, "DU/2002/1270"⟩, ⟨20, "DU/1960/168"⟩, ⟨21, "DU/1997/926"⟩, ⟨22, "DU/2002/1270"⟩, ⟨23, "DU/1964/296"⟩, ⟨24, "DU/1964/296"⟩, ⟨25, "DU/2007/331"⟩, ⟨31, "DU/2016/177"⟩, ⟨35, "DU/1964/296"⟩, ⟨36, "DU/1964/296"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_173

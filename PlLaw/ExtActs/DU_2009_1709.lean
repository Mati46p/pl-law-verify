import PlLaw.Ext

/-! DU/2009/1709: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_1709
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1950/458" => .uchylony
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1980/18" => .obowiazujacy
  | "DU/1989/158" => .uchylony
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2010/620" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨37, "DU/2009/417"⟩, ⟨47, "DU/1997/152"⟩, ⟨67, "DU/1997/152"⟩, ⟨89, "DU/1974/141"⟩, ⟨110, "DU/1997/553"⟩, ⟨165, "DU/1960/168"⟩, ⟨166, "DU/1980/18"⟩, ⟨212, "DU/1997/152"⟩, ⟨221, "DU/1997/152"⟩, ⟨316, "DU/2011/657"⟩, ⟨322, "DU/1997/152"⟩, ⟨332, "DU/1997/152"⟩, ⟨385, "DU/2005/565"⟩, ⟨398, "DU/1997/152"⟩, ⟨399, "DU/1997/152"⟩, ⟨446, "DU/1999/636"⟩, ⟨457, "DU/2001/1198"⟩, ⟨588, "DU/1997/152"⟩, ⟨644, "DU/1997/555"⟩, ⟨651, "DU/1997/152"⟩, ⟨661, "DU/1997/555"⟩, ⟨673, "DU/1997/555"⟩, ⟨676, "DU/1997/555"⟩, ⟨734, "DU/1997/555"⟩, ⟨735, "DU/1997/553"⟩, ⟨740, "DU/1997/555"⟩, ⟨742, "DU/1997/555"⟩, ⟨806, "DU/2010/620"⟩, ⟨808, "DU/1997/152"⟩, ⟨809, "DU/1997/152"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨428, "DU/1950/458"⟩, ⟨804, "DU/1989/158"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_1709

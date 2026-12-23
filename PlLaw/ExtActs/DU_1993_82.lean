import PlLaw.Ext

/-! DU/1993/82: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1993_82
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1980/111" => .uchylony
  | "DU/1981/122" => .obowiazujacy
  | "DU/1989/21" => .uchylony
  | "DU/1990/298" => .uchylony
  | "DU/1991/350" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨57, "DU/1991/350"⟩, ⟨62, "DU/1964/93"⟩, ⟨117, "DU/1996/561"⟩, ⟨129, "DU/1964/296"⟩, ⟨141, "DU/1966/151"⟩, ⟨141, "DU/1964/296"⟩, ⟨186, "DU/1964/93"⟩, ⟨188, "DU/2005/1539"⟩, ⟨203, "DU/1981/122"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨48, "DU/1990/298"⟩, ⟨55, "DU/1980/111"⟩, ⟨56, "DU/1989/21"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1993_82

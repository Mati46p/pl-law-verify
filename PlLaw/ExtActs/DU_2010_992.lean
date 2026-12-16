import PlLaw.Ext

/-! DU/2010/992: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2010_992
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2001/906" => .obowiazujacy
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2004/1807" => .uchylony
  | "DU/2010/992" => .obowiazujacy
  | "DU/2025/680" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨7, "DU/2001/906"⟩, ⟨62, "DU/1966/151"⟩, ⟨62, "DU/1964/296"⟩, ⟨68, "DU/1960/168"⟩, ⟨70, "DU/2004/1291"⟩, ⟨73, "DU/1997/926"⟩, ⟨74, "DU/1966/151"⟩, ⟨125, "DU/1992/86"⟩, ⟨126, "DU/1991/350"⟩, ⟨126, "DU/1992/86"⟩, ⟨127, "DU/2010/992"⟩, ⟨129, "DU/2025/680"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1, "DU/2004/1807"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_992

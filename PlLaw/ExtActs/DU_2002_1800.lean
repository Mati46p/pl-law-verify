import PlLaw.Ext

/-! DU/2002/1800: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_1800
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/230" => .uchylony
  | "DU/1980/6" => .uchylony
  | "DU/1992/86" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1999/1178" => .uchylony
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/1177" => .uchylony
  | "DU/2003/2037" => .uchylony
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2004/1808" => .uchylony
  | "DU/2011/1378" => .obowiazujacy
  | "DU/2025/620" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨28, "DU/1960/168"⟩, ⟨157, "DU/1960/168"⟩, ⟨215, "DU/2001/627"⟩, ⟨264, "DU/2001/627"⟩, ⟨267, "DU/1997/926"⟩, ⟨287, "DU/2025/620"⟩, ⟨343, "DU/2000/1037"⟩, ⟨344, "DU/2000/1037"⟩, ⟨372, "DU/1992/86"⟩, ⟨398, "DU/2004/1291"⟩, ⟨400, "DU/2011/1378"⟩, ⟨405, "DU/2025/620"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨2, "DU/1999/1178"⟩, ⟨3, "DU/2002/1177"⟩, ⟨215, "DU/1980/6"⟩, ⟨215, "DU/1974/230"⟩, ⟨397, "DU/2004/1808"⟩, ⟨399, "DU/2003/2037"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_1800

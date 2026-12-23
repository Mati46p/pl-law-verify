import PlLaw.Ext

/-! DU/2006/1590: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_1590
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/442" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2004/1267" => .uchylony
  | "DU/2004/2703" => .obowiazujacy
  | "DU/2004/65" => .uchylony
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/2104" => .uchylony
  | "DU/2005/60" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/926"⟩, ⟨57, "DU/2002/1270"⟩, ⟨71, "DU/2004/2703"⟩, ⟨71, "DU/2005/1538"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2005/60"⟩, ⟨56, "DU/2004/65"⟩, ⟨56, "DU/1991/442"⟩, ⟨71, "DU/2004/1267"⟩, ⟨71, "DU/2005/2104"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_1590

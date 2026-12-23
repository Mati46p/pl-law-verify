import PlLaw.Ext

/-! DU/2006/721: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_721
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1981/122" => .obowiazujacy
  | "DU/1996/493" => .uchylony
  | "DU/1996/561" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/2002/1397" => .uchylony
  | "DU/2002/2055" => .obowiazujacy
  | "DU/2002/981" => .uchylony
  | "DU/2004/2703" => .obowiazujacy
  | "DU/2005/1399" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1996/561"⟩, ⟨25, "DU/2002/2055"⟩, ⟨25, "DU/2004/2703"⟩, ⟨25, "DU/2005/1399"⟩, ⟨25, "DU/1981/122"⟩, ⟨29, "DU/1997/679"⟩, ⟨31, "DU/2002/2055"⟩, ⟨31, "DU/2004/2703"⟩, ⟨31, "DU/2005/1399"⟩, ⟨31, "DU/1981/122"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2002/1397"⟩, ⟨25, "DU/2002/981"⟩, ⟨28, "DU/1996/493"⟩, ⟨31, "DU/2002/981"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_721

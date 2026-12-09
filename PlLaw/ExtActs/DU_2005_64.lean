import PlLaw.Ext

/-! DU/2005/64: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_64
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2003/2221" => .obowiazujacy
  | "DU/2003/2273" => .obowiazujacy
  | "DU/2004/1551" => .obowiazujacy
  | "DU/2004/386" => .obowiazujacy
  | "DU/2004/959" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1994/2"⟩, ⟨3, "DU/2003/2273"⟩, ⟨3, "DU/2004/386"⟩, ⟨3, "DU/2004/1551"⟩, ⟨3, "DU/2004/1709"⟩, ⟨4, "DU/2003/2221"⟩, ⟨4, "DU/2004/386"⟩, ⟨4, "DU/2004/959"⟩, ⟨5, "DU/2004/572"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := by decide +kernel

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := by decide +kernel

end PlLaw.ExtActs.DU_2005_64

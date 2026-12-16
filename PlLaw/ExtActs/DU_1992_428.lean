import PlLaw.Ext

/-! DU/1992/428: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1992_428
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/214" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2002/1674" => .obowiazujacy
  | "DU/2005/114" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2024/1572" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨47, "DU/1997/926"⟩, ⟨60, "DU/2024/1572"⟩, ⟨79, "DU/2009/1240"⟩, ⟨86, "DU/1990/95"⟩, ⟨86, "DU/1998/578"⟩, ⟨86, "DU/1998/576"⟩, ⟨88, "DU/2009/1240"⟩, ⟨151, "DU/2002/1270"⟩, ⟨168, "DU/2005/114"⟩, ⟨216, "DU/2002/1674"⟩, ⟨243, "DU/1982/214"⟩, ⟨257, "DU/2024/1572"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1992_428

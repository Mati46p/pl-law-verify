import PlLaw.Ext

/-! DU/2011/458: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_458
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1920/178" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1983/207" => .obowiazujacy
  | "DU/1991/91" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2004/1758" => .uchylony
  | "DU/2005/1954" => .uchylony
  | "DU/2008/1158" => .uchylony
  | "DU/2009/1317" => .obowiazujacy
  | "DU/2009/1361" => .uchylony
  | "DU/2009/286" => .obowiazujacy
  | "DU/2009/768" => .uchylony
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2011/398" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1964/93"⟩, ⟨30, "DU/1920/178"⟩, ⟨34, "DU/1964/296"⟩, ⟨41, "DU/1966/151"⟩, ⟨42, "DU/2011/398"⟩, ⟨42, "DU/1983/207"⟩, ⟨51, "DU/2009/286"⟩, ⟨51, "DU/2009/1317"⟩, ⟨51, "DU/2010/1228"⟩, ⟨51, "DU/1991/91"⟩, ⟨60, "DU/2003/535"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨30, "DU/2004/1758"⟩, ⟨41, "DU/2005/1954"⟩, ⟨42, "DU/2009/768"⟩, ⟨51, "DU/2008/1158"⟩, ⟨60, "DU/2009/1361"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_458

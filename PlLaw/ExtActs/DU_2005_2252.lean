import PlLaw.Ext

/-! DU/2005/2252: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_2252
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/591" => .obowiazujacy
  | "DU/2002/694" => .uchylony
  | "DU/2003/1152" => .obowiazujacy
  | "DU/2003/2276" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2004/2155" => .obowiazujacy
  | "DU/2004/959" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2005/66" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2003/535"⟩, ⟨0, "DU/2003/1152"⟩, ⟨0, "DU/2003/1324"⟩, ⟨0, "DU/2003/2276"⟩, ⟨0, "DU/2004/959"⟩, ⟨0, "DU/2004/1535"⟩, ⟨0, "DU/2004/1546"⟩, ⟨0, "DU/2004/2155"⟩, ⟨0, "DU/2005/66"⟩, ⟨0, "DU/2005/1539"⟩, ⟨0, "DU/1994/591"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2002/694"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_2252

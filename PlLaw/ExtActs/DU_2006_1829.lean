import PlLaw.Ext

/-! DU/2006/1829: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_1829
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1996/493" => .uchylony
  | "DU/2000/306" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2009/100" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2015/1223" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2025/179" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨17, "DU/2002/1112"⟩, ⟨43, "DU/2016/2259"⟩, ⟨61, "DU/2015/1223"⟩, ⟨67, "DU/2009/100"⟩, ⟨69, "DU/2009/1240"⟩, ⟨114, "DU/2000/306"⟩, ⟨166, "DU/1994/591"⟩, ⟨185, "DU/1992/86"⟩, ⟨189, "DU/2004/535"⟩, ⟨208, "DU/2025/179"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨186, "DU/1996/493"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_1829

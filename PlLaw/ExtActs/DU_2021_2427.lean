import PlLaw.Ext

/-! DU/2021/2427: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_2427
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1997/117" => .uchylony
  | "DU/1999/930" => .obowiazujacy
  | "DU/2001/353" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2021/1927" => .obowiazujacy
  | "DU/2021/2105" => .obowiazujacy
  | "DU/2021/2133" => .obowiazujacy
  | "DU/2021/694" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2009/11"⟩, ⟨80, "DU/2001/353"⟩, ⟨224, "DU/1992/86"⟩, ⟨228, "DU/1994/627"⟩, ⟨234, "DU/1999/930"⟩, ⟨237, "DU/2004/535"⟩, ⟨241, "DU/2021/694"⟩, ⟨244, "DU/2021/2133"⟩, ⟨244, "DU/1991/350"⟩, ⟨245, "DU/2021/1927"⟩, ⟨248, "DU/2021/2105"⟩, ⟨308, "DU/1992/86"⟩, ⟨308, "DU/2004/535"⟩, ⟨308, "DU/2021/1927"⟩, ⟨308, "DU/1999/930"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨96, "DU/1997/117"⟩, ⟨216, "DU/1997/117"⟩, ⟨223, "DU/1997/117"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_2427

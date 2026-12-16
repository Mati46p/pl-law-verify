import PlLaw.Ext

/-! DU/2002/1956: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_1956
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/852" => .uchylony
  | "DU/2003/535" => .obowiazujacy
  | "DU/2004/1800" => .uchylony
  | "DU/2015/238" => .obowiazujacy
  | "DU/2015/978" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2025/620" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨9, "DU/1994/591"⟩, ⟨10, "DU/1995/439"⟩, ⟨13, "DU/1997/926"⟩, ⟨75, "DU/2017/59"⟩, ⟨102, "DU/2000/1037"⟩, ⟨110, "DU/2000/1037"⟩, ⟨122, "DU/2003/535"⟩, ⟨133, "DU/2015/238"⟩, ⟨135, "DU/2015/978"⟩, ⟨135, "DU/2003/535"⟩, ⟨140, "DU/1992/86"⟩, ⟨141, "DU/2000/1037"⟩, ⟨147, "DU/2025/620"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨5, "DU/2000/852"⟩, ⟨144, "DU/2004/1800"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_1956

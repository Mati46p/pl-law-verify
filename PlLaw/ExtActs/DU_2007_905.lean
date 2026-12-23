import PlLaw.Ext

/-! DU/2007/905: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_905
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2018/9" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨7, "DU/1994/591"⟩, ⟨10, "DU/1997/348"⟩, ⟨11, "DU/1997/348"⟩, ⟨14, "DU/1997/348"⟩, ⟨16, "DU/1997/348"⟩, ⟨17, "DU/1997/348"⟩, ⟨152, "DU/1992/86"⟩, ⟨184, "DU/1964/296"⟩, ⟨216, "DU/1997/348"⟩, ⟨261, "DU/1997/348"⟩, ⟨279, "DU/1964/296"⟩, ⟨301, "DU/1992/86"⟩, ⟨302, "DU/1992/86"⟩, ⟨304, "DU/1992/86"⟩, ⟨305, "DU/2004/535"⟩, ⟨306, "DU/1992/86"⟩, ⟨319, "DU/2004/535"⟩, ⟨327, "DU/1997/348"⟩, ⟨338, "DU/2000/1037"⟩, ⟨354, "DU/1966/151"⟩, ⟨354, "DU/1964/296"⟩, ⟨355, "DU/1997/926"⟩, ⟨365, "DU/2004/1546"⟩, ⟨378, "DU/2015/478"⟩, ⟨380, "DU/2018/9"⟩, ⟨382, "DU/2000/1037"⟩, ⟨390, "DU/1997/348"⟩, ⟨392, "DU/1997/348"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_905

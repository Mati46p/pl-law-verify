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
  | "DU/2000/654" => .uchylony
  | "DU/2002/694" => .uchylony
  | "DU/2004/535" => .obowiazujacy
  | "DU/2005/1954" => .uchylony
  | "DU/2005/60" => .uchylony
  | "DU/2006/625" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨8, "DU/1994/591"⟩, ⟨11, "DU/1997/348"⟩, ⟨12, "DU/1997/348"⟩, ⟨15, "DU/1997/348"⟩, ⟨17, "DU/1997/348"⟩, ⟨18, "DU/1997/348"⟩, ⟨149, "DU/1992/86"⟩, ⟨182, "DU/1964/296"⟩, ⟨215, "DU/1997/348"⟩, ⟨265, "DU/1997/348"⟩, ⟨283, "DU/1964/296"⟩, ⟨305, "DU/1992/86"⟩, ⟨306, "DU/1992/86"⟩, ⟨308, "DU/1992/86"⟩, ⟨309, "DU/2004/535"⟩, ⟨310, "DU/1992/86"⟩, ⟨322, "DU/2004/535"⟩, ⟨328, "DU/1997/348"⟩, ⟨340, "DU/2000/1037"⟩, ⟨358, "DU/1966/151"⟩, ⟨358, "DU/1964/296"⟩, ⟨359, "DU/1997/926"⟩, ⟨382, "DU/2000/1037"⟩, ⟨390, "DU/1997/348"⟩, ⟨398, "DU/1997/348"⟩, ⟨400, "DU/1997/348"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨8, "DU/2002/694"⟩, ⟨11, "DU/2006/625"⟩, ⟨149, "DU/2000/654"⟩, ⟨358, "DU/2005/1954"⟩, ⟨359, "DU/2005/60"⟩, ⟨390, "DU/2006/625"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_905

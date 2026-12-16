import PlLaw.Ext

/-! DU/2016/1920: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_1920
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1993/211" => .obowiazujacy
  | "DU/1994/535" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/2002/1069" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2003/1176" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2005/141" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2007/331" => .obowiazujacy
  | "DU/2009/101" => .uchylony
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2010/857" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2012/769" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2025/1165" => .obowiazujacy
  | "DU/2025/1173" => .obowiazujacy
  | "DU/2025/620" => .obowiazujacy
  | "DU/2025/794" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/2019/2019"⟩, ⟨10, "DU/2002/1204"⟩, ⟨59, "DU/2002/1069"⟩, ⟨60, "DU/2002/1069"⟩, ⟨64, "DU/2005/1538"⟩, ⟨70, "DU/2010/1228"⟩, ⟨85, "DU/1994/591"⟩, ⟨160, "DU/1993/211"⟩, ⟨164, "DU/2012/1529"⟩, ⟨172, "DU/1964/93"⟩, ⟨265, "DU/1974/141"⟩, ⟨312, "DU/1997/553"⟩, ⟨314, "DU/2010/857"⟩, ⟨317, "DU/2012/769"⟩, ⟨319, "DU/2012/769"⟩, ⟨325, "DU/2007/331"⟩, ⟨326, "DU/2007/331"⟩, ⟨364, "DU/1997/776"⟩, ⟨364, "DU/2025/620"⟩, ⟨365, "DU/2011/887"⟩, ⟨366, "DU/1997/557"⟩, ⟨367, "DU/1994/535"⟩, ⟨368, "DU/2004/593"⟩, ⟨369, "DU/2003/1176"⟩, ⟨371, "DU/2005/141"⟩, ⟨442, "DU/1992/86"⟩, ⟨474, "DU/1964/296"⟩, ⟨475, "DU/1964/93"⟩, ⟨548, "DU/2025/794"⟩, ⟨551, "DU/2025/1173"⟩, ⟨556, "DU/2025/1165"⟩, ⟨558, "DU/2025/794"⟩, ⟨561, "DU/2025/620"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨524, "DU/2009/101"⟩, ⟨545, "DU/2009/101"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_1920

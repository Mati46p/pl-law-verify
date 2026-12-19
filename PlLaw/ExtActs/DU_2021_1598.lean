import PlLaw.Ext

/-! DU/2021/1598: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_1598
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/147" => .obowiazujacy
  | "DU/1991/234" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1996/703" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/938" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2001/1351" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2003/594" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2004/871" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2009/308" => .obowiazujacy
  | "DU/2010/226" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2011/715" => .obowiazujacy
  | "DU/2015/1348" => .obowiazujacy
  | "DU/2015/1513" => .obowiazujacy
  | "DU/2016/2261" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/996"⟩, ⟨11, "DU/1992/86"⟩, ⟨11, "DU/1997/938"⟩, ⟨11, "DU/2001/1198"⟩, ⟨11, "DU/2003/594"⟩, ⟨11, "DU/2006/1119"⟩, ⟨11, "DU/2011/1175"⟩, ⟨11, "DU/2016/2261"⟩, ⟨11, "DU/2020/2320"⟩, ⟨97, "DU/2015/1513"⟩, ⟨199, "DU/1974/141"⟩, ⟨200, "DU/1991/234"⟩, ⟨243, "DU/2017/1089"⟩, ⟨318, "DU/2010/226"⟩, ⟨333, "DU/1992/86"⟩, ⟨335, "DU/2010/226"⟩, ⟨336, "DU/1997/769"⟩, ⟨337, "DU/2016/996"⟩, ⟨339, "DU/1997/926"⟩, ⟨340, "DU/1997/938"⟩, ⟨341, "DU/2016/996"⟩, ⟨342, "DU/1982/147"⟩, ⟨342, "DU/1996/703"⟩, ⟨343, "DU/1997/939"⟩, ⟨344, "DU/2016/996"⟩, ⟨346, "DU/2011/715"⟩, ⟨348, "DU/2016/996"⟩, ⟨350, "DU/2001/1351"⟩, ⟨360, "DU/2001/1198"⟩, ⟨363, "DU/2002/1270"⟩, ⟨364, "DU/2003/535"⟩, ⟨378, "DU/2003/594"⟩, ⟨379, "DU/2004/535"⟩, ⟨380, "DU/2004/871"⟩, ⟨384, "DU/1997/939"⟩, ⟨385, "DU/2006/1119"⟩, ⟨391, "DU/2016/996"⟩, ⟨391, "DU/2005/1538"⟩, ⟨394, "DU/2009/308"⟩, ⟨395, "DU/2010/226"⟩, ⟨403, "DU/2016/996"⟩, ⟨428, "DU/2011/1175"⟩, ⟨429, "DU/2015/1348"⟩, ⟨429, "DU/2006/1119"⟩, ⟨429, "DU/1997/939"⟩, ⟨430, "DU/2015/1513"⟩, ⟨431, "DU/2016/2261"⟩, ⟨434, "DU/2019/2019"⟩, ⟨444, "DU/2017/1089"⟩, ⟨459, "DU/2019/2019"⟩, ⟨464, "DU/2020/2320"⟩, ⟨465, "DU/2010/226"⟩, ⟨466, "DU/2016/996"⟩, ⟨475, "DU/2005/1538"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_1598

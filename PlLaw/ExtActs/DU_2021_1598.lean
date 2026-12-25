import PlLaw.Ext

/-! DU/2021/1598: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_1598
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1992/86" => .obowiazujacy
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
  | "DU/2015/1348" => .obowiazujacy
  | "DU/2015/1513" => .obowiazujacy
  | "DU/2016/2261" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/996"⟩, ⟨87, "DU/2015/1513"⟩, ⟨313, "DU/1992/86"⟩, ⟨316, "DU/1997/769"⟩, ⟨319, "DU/1997/926"⟩, ⟨320, "DU/1997/938"⟩, ⟨323, "DU/1997/939"⟩, ⟨330, "DU/2001/1351"⟩, ⟨340, "DU/2001/1198"⟩, ⟨343, "DU/2002/1270"⟩, ⟨344, "DU/2003/535"⟩, ⟨356, "DU/2003/594"⟩, ⟨357, "DU/2004/535"⟩, ⟨358, "DU/2004/871"⟩, ⟨363, "DU/2006/1119"⟩, ⟨368, "DU/2009/308"⟩, ⟨369, "DU/2010/226"⟩, ⟨402, "DU/2011/1175"⟩, ⟨403, "DU/2015/1348"⟩, ⟨404, "DU/2015/1513"⟩, ⟨405, "DU/2016/2261"⟩, ⟨418, "DU/2017/1089"⟩, ⟨433, "DU/2019/2019"⟩, ⟨438, "DU/2020/2320"⟩, ⟨449, "DU/2005/1538"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_1598

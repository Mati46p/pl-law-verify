import PlLaw.Ext

/-! DU/2026/1098: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2026_1098
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1966/151" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/938" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/930" => .obowiazujacy
  | "DU/2003/1152" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2004/1205" => .obowiazujacy
  | "DU/2004/1207" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2008/1507" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2013/1289" => .obowiazujacy
  | "DU/2015/1348" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2015/978" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | "DU/2017/819" => .obowiazujacy
  | "DU/2018/2215" => .obowiazujacy
  | "DU/2026/1098" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨25, "DU/1997/934"⟩, ⟨50, "DU/2015/978"⟩, ⟨61, "DU/1997/926"⟩, ⟨62, "DU/1997/939"⟩, ⟨63, "DU/2003/535"⟩, ⟨64, "DU/2016/996"⟩, ⟨65, "DU/2015/1844"⟩, ⟨66, "DU/2009/1240"⟩, ⟨67, "DU/2004/1546"⟩, ⟨68, "DU/2005/1538"⟩, ⟨69, "DU/2003/1152"⟩, ⟨104, "DU/1966/151"⟩, ⟨104, "DU/2013/1289"⟩, ⟨290, "DU/1991/350"⟩, ⟨291, "DU/2026/1098"⟩, ⟨296, "DU/1995/702"⟩, ⟨297, "DU/2026/1098"⟩, ⟨299, "DU/1997/934"⟩, ⟨310, "DU/1997/926"⟩, ⟨319, "DU/1997/938"⟩, ⟨319, "DU/2026/1098"⟩, ⟨320, "DU/1998/930"⟩, ⟨323, "DU/2004/1546"⟩, ⟨323, "DU/2026/1098"⟩, ⟨324, "DU/2005/1538"⟩, ⟨325, "DU/2006/1119"⟩, ⟨327, "DU/2017/819"⟩, ⟨327, "DU/2026/1098"⟩, ⟨328, "DU/2017/819"⟩, ⟨328, "DU/2026/1098"⟩, ⟨329, "DU/2015/1348"⟩, ⟨329, "DU/1997/934"⟩, ⟨329, "DU/2004/1207"⟩, ⟨329, "DU/2004/1205"⟩, ⟨329, "DU/2008/1507"⟩, ⟨329, "DU/2018/2215"⟩, ⟨329, "DU/2026/1098"⟩, ⟨330, "DU/2016/1947"⟩, ⟨340, "DU/1991/350"⟩, ⟨340, "DU/1997/926"⟩, ⟨340, "DU/2004/1546"⟩, ⟨340, "DU/2015/1348"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2026_1098

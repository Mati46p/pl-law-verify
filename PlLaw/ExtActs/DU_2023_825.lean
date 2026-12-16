import PlLaw.Ext

/-! DU/2023/825: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_825
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/600" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/226" => .obowiazujacy
  | "DU/2015/1348" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2015/238" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | "DU/2017/1909" => .obowiazujacy
  | "DU/2017/2203" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2023/326" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2004/1546"⟩, ⟨61, "DU/2015/238"⟩, ⟨68, "DU/2016/996"⟩, ⟨108, "DU/1994/600"⟩, ⟨113, "DU/1997/769"⟩, ⟨122, "DU/1997/939"⟩, ⟨132, "DU/2000/1037"⟩, ⟨135, "DU/2003/535"⟩, ⟨145, "DU/2005/1538"⟩, ⟨149, "DU/2015/238"⟩, ⟨161, "DU/2005/1539"⟩, ⟨162, "DU/2006/1119"⟩, ⟨170, "DU/2010/226"⟩, ⟨205, "DU/2015/1348"⟩, ⟨206, "DU/2015/1844"⟩, ⟨210, "DU/2017/1909"⟩, ⟨213, "DU/2017/2203"⟩, ⟨216, "DU/2019/2019"⟩, ⟨220, "DU/2023/326"⟩, ⟨238, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_825

import PlLaw.Ext

/-! DU/2019/2217: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_2217
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1997/940" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2003/594" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2005/1537" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2015/238" => .obowiazujacy
  | "DU/2015/978" => .obowiazujacy
  | "DU/2016/1202" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2017/819" => .obowiazujacy
  | "DU/2018/1130" => .obowiazujacy
  | "DU/2018/2243" => .obowiazujacy
  | "DU/2019/1655" => .obowiazujacy
  | "DU/2019/875" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2005/1539"⟩, ⟨187, "DU/1964/296"⟩, ⟨188, "DU/1992/86"⟩, ⟨189, "DU/1994/627"⟩, ⟨194, "DU/1997/934"⟩, ⟨198, "DU/1997/940"⟩, ⟨199, "DU/1997/939"⟩, ⟨201, "DU/2005/1539"⟩, ⟨208, "DU/2000/1037"⟩, ⟨229, "DU/2003/535"⟩, ⟨230, "DU/2003/594"⟩, ⟨231, "DU/2004/1546"⟩, ⟨233, "DU/2019/875"⟩, ⟨323, "DU/2005/1537"⟩, ⟨333, "DU/2005/1538"⟩, ⟨441, "DU/2006/1119"⟩, ⟨446, "DU/2015/238"⟩, ⟨462, "DU/2015/978"⟩, ⟨463, "DU/2015/1844"⟩, ⟨480, "DU/2016/1202"⟩, ⟨481, "DU/2016/996"⟩, ⟨489, "DU/2017/819"⟩, ⟨493, "DU/2017/1089"⟩, ⟨494, "DU/2018/1130"⟩, ⟨495, "DU/2018/2243"⟩, ⟨496, "DU/2019/1655"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_2217

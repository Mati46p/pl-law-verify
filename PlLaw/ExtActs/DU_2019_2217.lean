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
  | "DU/2001/508" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2003/594" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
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
  | "DU/2018/2243" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | "DU/2019/1655" => .obowiazujacy
  | "DU/2019/875" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2005/1539"⟩, ⟨7, "DU/1964/296"⟩, ⟨7, "DU/1997/934"⟩, ⟨9, "DU/1997/939"⟩, ⟨9, "DU/2004/1546"⟩, ⟨9, "DU/2005/1537"⟩, ⟨9, "DU/2015/238"⟩, ⟨9, "DU/2016/996"⟩, ⟨9, "DU/2017/1089"⟩, ⟨9, "DU/2000/1037"⟩, ⟨97, "DU/2003/873"⟩, ⟨192, "DU/1964/296"⟩, ⟨192, "DU/2005/1539"⟩, ⟨192, "DU/2005/1538"⟩, ⟨193, "DU/1992/86"⟩, ⟨194, "DU/1994/627"⟩, ⟨199, "DU/1997/934"⟩, ⟨203, "DU/1997/940"⟩, ⟨204, "DU/1997/939"⟩, ⟨205, "DU/2005/1539"⟩, ⟨206, "DU/2005/1539"⟩, ⟨213, "DU/2000/1037"⟩, ⟨217, "DU/2005/1539"⟩, ⟨220, "DU/2005/1538"⟩, ⟨234, "DU/2003/535"⟩, ⟨235, "DU/2003/594"⟩, ⟨236, "DU/2004/1546"⟩, ⟨238, "DU/2019/875"⟩, ⟨325, "DU/2005/1537"⟩, ⟨334, "DU/1997/939"⟩, ⟨335, "DU/2005/1538"⟩, ⟨366, "DU/2018/723"⟩, ⟨374, "DU/2001/508"⟩, ⟨374, "DU/2003/535"⟩, ⟨374, "DU/2006/1119"⟩, ⟨412, "DU/1997/939"⟩, ⟨421, "DU/2001/508"⟩, ⟨421, "DU/2006/1119"⟩, ⟨425, "DU/2001/508"⟩, ⟨425, "DU/2006/1119"⟩, ⟨440, "DU/2006/1119"⟩, ⟨445, "DU/2015/238"⟩, ⟨461, "DU/2015/978"⟩, ⟨462, "DU/2015/1844"⟩, ⟨463, "DU/2005/1538"⟩, ⟨464, "DU/2005/1539"⟩, ⟨479, "DU/2016/1202"⟩, ⟨480, "DU/2016/996"⟩, ⟨484, "DU/2005/1539"⟩, ⟨488, "DU/2017/819"⟩, ⟨492, "DU/2017/1089"⟩, ⟨494, "DU/2018/2243"⟩, ⟨495, "DU/2019/1655"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_2217

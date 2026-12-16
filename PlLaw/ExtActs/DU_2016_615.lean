import PlLaw.Ext

/-! DU/2016/615: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_615
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1920/178" => .obowiazujacy
  | "DU/1983/207" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1995/18" => .uchylony
  | "DU/1995/654" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/685" => .uchylony
  | "DU/1998/887" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1216" => .uchylony
  | "DU/2000/948" => .obowiazujacy
  | "DU/2001/1351" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2002/1922" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2003/594" => .obowiazujacy
  | "DU/2004/1205" => .obowiazujacy
  | "DU/2004/1207" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2004/1807" => .uchylony
  | "DU/2004/535" => .obowiazujacy
  | "DU/2004/871" => .obowiazujacy
  | "DU/2005/1537" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2005/491" => .uchylony
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2006/61" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2008/1459" => .obowiazujacy
  | "DU/2008/1656" => .obowiazujacy
  | "DU/2009/308" => .obowiazujacy
  | "DU/2009/649" => .uchylony
  | "DU/2012/855" => .obowiazujacy
  | "DU/2014/827" => .obowiazujacy
  | "DU/2015/1311" => .obowiazujacy
  | "DU/2015/1348" => .obowiazujacy
  | "DU/2015/1513" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2015/978" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2004/1546"⟩, ⟨382, "DU/1920/178"⟩, ⟨383, "DU/1983/207"⟩, ⟨384, "DU/1990/462"⟩, ⟨385, "DU/1991/350"⟩, ⟨388, "DU/1992/86"⟩, ⟨393, "DU/1994/591"⟩, ⟨406, "DU/1994/627"⟩, ⟨410, "DU/1995/654"⟩, ⟨413, "DU/1997/934"⟩, ⟨414, "DU/1997/926"⟩, ⟨415, "DU/1997/939"⟩, ⟨420, "DU/2015/1513"⟩, ⟨423, "DU/2015/1348"⟩, ⟨426, "DU/1998/887"⟩, ⟨429, "DU/2000/948"⟩, ⟨433, "DU/2000/1037"⟩, ⟨437, "DU/2001/1351"⟩, ⟨438, "DU/2002/1204"⟩, ⟨439, "DU/2002/1922"⟩, ⟨440, "DU/2003/535"⟩, ⟨441, "DU/2003/594"⟩, ⟨444, "DU/2004/535"⟩, ⟨447, "DU/2004/871"⟩, ⟨450, "DU/2004/1205"⟩, ⟨451, "DU/2004/1207"⟩, ⟨465, "DU/2005/1537"⟩, ⟨484, "DU/2005/1538"⟩, ⟨509, "DU/2015/1348"⟩, ⟨515, "DU/2005/1539"⟩, ⟨643, "DU/2006/61"⟩, ⟨646, "DU/2006/708"⟩, ⟨647, "DU/2006/1119"⟩, ⟨657, "DU/2008/1459"⟩, ⟨658, "DU/2008/1656"⟩, ⟨659, "DU/2009/308"⟩, ⟨661, "DU/2012/855"⟩, ⟨667, "DU/2014/827"⟩, ⟨670, "DU/2015/978"⟩, ⟨671, "DU/2015/1311"⟩, ⟨672, "DU/2015/1348"⟩, ⟨677, "DU/2015/1844"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨407, "DU/1995/18"⟩, ⟨425, "DU/1998/685"⟩, ⟨434, "DU/2000/1216"⟩, ⟨454, "DU/2004/1807"⟩, ⟨455, "DU/2005/491"⟩, ⟨660, "DU/2009/649"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_615

import PlLaw.Ext

/-! DU/2015/396: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_396
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1966/151" => .obowiazujacy
  | "DU/1971/114" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2000/580" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2002/1661" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2007/1366" => .uchylony
  | "DU/2007/1378" => .obowiazujacy
  | "DU/2008/1027" => .uchylony
  | "DU/2010/530" => .obowiazujacy
  | "DU/2010/960" => .uchylony
  | "DU/2011/887" => .obowiazujacy
  | "DU/2012/1228" => .uchylony
  | "DU/2012/1514" => .obowiazujacy
  | "DU/2012/654" => .uchylony
  | "DU/2013/1247" => .obowiazujacy
  | "DU/2013/186" => .uchylony
  | "DU/2013/395" => .uchylony
  | "DU/2013/482" => .uchylony
  | "DU/2014/1015" => .uchylony
  | "DU/2014/1188" => .obowiazujacy
  | "DU/2014/1417" => .uchylony
  | "DU/2014/1619" => .uchylony
  | "DU/2014/24" => .obowiazujacy
  | "DU/2015/332" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/553"⟩, ⟨125, "DU/1966/151"⟩, ⟨129, "DU/1971/114"⟩, ⟨132, "DU/1997/557"⟩, ⟨276, "DU/1997/555"⟩, ⟨343, "DU/1999/930"⟩, ⟨353, "DU/2012/1514"⟩, ⟨353, "DU/2014/1690"⟩, ⟨353, "DU/2000/580"⟩, ⟨374, "DU/2001/1148"⟩, ⟨380, "DU/2002/1661"⟩, ⟨381, "DU/2004/2135"⟩, ⟨382, "DU/2014/1188"⟩, ⟨382, "DU/2010/530"⟩, ⟨393, "DU/2013/1247"⟩, ⟨445, "DU/2014/24"⟩, ⟨497, "DU/2007/1378"⟩, ⟨497, "DU/2011/887"⟩, ⟨498, "DU/2007/1378"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨125, "DU/2014/1619"⟩, ⟨129, "DU/2013/482"⟩, ⟨343, "DU/2013/186"⟩, ⟨353, "DU/2012/654"⟩, ⟨374, "DU/2013/395"⟩, ⟨380, "DU/2014/1417"⟩, ⟨381, "DU/2008/1027"⟩, ⟨382, "DU/2014/1015"⟩, ⟨447, "DU/2010/960"⟩, ⟨447, "DU/2007/1366"⟩, ⟨455, "DU/2007/1366"⟩, ⟨497, "DU/2012/1228"⟩, ⟨497, "DU/2015/332"⟩, ⟨506, "DU/2010/960"⟩, ⟨506, "DU/2007/1366"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_396

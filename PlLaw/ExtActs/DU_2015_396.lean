import PlLaw.Ext

/-! DU/2015/396: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_396
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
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
  | "DU/2010/530" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2013/1247" => .obowiazujacy
  | "DU/2014/24" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/553"⟩, ⟨130, "DU/1966/151"⟩, ⟨133, "DU/2010/530"⟩, ⟨134, "DU/1971/114"⟩, ⟨137, "DU/1997/557"⟩, ⟨149, "DU/2010/530"⟩, ⟨157, "DU/1964/296"⟩, ⟨284, "DU/1997/555"⟩, ⟨351, "DU/1999/930"⟩, ⟨361, "DU/2000/580"⟩, ⟨388, "DU/2001/1148"⟩, ⟨394, "DU/2002/1661"⟩, ⟨394, "DU/1999/930"⟩, ⟨395, "DU/2004/2135"⟩, ⟨396, "DU/2010/530"⟩, ⟨397, "DU/1964/93"⟩, ⟨397, "DU/2007/1378"⟩, ⟨397, "DU/2011/887"⟩, ⟨402, "DU/2007/1378"⟩, ⟨407, "DU/2013/1247"⟩, ⟨447, "DU/2014/24"⟩, ⟨488, "DU/2007/1378"⟩, ⟨488, "DU/2011/887"⟩, ⟨489, "DU/2007/1378"⟩, ⟨500, "DU/1966/151"⟩, ⟨500, "DU/1999/930"⟩, ⟨500, "DU/2002/1661"⟩, ⟨500, "DU/2010/530"⟩, ⟨500, "DU/2014/24"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨449, "DU/2007/1366"⟩, ⟨457, "DU/2007/1366"⟩, ⟨497, "DU/2007/1366"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_396

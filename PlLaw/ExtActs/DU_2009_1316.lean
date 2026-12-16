import PlLaw.Ext

/-! DU/2009/1316: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_1316
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1995/420" => .uchylony
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2001/1351" => .obowiazujacy
  | "DU/2001/470" => .obowiazujacy
  | "DU/2003/1151" => .uchylony
  | "DU/2003/535" => .obowiazujacy
  | "DU/2004/1205" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2005/1537" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2005/1538"⟩, ⟨10, "DU/2004/1546"⟩, ⟨310, "DU/1997/553"⟩, ⟨381, "DU/1992/86"⟩, ⟨384, "DU/2005/1538"⟩, ⟨386, "DU/1997/348"⟩, ⟨392, "DU/2005/1538"⟩, ⟨394, "DU/1997/934"⟩, ⟨398, "DU/1997/939"⟩, ⟨402, "DU/2005/1538"⟩, ⟨412, "DU/2005/1538"⟩, ⟨471, "DU/2005/1538"⟩, ⟨472, "DU/2005/1538"⟩, ⟨473, "DU/2001/470"⟩, ⟨474, "DU/2001/1351"⟩, ⟨482, "DU/2003/535"⟩, ⟨482, "DU/2005/1538"⟩, ⟨492, "DU/2004/1205"⟩, ⟨493, "DU/2005/1537"⟩, ⟨499, "DU/1964/93"⟩, ⟨510, "DU/2006/1119"⟩, ⟨515, "DU/2005/1539"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨383, "DU/1995/420"⟩, ⟨488, "DU/2003/1151"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_1316

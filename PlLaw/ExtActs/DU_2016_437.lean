import PlLaw.Ext

/-! DU/2016/437: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_437
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1982/84" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/442" => .uchylony
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1997/883" => .uchylony
  | "DU/1999/930" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2002/1661" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2005/1485" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/709" => .obowiazujacy
  | "DU/2013/1247" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/555"⟩, ⟨206, "DU/1964/296"⟩, ⟨207, "DU/1982/84"⟩, ⟨208, "DU/1990/179"⟩, ⟨209, "DU/1990/462"⟩, ⟨211, "DU/1997/553"⟩, ⟨241, "DU/1997/557"⟩, ⟨253, "DU/1999/930"⟩, ⟨261, "DU/2001/1070"⟩, ⟨267, "DU/2001/1148"⟩, ⟨273, "DU/2001/1353"⟩, ⟨274, "DU/2002/676"⟩, ⟨275, "DU/2002/1661"⟩, ⟨276, "DU/2005/1398"⟩, ⟨277, "DU/2005/1485"⟩, ⟨278, "DU/2006/709"⟩, ⟨279, "DU/2006/708"⟩, ⟨280, "DU/2013/1247"⟩, ⟨293, "DU/1964/296"⟩, ⟨293, "DU/2001/1070"⟩, ⟨293, "DU/2002/676"⟩, ⟨293, "DU/2005/1398"⟩, ⟨293, "DU/2006/708"⟩, ⟨293, "DU/1999/930"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨210, "DU/1991/442"⟩, ⟨266, "DU/1997/883"⟩, ⟨293, "DU/1991/442"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_437

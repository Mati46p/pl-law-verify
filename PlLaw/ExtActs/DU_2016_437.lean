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
def okRefs : List ExtRef := [⟨0, "DU/1997/555"⟩, ⟨204, "DU/1964/296"⟩, ⟨205, "DU/1982/84"⟩, ⟨206, "DU/1990/179"⟩, ⟨207, "DU/1990/462"⟩, ⟨209, "DU/1997/553"⟩, ⟨239, "DU/1997/557"⟩, ⟨251, "DU/1999/930"⟩, ⟨259, "DU/2001/1070"⟩, ⟨265, "DU/2001/1148"⟩, ⟨271, "DU/2001/1353"⟩, ⟨272, "DU/2002/676"⟩, ⟨273, "DU/2002/1661"⟩, ⟨274, "DU/2005/1398"⟩, ⟨275, "DU/2005/1485"⟩, ⟨276, "DU/2006/709"⟩, ⟨277, "DU/2006/708"⟩, ⟨278, "DU/2013/1247"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨208, "DU/1991/442"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_437

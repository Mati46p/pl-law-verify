import PlLaw.Ext

/-! DU/2022/2600: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_2600
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1971/114" => .obowiazujacy
  | "DU/1973/152" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1996/491" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2002/1661" => .obowiazujacy
  | "DU/2005/1485" => .obowiazujacy
  | "DU/2015/396" => .obowiazujacy
  | "DU/2016/862" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/5" => .obowiazujacy
  | "DU/2022/583" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/553"⟩, ⟨224, "DU/1964/296"⟩, ⟨225, "DU/1966/151"⟩, ⟨226, "DU/1971/114"⟩, ⟨237, "DU/1973/152"⟩, ⟨240, "DU/1990/179"⟩, ⟨241, "DU/1990/462"⟩, ⟨244, "DU/1996/491"⟩, ⟨245, "DU/1997/555"⟩, ⟨269, "DU/1999/930"⟩, ⟨279, "DU/1997/557"⟩, ⟨302, "DU/1997/554"⟩, ⟨303, "DU/1997/602"⟩, ⟨304, "DU/1999/930"⟩, ⟨307, "DU/2001/1353"⟩, ⟨308, "DU/2002/1661"⟩, ⟨309, "DU/2005/1485"⟩, ⟨313, "DU/2015/396"⟩, ⟨314, "DU/2016/862"⟩, ⟨315, "DU/2018/138"⟩, ⟨316, "DU/2018/5"⟩, ⟨317, "DU/2022/583"⟩, ⟨346, "DU/1964/296"⟩, ⟨346, "DU/1973/152"⟩, ⟨346, "DU/1997/555"⟩, ⟨346, "DU/1997/602"⟩, ⟨346, "DU/2002/1661"⟩, ⟨346, "DU/2016/862"⟩, ⟨346, "DU/2022/583"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_2600

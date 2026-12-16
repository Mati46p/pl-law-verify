import PlLaw.Ext

/-! DU/2022/1855: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_1855
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1996/55" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1997/777" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2005/1485" => .obowiazujacy
  | "DU/2010/523" => .obowiazujacy
  | "DU/2010/530" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/557"⟩, ⟨13, "DU/2010/618"⟩, ⟨223, "DU/1960/168"⟩, ⟨224, "DU/1964/296"⟩, ⟨225, "DU/1990/179"⟩, ⟨226, "DU/1990/462"⟩, ⟨229, "DU/1996/55"⟩, ⟨232, "DU/1997/553"⟩, ⟨240, "DU/1997/555"⟩, ⟨250, "DU/1997/777"⟩, ⟨253, "DU/2002/1270"⟩, ⟨254, "DU/2004/2135"⟩, ⟨255, "DU/2005/1485"⟩, ⟨256, "DU/2010/523"⟩, ⟨259, "DU/2010/530"⟩, ⟨306, "DU/1960/168"⟩, ⟨306, "DU/1996/55"⟩, ⟨306, "DU/1997/777"⟩, ⟨306, "DU/2005/1485"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_1855

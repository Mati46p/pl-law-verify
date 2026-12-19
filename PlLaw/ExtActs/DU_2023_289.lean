import PlLaw.Ext

/-! DU/2023/289: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_289
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1971/114" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1999/549" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2005/1493" => .obowiazujacy
  | "DU/2022/1700" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1964/296"⟩, ⟨18, "DU/1971/114"⟩, ⟨19, "DU/1990/179"⟩, ⟨64, "DU/1990/462"⟩, ⟨69, "DU/1997/553"⟩, ⟨74, "DU/1997/555"⟩, ⟨101, "DU/1999/549"⟩, ⟨101, "DU/1990/179"⟩, ⟨102, "DU/2001/1070"⟩, ⟨103, "DU/2001/1353"⟩, ⟨152, "DU/2005/1398"⟩, ⟨153, "DU/1964/296"⟩, ⟨155, "DU/2005/1493"⟩, ⟨162, "DU/2022/1700"⟩, ⟨172, "DU/1971/114"⟩, ⟨172, "DU/1997/555"⟩, ⟨172, "DU/2005/1398"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_289

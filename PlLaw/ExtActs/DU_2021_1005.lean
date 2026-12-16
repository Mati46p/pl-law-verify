import PlLaw.Ext

/-! DU/2021/1005: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_1005
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1966/151" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2016/1920" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2020/1087" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1994/627"⟩, ⟨4, "DU/2016/1920"⟩, ⟨10, "DU/1985/60"⟩, ⟨26, "DU/1966/151"⟩, ⟨31, "DU/1985/60"⟩, ⟨61, "DU/1994/627"⟩, ⟨66, "DU/1990/179"⟩, ⟨69, "DU/1997/926"⟩, ⟨69, "DU/1994/627"⟩, ⟨69, "DU/1985/60"⟩, ⟨70, "DU/2001/1148"⟩, ⟨71, "DU/2001/1371"⟩, ⟨73, "DU/1994/627"⟩, ⟨83, "DU/1994/627"⟩, ⟨85, "DU/2005/565"⟩, ⟨89, "DU/2016/1947"⟩, ⟨98, "DU/2020/1087"⟩, ⟨141, "DU/2019/2019"⟩, ⟨191, "DU/1966/151"⟩, ⟨191, "DU/2001/1148"⟩, ⟨191, "DU/2016/1947"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_1005

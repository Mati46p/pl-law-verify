import PlLaw.Ext

/-! DU/2021/1595: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_1595
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1985/60" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2020/2268" => .uchylony
  | "DU/2021/1005" => .obowiazujacy
  | "DU/2021/1376" => .uchylony
  | "DU/2021/1505" => .obowiazujacy
  | "DU/2021/328" => .uchylony
  | "DU/2021/355" => .obowiazujacy
  | "DU/2021/457" => .uchylony
  | "DU/2021/605" => .uchylony
  | "DU/2021/680" => .obowiazujacy
  | "DU/2021/802" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2004/1546"⟩, ⟨65, "DU/1985/60"⟩, ⟨68, "DU/2021/802"⟩, ⟨68, "DU/2021/1005"⟩, ⟨68, "DU/1994/627"⟩, ⟨71, "DU/2021/1005"⟩, ⟨71, "DU/2001/1148"⟩, ⟨72, "DU/2021/355"⟩, ⟨72, "DU/2021/680"⟩, ⟨72, "DU/2021/1505"⟩, ⟨72, "DU/2005/1538"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/605"⟩, ⟨65, "DU/2021/1376"⟩, ⟨68, "DU/2020/2268"⟩, ⟨71, "DU/2021/457"⟩, ⟨72, "DU/2021/328"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_1595

import PlLaw.Ext

/-! DU/2026/1604: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2026_1604
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/627" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2003/594" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2006/61" => .obowiazujacy
  | "DU/2010/226" => .obowiazujacy
  | "DU/2019/823" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2022/1967" => .obowiazujacy
  | "DU/2022/583" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/484"⟩, ⟨5, "DU/1994/627"⟩, ⟨5, "DU/2001/627"⟩, ⟨5, "DU/2010/226"⟩, ⟨5, "DU/2020/374"⟩, ⟨5, "DU/2020/568"⟩, ⟨5, "DU/2022/583"⟩, ⟨51, "DU/1994/627"⟩, ⟨56, "DU/1996/561"⟩, ⟨57, "DU/1997/939"⟩, ⟨59, "DU/2001/627"⟩, ⟨60, "DU/2003/594"⟩, ⟨63, "DU/2003/789"⟩, ⟨64, "DU/2006/61"⟩, ⟨65, "DU/2010/226"⟩, ⟨67, "DU/2019/823"⟩, ⟨70, "DU/2020/374"⟩, ⟨71, "DU/2020/568"⟩, ⟨75, "DU/2022/583"⟩, ⟨80, "DU/2022/1967"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2026_1604

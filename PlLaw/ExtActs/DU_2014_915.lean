import PlLaw.Ext

/-! DU/2014/915: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2014_915
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/926" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1050" => .uchylony
  | "DU/2013/385" => .uchylony
  | "DU/2014/915" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/178" => .uchylony
  | "DU/2021/162" => .uchylony
  | "DU/2021/2105" => .obowiazujacy
  | "DU/2022/1570" => .obowiazujacy
  | "DU/2022/24" => .obowiazujacy
  | "DU/2022/2581" => .obowiazujacy
  | "DU/2022/2651" => .uchylony
  | "DU/2022/2707" => .obowiazujacy
  | "DU/2022/974" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2022/2581"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2014/915"⟩, ⟨1, "DU/2022/2581"⟩, ⟨8, "DU/2021/2105"⟩, ⟨8, "DU/2022/24"⟩, ⟨8, "DU/2022/974"⟩, ⟨8, "DU/2022/1570"⟩, ⟨8, "DU/2018/646"⟩, ⟨35, "DU/2022/2707"⟩, ⟨35, "DU/1997/926"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/178"⟩, ⟨8, "DU/2021/162"⟩, ⟨35, "DU/2022/2651"⟩, ⟨46, "DU/2013/385"⟩, ⟨46, "DU/2001/1050"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2014_915

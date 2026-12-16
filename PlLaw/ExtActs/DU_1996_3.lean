import PlLaw.Ext

/-! DU/1996/3: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1996_3
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/210" => .obowiazujacy
  | "DU/1995/713" => .obowiazujacy
  | "DU/1996/3" => .obowiazujacy
  | "DU/1998/1014" => .uchylony
  | "DU/2000/718" => .obowiazujacy
  | "DU/2003/148" => .uchylony
  | "DU/2018/1027" => .uchylony
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/1683" => .uchylony
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2021/1579" => .obowiazujacy
  | "DU/2021/1718" => .obowiazujacy
  | "DU/2021/648" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2021/1579"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/1996/3"⟩, ⟨1, "DU/2021/1579"⟩, ⟨40, "DU/2020/2320"⟩, ⟨40, "DU/2021/1718"⟩, ⟨40, "DU/2021/2112"⟩, ⟨40, "DU/1995/713"⟩, ⟨265, "DU/1982/210"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2018/1027"⟩, ⟨40, "DU/2020/1683"⟩, ⟨265, "DU/2021/648"⟩, ⟨356, "DU/2003/148"⟩, ⟨356, "DU/1998/1014"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1996_3

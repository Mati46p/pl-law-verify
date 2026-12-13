import PlLaw.Ext

/-! DU/2020/2361: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_2361
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1996/622" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2019/1403" => .obowiazujacy
  | "DU/2019/1579" => .obowiazujacy
  | "DU/2020/1439" => .uchylony
  | "DU/2020/1842" => .uchylony
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2020/695" => .obowiazujacy
  | "DU/2020/797" => .uchylony
  | "DU/2020/875" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2020/2320"⟩, ⟨0, "DU/1996/622"⟩, ⟨28, "DU/2020/875"⟩, ⟨28, "DU/2013/21"⟩, ⟨31, "DU/2019/1403"⟩, ⟨34, "DU/2019/1579"⟩, ⟨34, "DU/2020/568"⟩, ⟨34, "DU/2020/695"⟩, ⟨34, "DU/2020/875"⟩, ⟨35, "DU/2020/374"⟩, ⟨36, "DU/2019/1579"⟩, ⟨36, "DU/2020/568"⟩, ⟨36, "DU/2020/695"⟩, ⟨36, "DU/2020/875"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/1439"⟩, ⟨28, "DU/2020/797"⟩, ⟨35, "DU/2020/1842"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_2361

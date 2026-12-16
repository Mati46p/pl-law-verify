import PlLaw.Ext

/-! DU/2022/1715: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_1715
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2021/2328" => .obowiazujacy
  | "DU/2022/1715" => .obowiazujacy
  | "DU/2022/684" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/2002/1204"⟩, ⟨6, "DU/2012/1529"⟩, ⟨23, "DU/2002/1112"⟩, ⟨25, "DU/2012/1529"⟩, ⟨81, "DU/2018/646"⟩, ⟨108, "DU/1960/168"⟩, ⟨129, "DU/2018/646"⟩, ⟨241, "DU/1960/168"⟩, ⟨328, "DU/2001/1198"⟩, ⟨356, "DU/2018/646"⟩, ⟨383, "DU/2009/1240"⟩, ⟨396, "DU/2002/1112"⟩, ⟨399, "DU/2022/1715"⟩, ⟨400, "DU/2022/1715"⟩, ⟨405, "DU/2022/1715"⟩, ⟨410, "DU/2021/2328"⟩, ⟨411, "DU/2022/684"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_1715

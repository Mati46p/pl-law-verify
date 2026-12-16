import PlLaw.Ext

/-! DU/2018/957: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_957
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/602" => .obowiazujacy
  | "DU/2011/151" => .obowiazujacy
  | "DU/2013/1446" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2015/1273" => .obowiazujacy
  | "DU/2015/541" => .obowiazujacy
  | "DU/2018/79" => .obowiazujacy
  | "DU/2018/957" => .obowiazujacy
  | "DU/2021/2328" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/602"⟩, ⟨27, "DU/2011/151"⟩, ⟨42, "DU/2018/957"⟩, ⟨42, "DU/1997/602"⟩, ⟨47, "DU/2013/1446"⟩, ⟨48, "DU/2015/541"⟩, ⟨53, "DU/2015/1273"⟩, ⟨61, "DU/2013/21"⟩, ⟨127, "DU/2018/79"⟩, ⟨246, "DU/2021/2328"⟩, ⟨252, "DU/2023/1234"⟩, ⟨257, "DU/2011/151"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_957

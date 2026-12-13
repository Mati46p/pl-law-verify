import PlLaw.Ext

/-! DU/2021/868: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_868
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2009/100" => .obowiazujacy
  | "DU/2016/831" => .obowiazujacy
  | "DU/2020/1219" => .uchylony
  | "DU/2020/1378" => .obowiazujacy
  | "DU/2020/1426" => .uchylony
  | "DU/2020/1565" => .obowiazujacy
  | "DU/2020/2127" => .obowiazujacy
  | "DU/2020/2275" => .obowiazujacy
  | "DU/2020/2338" => .obowiazujacy
  | "DU/2020/711" => .uchylony
  | "DU/2021/468" => .uchylony
  | "DU/2021/716" => .uchylony
  | "DU/2021/802" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/831"⟩, ⟨60, "DU/1991/350"⟩, ⟨61, "DU/1997/348"⟩, ⟨71, "DU/2020/1378"⟩, ⟨71, "DU/2020/1565"⟩, ⟨71, "DU/2020/2127"⟩, ⟨71, "DU/2020/2338"⟩, ⟨71, "DU/2021/802"⟩, ⟨71, "DU/2001/627"⟩, ⟨72, "DU/2020/2275"⟩, ⟨72, "DU/2009/100"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/468"⟩, ⟨60, "DU/2020/1426"⟩, ⟨61, "DU/2021/716"⟩, ⟨71, "DU/2020/1219"⟩, ⟨72, "DU/2020/711"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_868

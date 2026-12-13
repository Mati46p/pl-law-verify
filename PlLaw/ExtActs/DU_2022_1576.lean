import PlLaw.Ext

/-! DU/2022/1576: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_1576
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2001/627" => .obowiazujacy
  | "DU/2006/1200" => .obowiazujacy
  | "DU/2012/460" => .obowiazujacy
  | "DU/2014/1101" => .obowiazujacy
  | "DU/2019/51" => .obowiazujacy
  | "DU/2020/2127" => .obowiazujacy
  | "DU/2021/1973" => .uchylony
  | "DU/2021/2127" => .obowiazujacy
  | "DU/2021/2269" => .obowiazujacy
  | "DU/2022/1079" => .obowiazujacy
  | "DU/2022/1260" => .obowiazujacy
  | "DU/2022/1315" => .uchylony
  | "DU/2022/1504" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2021/2127"⟩, ⟨0, "DU/2021/2269"⟩, ⟨0, "DU/2022/1079"⟩, ⟨0, "DU/2022/1260"⟩, ⟨0, "DU/2022/1504"⟩, ⟨0, "DU/2001/627"⟩, ⟨17, "DU/2006/1200"⟩, ⟨31, "DU/2012/460"⟩, ⟨32, "DU/2014/1101"⟩, ⟨34, "DU/2019/51"⟩, ⟨34, "DU/2020/2127"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/1973"⟩, ⟨17, "DU/2022/1315"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_1576

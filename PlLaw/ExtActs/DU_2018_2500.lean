import PlLaw.Ext

/-! DU/2018/2500: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_2500
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/95" => .obowiazujacy
  | "DU/1992/428" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2016/561" => .uchylony
  | "DU/2017/2077" => .uchylony
  | "DU/2018/1000" => .obowiazujacy
  | "DU/2018/1349" => .obowiazujacy
  | "DU/2018/1432" => .obowiazujacy
  | "DU/2018/2193" => .obowiazujacy
  | "DU/2018/913" => .uchylony
  | "DU/2018/994" => .uchylony
  | "DU/2018/995" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2009/1240"⟩, ⟨29, "DU/2018/1000"⟩, ⟨29, "DU/2018/1349"⟩, ⟨29, "DU/2018/1432"⟩, ⟨29, "DU/1990/95"⟩, ⟨30, "DU/1992/428"⟩, ⟨31, "DU/2018/1000"⟩, ⟨31, "DU/2018/1432"⟩, ⟨31, "DU/1998/576"⟩, ⟨32, "DU/2018/1000"⟩, ⟨32, "DU/2018/1349"⟩, ⟨32, "DU/2018/1432"⟩, ⟨32, "DU/1998/578"⟩, ⟨33, "DU/2018/2193"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/2077"⟩, ⟨29, "DU/2018/994"⟩, ⟨30, "DU/2016/561"⟩, ⟨31, "DU/2018/913"⟩, ⟨32, "DU/2018/995"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_2500

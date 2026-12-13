import PlLaw.Ext

/-! DU/2021/72: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_72
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/926" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2018/1697" => .obowiazujacy
  | "DU/2018/2511" => .obowiazujacy
  | "DU/2019/1520" => .obowiazujacy
  | "DU/2019/2496" => .obowiazujacy
  | "DU/2020/1325" => .uchylony
  | "DU/2020/1423" => .obowiazujacy
  | "DU/2020/1546" => .uchylony
  | "DU/2020/1565" => .obowiazujacy
  | "DU/2020/1747" => .obowiazujacy
  | "DU/2020/2023" => .obowiazujacy
  | "DU/2020/2122" => .obowiazujacy
  | "DU/2020/2123" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2020/2369" => .obowiazujacy
  | "DU/2020/2419" => .obowiazujacy
  | "DU/2020/722" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2020/1747"⟩, ⟨0, "DU/2020/2320"⟩, ⟨0, "DU/2020/2419"⟩, ⟨0, "DU/2009/11"⟩, ⟨131, "DU/2020/1423"⟩, ⟨131, "DU/2020/2122"⟩, ⟨131, "DU/2020/2123"⟩, ⟨131, "DU/2020/2320"⟩, ⟨131, "DU/1997/926"⟩, ⟨132, "DU/2020/1565"⟩, ⟨132, "DU/2020/2023"⟩, ⟨132, "DU/2020/2369"⟩, ⟨132, "DU/2006/1635"⟩, ⟨135, "DU/2018/1697"⟩, ⟨135, "DU/2018/2511"⟩, ⟨135, "DU/2019/1520"⟩, ⟨135, "DU/2019/2496"⟩, ⟨138, "DU/2020/2320"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/722"⟩, ⟨131, "DU/2020/1325"⟩, ⟨132, "DU/2020/1546"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_72

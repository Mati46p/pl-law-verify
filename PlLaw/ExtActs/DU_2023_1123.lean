import PlLaw.Ext

/-! DU/2023/1123: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1123
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/602" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2003/1152" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2011/1367" => .obowiazujacy
  | "DU/2011/151" => .obowiazujacy
  | "DU/2018/957" => .obowiazujacy
  | "DU/2019/730" => .obowiazujacy
  | "DU/2020/1517" => .obowiazujacy
  | "DU/2021/1997" => .obowiazujacy
  | "DU/2021/2328" => .obowiazujacy
  | "DU/2022/1002" => .obowiazujacy
  | "DU/2022/1715" => .obowiazujacy
  | "DU/2022/2147" => .uchylony
  | "DU/2022/2201" => .uchylony
  | "DU/2022/2277" => .uchylony
  | "DU/2022/2640" => .obowiazujacy
  | "DU/2023/1047" => .uchylony
  | "DU/2023/1053" => .obowiazujacy
  | "DU/2023/1088" => .obowiazujacy
  | "DU/2023/57" => .uchylony
  | "DU/2023/622" => .uchylony
  | "DU/2023/760" => .obowiazujacy
  | "DU/2023/919" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2023/919"⟩, ⟨0, "DU/2023/1053"⟩, ⟨0, "DU/2023/1088"⟩, ⟨0, "DU/1997/602"⟩, ⟨43, "DU/2023/760"⟩, ⟨43, "DU/2023/919"⟩, ⟨43, "DU/2001/1371"⟩, ⟨76, "DU/2022/2640"⟩, ⟨76, "DU/2003/1152"⟩, ⟨77, "DU/2005/565"⟩, ⟨78, "DU/2011/151"⟩, ⟨115, "DU/2011/1367"⟩, ⟨121, "DU/2018/957"⟩, ⟨121, "DU/2019/730"⟩, ⟨121, "DU/2020/1517"⟩, ⟨121, "DU/2021/1997"⟩, ⟨121, "DU/2021/2328"⟩, ⟨121, "DU/2022/1002"⟩, ⟨122, "DU/2021/2328"⟩, ⟨122, "DU/2022/1002"⟩, ⟨122, "DU/2022/1715"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/1047"⟩, ⟨43, "DU/2022/2201"⟩, ⟨76, "DU/2022/2277"⟩, ⟨77, "DU/2023/57"⟩, ⟨78, "DU/2023/622"⟩, ⟨115, "DU/2022/2147"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1123

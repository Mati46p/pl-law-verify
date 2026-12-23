import PlLaw.Ext

/-! DU/2022/1260: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_1260
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2001/627" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2011/1060" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2018/317" => .obowiazujacy
  | "DU/2020/634" => .uchylony
  | "DU/2021/1093" => .obowiazujacy
  | "DU/2021/1873" => .obowiazujacy
  | "DU/2021/1973" => .uchylony
  | "DU/2021/2127" => .obowiazujacy
  | "DU/2021/2269" => .obowiazujacy
  | "DU/2021/2376" => .obowiazujacy
  | "DU/2021/610" => .uchylony
  | "DU/2022/1029" => .uchylony
  | "DU/2022/1079" => .obowiazujacy
  | "DU/2022/1083" => .uchylony
  | "DU/2022/467" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2021/2127"⟩, ⟨0, "DU/2021/2269"⟩, ⟨0, "DU/2022/1079"⟩, ⟨0, "DU/2001/627"⟩, ⟨10, "DU/2008/1227"⟩, ⟨13, "DU/2008/1227"⟩, ⟨24, "DU/2011/1060"⟩, ⟨25, "DU/2021/1093"⟩, ⟨25, "DU/2021/1873"⟩, ⟨25, "DU/2021/2376"⟩, ⟨25, "DU/2022/467"⟩, ⟨25, "DU/2015/478"⟩, ⟨28, "DU/2018/317"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/1973"⟩, ⟨13, "DU/2022/1029"⟩, ⟨24, "DU/2020/634"⟩, ⟨25, "DU/2021/610"⟩, ⟨28, "DU/2022/1083"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_1260

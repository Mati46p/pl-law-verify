import PlLaw.Ext

/-! DU/2021/1292: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_1292
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2011/696" => .obowiazujacy
  | "DU/2014/1138" => .obowiazujacy
  | "DU/2014/1491" => .obowiazujacy
  | "DU/2015/1916" => .obowiazujacy
  | "DU/2015/2198" => .obowiazujacy
  | "DU/2016/1355" => .obowiazujacy
  | "DU/2017/1200" => .obowiazujacy
  | "DU/2019/1096" => .obowiazujacy
  | "DU/2019/1905" => .obowiazujacy
  | "DU/2019/399" => .obowiazujacy
  | "DU/2019/999" => .obowiazujacy
  | "DU/2020/1493" => .obowiazujacy
  | "DU/2020/2401" => .obowiazujacy
  | "DU/2021/1285" => .uchylony
  | "DU/2021/183" => .uchylony
  | "DU/2021/523" => .uchylony
  | "DU/2021/666" => .uchylony
  | "DU/2021/694" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2004/2135"⟩, ⟨31, "DU/2011/657"⟩, ⟨34, "DU/2011/696"⟩, ⟨35, "DU/2021/694"⟩, ⟨35, "DU/2015/1916"⟩, ⟨38, "DU/2019/399"⟩, ⟨38, "DU/2019/999"⟩, ⟨38, "DU/2019/1096"⟩, ⟨38, "DU/2019/1905"⟩, ⟨38, "DU/2020/1493"⟩, ⟨38, "DU/2020/2401"⟩, ⟨50, "DU/2014/1138"⟩, ⟨50, "DU/2014/1491"⟩, ⟨50, "DU/2015/2198"⟩, ⟨50, "DU/2016/1355"⟩, ⟨50, "DU/2017/1200"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/1285"⟩, ⟨31, "DU/2021/666"⟩, ⟨34, "DU/2021/523"⟩, ⟨35, "DU/2021/183"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_1292

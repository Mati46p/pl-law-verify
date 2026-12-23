import PlLaw.Ext

/-! DU/2023/2005: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_2005
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/19" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/2003/1966" => .uchylony
  | "DU/2004/1800" => .uchylony
  | "DU/2011/1368" => .obowiazujacy
  | "DU/2011/814" => .obowiazujacy
  | "DU/2015/222" => .obowiazujacy
  | "DU/2016/64" => .obowiazujacy
  | "DU/2017/2203" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/1162" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2020/2400" => .uchylony
  | "DU/2021/464" => .obowiazujacy
  | "DU/2022/1116" => .obowiazujacy
  | "DU/2024/1572" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2017/59"⟩, ⟨62, "DU/1982/19"⟩, ⟨72, "DU/1991/425"⟩, ⟨107, "DU/2011/814"⟩, ⟨117, "DU/2011/1368"⟩, ⟨118, "DU/2015/222"⟩, ⟨119, "DU/2016/64"⟩, ⟨131, "DU/1991/425"⟩, ⟨133, "DU/1991/425"⟩, ⟨299, "DU/2017/2203"⟩, ⟨329, "DU/2018/1162"⟩, ⟨330, "DU/2018/1668"⟩, ⟨350, "DU/2021/464"⟩, ⟨351, "DU/2022/1116"⟩, ⟨427, "DU/2024/1572"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨103, "DU/2003/1966"⟩, ⟨106, "DU/2004/1800"⟩, ⟨354, "DU/2020/2400"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_2005

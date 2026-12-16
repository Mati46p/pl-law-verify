import PlLaw.Ext

/-! DU/2022/30: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_30
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/31" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/2003/1966" => .uchylony
  | "DU/2016/961" => .obowiazujacy
  | "DU/2018/1276" => .obowiazujacy
  | "DU/2019/1170" => .uchylony
  | "DU/2020/1336" => .obowiazujacy
  | "DU/2021/1558" => .obowiazujacy
  | "DU/2021/1672" => .uchylony
  | "DU/2021/1901" => .obowiazujacy
  | "DU/2021/1927" => .obowiazujacy
  | "DU/2021/2192" => .obowiazujacy
  | "DU/2021/2290" => .obowiazujacy
  | "DU/2021/2351" => .uchylony
  | "DU/2021/401" => .obowiazujacy
  | "DU/2021/724" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/2021/401"⟩, ⟨2, "DU/2021/1558"⟩, ⟨2, "DU/2021/2192"⟩, ⟨2, "DU/2021/2290"⟩, ⟨2, "DU/1991/31"⟩, ⟨3, "DU/2016/961"⟩, ⟨5, "DU/1994/414"⟩, ⟨5, "DU/2016/961"⟩, ⟨6, "DU/2018/1276"⟩, ⟨6, "DU/2020/1336"⟩, ⟨6, "DU/1994/414"⟩, ⟨6, "DU/2016/961"⟩, ⟨17, "DU/1994/414"⟩, ⟨19, "DU/2018/1276"⟩, ⟨27, "DU/1994/414"⟩, ⟨35, "DU/2021/1901"⟩, ⟨35, "DU/2021/1927"⟩, ⟨37, "DU/1994/414"⟩, ⟨38, "DU/1994/414"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨2, "DU/2019/1170"⟩, ⟨3, "DU/2021/724"⟩, ⟨5, "DU/2021/2351"⟩, ⟨35, "DU/2021/1672"⟩, ⟨35, "DU/2003/1966"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_30

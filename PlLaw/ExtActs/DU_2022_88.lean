import PlLaw.Ext

/-! DU/2022/88: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_88
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/414" => .obowiazujacy
  | "DU/2008/634" => .obowiazujacy
  | "DU/2015/1130" => .obowiazujacy
  | "DU/2015/349" => .obowiazujacy
  | "DU/2015/378" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2018/719" => .uchylony
  | "DU/2019/1167" => .uchylony
  | "DU/2019/1505" => .uchylony
  | "DU/2021/2137" => .uchylony
  | "DU/2021/2233" => .uchylony
  | "DU/2021/2351" => .uchylony
  | "DU/2021/2368" => .obowiazujacy
  | "DU/2022/24" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1994/414"⟩, ⟨1, "DU/2022/24"⟩, ⟨1, "DU/2008/634"⟩, ⟨2, "DU/2015/378"⟩, ⟨62, "DU/2015/349"⟩, ⟨94, "DU/2015/1130"⟩, ⟨121, "DU/2021/2368"⟩, ⟨121, "DU/2017/1566"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/2351"⟩, ⟨1, "DU/2019/1505"⟩, ⟨2, "DU/2019/1167"⟩, ⟨62, "DU/2021/2137"⟩, ⟨94, "DU/2018/719"⟩, ⟨121, "DU/2021/2233"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_88

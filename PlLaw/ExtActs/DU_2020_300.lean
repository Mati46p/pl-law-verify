import PlLaw.Ext

/-! DU/2020/300: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_300
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2004/76" => .obowiazujacy
  | "DU/2004/872" => .uchylony
  | "DU/2015/308" => .uchylony
  | "DU/2015/349" => .obowiazujacy
  | "DU/2017/1853" => .uchylony
  | "DU/2018/1312" => .uchylony
  | "DU/2018/311" => .obowiazujacy
  | "DU/2019/1149" => .uchylony
  | "DU/2019/1824" => .obowiazujacy
  | "DU/2019/201" => .obowiazujacy
  | "DU/2020/217" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2015/349"⟩, ⟨10, "DU/2019/1824"⟩, ⟨10, "DU/2004/76"⟩, ⟨13, "DU/2019/1824"⟩, ⟨19, "DU/2019/1824"⟩, ⟨22, "DU/2018/311"⟩, ⟨22, "DU/2019/201"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/217"⟩, ⟨10, "DU/2017/1853"⟩, ⟨13, "DU/2019/1149"⟩, ⟨13, "DU/2004/872"⟩, ⟨19, "DU/2018/1312"⟩, ⟨19, "DU/2015/308"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_300

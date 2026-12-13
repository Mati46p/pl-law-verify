import PlLaw.Ext

/-! DU/2022/1477: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_1477
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2007/905" => .obowiazujacy
  | "DU/2008/1459" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2018/2538" => .obowiazujacy
  | "DU/2019/1532" => .obowiazujacy
  | "DU/2020/2127" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2021/1491" => .obowiazujacy
  | "DU/2021/2052" => .obowiazujacy
  | "DU/2021/735" => .uchylony
  | "DU/2022/1137" => .obowiazujacy
  | "DU/2022/1301" => .obowiazujacy
  | "DU/2022/1312" => .uchylony
  | "DU/2022/143" => .uchylony
  | "DU/2022/202" => .obowiazujacy
  | "DU/2022/311" => .obowiazujacy
  | "DU/2022/931" => .uchylony
  | "DU/2022/974" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨4, "DU/2022/1137"⟩, ⟨4, "DU/2009/11"⟩, ⟨5, "DU/2008/1459"⟩, ⟨10, "DU/2022/311"⟩, ⟨10, "DU/2007/905"⟩, ⟨14, "DU/2022/974"⟩, ⟨14, "DU/2022/1137"⟩, ⟨14, "DU/2022/1301"⟩, ⟨14, "DU/2004/535"⟩, ⟨49, "DU/1997/553"⟩, ⟨67, "DU/2021/1491"⟩, ⟨67, "DU/2021/2052"⟩, ⟨67, "DU/2022/1301"⟩, ⟨67, "DU/2018/2538"⟩, ⟨67, "DU/1960/168"⟩, ⟨69, "DU/2004/535"⟩, ⟨70, "DU/2020/568"⟩, ⟨70, "DU/2018/2538"⟩, ⟨76, "DU/2018/2538"⟩, ⟨83, "DU/2019/1532"⟩, ⟨101, "DU/2022/202"⟩, ⟨124, "DU/2020/2127"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨4, "DU/2022/143"⟩, ⟨14, "DU/2022/931"⟩, ⟨67, "DU/2021/735"⟩, ⟨83, "DU/2022/1312"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_1477

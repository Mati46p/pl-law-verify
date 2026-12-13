import PlLaw.Ext

/-! DU/2022/1570: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_1570
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/27" => .obowiazujacy
  | "DU/2003/1590" => .uchylony
  | "DU/2004/145" => .uchylony
  | "DU/2004/287" => .obowiazujacy
  | "DU/2004/625" => .obowiazujacy
  | "DU/2004/872" => .uchylony
  | "DU/2006/1045" => .obowiazujacy
  | "DU/2006/1225" => .obowiazujacy
  | "DU/2006/127" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/1140" => .uchylony
  | "DU/2019/260" => .uchylony
  | "DU/2020/1421" => .uchylony
  | "DU/2020/1753" => .uchylony
  | "DU/2020/2021" => .uchylony
  | "DU/2021/1161" => .uchylony
  | "DU/2021/1542" => .uchylony
  | "DU/2021/162" => .uchylony
  | "DU/2021/1923" => .uchylony
  | "DU/2021/2105" => .obowiazujacy
  | "DU/2021/278" => .uchylony
  | "DU/2021/306" => .uchylony
  | "DU/2022/1301" => .obowiazujacy
  | "DU/2022/138" => .obowiazujacy
  | "DU/2022/24" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2022/764" => .obowiazujacy
  | "DU/2022/830" => .obowiazujacy
  | "DU/2022/91" => .obowiazujacy
  | "DU/2022/974" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2022/974"⟩, ⟨0, "DU/2004/287"⟩, ⟨86, "DU/1991/27"⟩, ⟨93, "DU/2004/625"⟩, ⟨163, "DU/2006/127"⟩, ⟨227, "DU/2006/1045"⟩, ⟨257, "DU/2022/24"⟩, ⟨257, "DU/2022/138"⟩, ⟨257, "DU/2006/1225"⟩, ⟨258, "DU/2022/91"⟩, ⟨258, "DU/2022/655"⟩, ⟨258, "DU/2022/764"⟩, ⟨258, "DU/2022/830"⟩, ⟨258, "DU/2022/1301"⟩, ⟨258, "DU/2006/1635"⟩, ⟨259, "DU/2021/2105"⟩, ⟨259, "DU/2022/24"⟩, ⟨259, "DU/2022/974"⟩, ⟨259, "DU/2018/646"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/306"⟩, ⟨86, "DU/2019/1140"⟩, ⟨93, "DU/2020/1421"⟩, ⟨160, "DU/2021/1542"⟩, ⟨160, "DU/2004/872"⟩, ⟨163, "DU/2020/1753"⟩, ⟨227, "DU/2021/278"⟩, ⟨257, "DU/2020/2021"⟩, ⟨258, "DU/2021/1923"⟩, ⟨259, "DU/2021/162"⟩, ⟨303, "DU/2019/260"⟩, ⟨303, "DU/2003/1590"⟩, ⟨304, "DU/2021/1161"⟩, ⟨304, "DU/2004/145"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_1570

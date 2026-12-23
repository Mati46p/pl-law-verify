import PlLaw.Ext

/-! DU/2023/2760: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_2760
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1966/151" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2018/2538" => .obowiazujacy
  | "DU/2019/1532" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2022/1" => .obowiazujacy
  | "DU/2022/1477" => .obowiazujacy
  | "DU/2022/1692" => .obowiazujacy
  | "DU/2022/1723" => .obowiazujacy
  | "DU/2022/1967" => .obowiazujacy
  | "DU/2022/202" => .obowiazujacy
  | "DU/2022/2127" => .obowiazujacy
  | "DU/2022/2243" => .obowiazujacy
  | "DU/2022/2647" => .uchylony
  | "DU/2022/2687" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2023/1393" => .uchylony
  | "DU/2023/1429" => .obowiazujacy
  | "DU/2023/1681" => .obowiazujacy
  | "DU/2023/1693" => .obowiazujacy
  | "DU/2023/1704" => .uchylony
  | "DU/2023/1772" => .uchylony
  | "DU/2023/1785" => .obowiazujacy
  | "DU/2023/1938" => .obowiazujacy
  | "DU/2023/2383" => .uchylony
  | "DU/2023/2505" => .uchylony
  | "DU/2023/295" => .obowiazujacy
  | "DU/2023/556" => .obowiazujacy
  | "DU/2023/759" => .uchylony
  | "DU/2023/901" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2023/1785"⟩, ⟨0, "DU/2022/2127"⟩, ⟨67, "DU/2020/568"⟩, ⟨76, "DU/2022/2243"⟩, ⟨124, "DU/2022/2687"⟩, ⟨124, "DU/2023/295"⟩, ⟨124, "DU/2023/556"⟩, ⟨124, "DU/2023/1234"⟩, ⟨124, "DU/2023/1785"⟩, ⟨191, "DU/2023/1693"⟩, ⟨191, "DU/2022/1967"⟩, ⟨231, "DU/1966/151"⟩, ⟨234, "DU/1991/350"⟩, ⟨241, "DU/1997/926"⟩, ⟨242, "DU/2023/1693"⟩, ⟨242, "DU/2023/1938"⟩, ⟨242, "DU/2004/593"⟩, ⟨243, "DU/2018/2538"⟩, ⟨264, "DU/2023/1681"⟩, ⟨264, "DU/2019/1532"⟩, ⟨265, "DU/2020/568"⟩, ⟨277, "DU/2022/1"⟩, ⟨291, "DU/2022/202"⟩, ⟨291, "DU/2022/1477"⟩, ⟨291, "DU/2022/1692"⟩, ⟨291, "DU/2022/1723"⟩, ⟨291, "DU/2022/2127"⟩, ⟨291, "DU/2022/2687"⟩, ⟨294, "DU/2023/1429"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/1704"⟩, ⟨191, "DU/2023/1772"⟩, ⟨231, "DU/2023/2505"⟩, ⟨234, "DU/2022/2647"⟩, ⟨241, "DU/2023/2383"⟩, ⟨242, "DU/2023/901"⟩, ⟨264, "DU/2023/1393"⟩, ⟨277, "DU/2023/759"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_2760

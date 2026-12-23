import PlLaw.Ext

/-! DU/2023/295: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_295
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/2007/905" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2022/1" => .obowiazujacy
  | "DU/2022/1250" => .obowiazujacy
  | "DU/2022/1385" => .uchylony
  | "DU/2022/1657" => .uchylony
  | "DU/2022/1692" => .obowiazujacy
  | "DU/2022/1723" => .obowiazujacy
  | "DU/2022/1726" => .obowiazujacy
  | "DU/2022/1967" => .obowiazujacy
  | "DU/2022/2127" => .obowiazujacy
  | "DU/2022/2185" => .obowiazujacy
  | "DU/2022/2236" => .obowiazujacy
  | "DU/2022/2243" => .obowiazujacy
  | "DU/2022/2280" => .obowiazujacy
  | "DU/2022/2370" => .obowiazujacy
  | "DU/2022/2625" => .uchylony
  | "DU/2022/2674" => .obowiazujacy
  | "DU/2022/2687" => .obowiazujacy
  | "DU/2022/2705" => .obowiazujacy
  | "DU/2022/2722" => .obowiazujacy
  | "DU/2022/2770" => .obowiazujacy
  | "DU/2022/311" => .obowiazujacy
  | "DU/2022/699" => .uchylony
  | "DU/2023/120" => .uchylony
  | "DU/2023/141" => .uchylony
  | "DU/2023/169" => .uchylony
  | "DU/2023/269" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2022/1967"⟩, ⟨0, "DU/2022/2127"⟩, ⟨0, "DU/2022/2185"⟩, ⟨0, "DU/2022/2236"⟩, ⟨0, "DU/2022/2243"⟩, ⟨0, "DU/2022/2687"⟩, ⟨57, "DU/1994/591"⟩, ⟨58, "DU/2022/1723"⟩, ⟨58, "DU/2022/2127"⟩, ⟨58, "DU/2022/2243"⟩, ⟨58, "DU/2022/2370"⟩, ⟨58, "DU/2022/2687"⟩, ⟨58, "DU/1997/348"⟩, ⟨69, "DU/2022/1250"⟩, ⟨69, "DU/2022/1726"⟩, ⟨69, "DU/2022/2127"⟩, ⟨69, "DU/2022/2722"⟩, ⟨69, "DU/2013/21"⟩, ⟨70, "DU/2022/2687"⟩, ⟨70, "DU/2017/1566"⟩, ⟨73, "DU/2020/568"⟩, ⟨74, "DU/2022/1"⟩, ⟨80, "DU/2022/1692"⟩, ⟨81, "DU/2022/2127"⟩, ⟨85, "DU/2022/2243"⟩, ⟨85, "DU/2022/2687"⟩, ⟨107, "DU/2022/2687"⟩, ⟨131, "DU/2022/311"⟩, ⟨131, "DU/2007/905"⟩, ⟨133, "DU/2022/2280"⟩, ⟨133, "DU/2022/2674"⟩, ⟨133, "DU/2022/2705"⟩, ⟨133, "DU/2022/2770"⟩, ⟨133, "DU/2008/1570"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨57, "DU/2023/120"⟩, ⟨58, "DU/2022/1385"⟩, ⟨69, "DU/2022/699"⟩, ⟨70, "DU/2022/2625"⟩, ⟨74, "DU/2023/169"⟩, ⟨80, "DU/2023/141"⟩, ⟨81, "DU/2023/269"⟩, ⟨133, "DU/2022/1657"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_295

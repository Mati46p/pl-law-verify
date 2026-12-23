import PlLaw.Ext

/-! DU/2022/2088: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_2088
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1966/151" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2006/1200" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/1532" => .obowiazujacy
  | "DU/2021/162" => .uchylony
  | "DU/2021/1973" => .uchylony
  | "DU/2021/2105" => .obowiazujacy
  | "DU/2021/743" => .uchylony
  | "DU/2022/1124" => .uchylony
  | "DU/2022/1301" => .obowiazujacy
  | "DU/2022/1312" => .uchylony
  | "DU/2022/1315" => .uchylony
  | "DU/2022/1477" => .obowiazujacy
  | "DU/2022/1570" => .obowiazujacy
  | "DU/2022/1576" => .obowiazujacy
  | "DU/2022/1692" => .obowiazujacy
  | "DU/2022/1967" => .obowiazujacy
  | "DU/2022/24" => .obowiazujacy
  | "DU/2022/479" => .uchylony
  | "DU/2022/807" => .obowiazujacy
  | "DU/2022/974" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨27, "DU/2021/2105"⟩, ⟨27, "DU/2022/24"⟩, ⟨27, "DU/2022/974"⟩, ⟨27, "DU/2022/1570"⟩, ⟨27, "DU/2018/646"⟩, ⟨47, "DU/2022/807"⟩, ⟨47, "DU/2004/1291"⟩, ⟨54, "DU/2022/1301"⟩, ⟨54, "DU/2022/1692"⟩, ⟨54, "DU/2022/1967"⟩, ⟨54, "DU/1966/151"⟩, ⟨56, "DU/2001/627"⟩, ⟨57, "DU/2022/1477"⟩, ⟨57, "DU/2019/1532"⟩, ⟨62, "DU/2022/1576"⟩, ⟨62, "DU/2022/1967"⟩, ⟨62, "DU/2001/627"⟩, ⟨62, "DU/2006/1200"⟩, ⟨66, "DU/2001/627"⟩, ⟨67, "DU/2001/627"⟩, ⟨68, "DU/2001/627"⟩, ⟨70, "DU/2001/627"⟩, ⟨77, "DU/2001/627"⟩, ⟨77, "DU/2001/1148"⟩, ⟨78, "DU/2001/627"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨27, "DU/2021/162"⟩, ⟨47, "DU/2021/743"⟩, ⟨54, "DU/2022/479"⟩, ⟨56, "DU/2021/1973"⟩, ⟨57, "DU/2022/1312"⟩, ⟨62, "DU/2022/1315"⟩, ⟨77, "DU/2022/1124"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_2088

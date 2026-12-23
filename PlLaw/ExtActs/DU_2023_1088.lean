import PlLaw.Ext

/-! DU/2023/1088: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1088
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/351" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/2013/628" => .obowiazujacy
  | "DU/2014/616" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2021/1992" => .obowiazujacy
  | "DU/2021/2447" => .obowiazujacy
  | "DU/2022/1032" => .uchylony
  | "DU/2022/1969" => .uchylony
  | "DU/2022/2057" => .uchylony
  | "DU/2022/2600" => .obowiazujacy
  | "DU/2022/2666" => .uchylony
  | "DU/2022/583" => .obowiazujacy
  | "DU/2023/103" => .uchylony
  | "DU/2023/1047" => .uchylony
  | "DU/2023/1053" => .obowiazujacy
  | "DU/2023/1080" => .uchylony
  | "DU/2023/171" => .uchylony
  | "DU/2023/185" => .obowiazujacy
  | "DU/2023/202" => .uchylony
  | "DU/2023/240" => .obowiazujacy
  | "DU/2023/347" => .obowiazujacy
  | "DU/2023/547" => .obowiazujacy
  | "DU/2023/641" => .obowiazujacy
  | "DU/2023/742" => .uchylony
  | "DU/2023/919" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/1990/179"⟩, ⟨57, "DU/1990/462"⟩, ⟨110, "DU/2023/240"⟩, ⟨110, "DU/2023/347"⟩, ⟨110, "DU/2023/641"⟩, ⟨110, "DU/1991/400"⟩, ⟨132, "DU/1991/351"⟩, ⟨141, "DU/2023/919"⟩, ⟨141, "DU/2023/1053"⟩, ⟨141, "DU/1997/602"⟩, ⟨142, "DU/2023/547"⟩, ⟨142, "DU/2023/1053"⟩, ⟨142, "DU/2013/628"⟩, ⟨143, "DU/2014/616"⟩, ⟨148, "DU/2018/1668"⟩, ⟨149, "DU/2021/1992"⟩, ⟨149, "DU/2023/185"⟩, ⟨150, "DU/2021/2447"⟩, ⟨151, "DU/2022/2600"⟩, ⟨151, "DU/2023/185"⟩, ⟨151, "DU/2023/547"⟩, ⟨151, "DU/2022/583"⟩, ⟨229, "DU/2018/1668"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨3, "DU/2023/171"⟩, ⟨57, "DU/2023/1080"⟩, ⟨110, "DU/2022/1969"⟩, ⟨132, "DU/2022/2057"⟩, ⟨141, "DU/2023/1047"⟩, ⟨142, "DU/2023/202"⟩, ⟨143, "DU/2022/1032"⟩, ⟨148, "DU/2023/742"⟩, ⟨150, "DU/2022/2666"⟩, ⟨151, "DU/2023/103"⟩, ⟨229, "DU/2023/742"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1088

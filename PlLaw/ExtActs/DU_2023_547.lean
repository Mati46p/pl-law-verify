import PlLaw.Ext

/-! DU/2023/547: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_547
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/462" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2003/1176" => .obowiazujacy
  | "DU/2006/1043" => .obowiazujacy
  | "DU/2007/1170" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2013/628" => .obowiazujacy
  | "DU/2015/1274" => .obowiazujacy
  | "DU/2020/344" => .uchylony
  | "DU/2021/1041" => .uchylony
  | "DU/2021/1697" => .uchylony
  | "DU/2022/1009" => .uchylony
  | "DU/2022/1061" => .uchylony
  | "DU/2022/1264" => .uchylony
  | "DU/2022/1383" => .obowiazujacy
  | "DU/2022/2600" => .obowiazujacy
  | "DU/2022/2642" => .obowiazujacy
  | "DU/2022/350" => .obowiazujacy
  | "DU/2022/583" => .obowiazujacy
  | "DU/2023/103" => .uchylony
  | "DU/2023/185" => .obowiazujacy
  | "DU/2023/199" => .uchylony
  | "DU/2023/202" => .uchylony
  | "DU/2023/410" => .uchylony
  | "DU/2023/519" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2023/185"⟩, ⟨0, "DU/2013/1650"⟩, ⟨128, "DU/1990/462"⟩, ⟨133, "DU/1998/887"⟩, ⟨136, "DU/2022/1383"⟩, ⟨136, "DU/2023/185"⟩, ⟨136, "DU/2003/1176"⟩, ⟨159, "DU/2006/1043"⟩, ⟨164, "DU/2013/628"⟩, ⟨165, "DU/2015/1274"⟩, ⟨170, "DU/2022/350"⟩, ⟨173, "DU/2022/2600"⟩, ⟨173, "DU/2023/185"⟩, ⟨173, "DU/2022/583"⟩, ⟨222, "DU/2002/1204"⟩, ⟨232, "DU/2022/2642"⟩, ⟨232, "DU/2007/1170"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/519"⟩, ⟨128, "DU/2022/1061"⟩, ⟨133, "DU/2022/1009"⟩, ⟨136, "DU/2022/1264"⟩, ⟨159, "DU/2021/1697"⟩, ⟨164, "DU/2023/202"⟩, ⟨165, "DU/2023/199"⟩, ⟨170, "DU/2023/410"⟩, ⟨173, "DU/2023/103"⟩, ⟨222, "DU/2020/344"⟩, ⟨232, "DU/2021/1041"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_547

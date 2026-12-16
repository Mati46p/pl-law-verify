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
  | "DU/2022/350" => .obowiazujacy
  | "DU/2022/583" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2013/1650"⟩, ⟨143, "DU/1990/462"⟩, ⟨150, "DU/1998/887"⟩, ⟨153, "DU/2003/1176"⟩, ⟨176, "DU/2006/1043"⟩, ⟨181, "DU/2013/628"⟩, ⟨182, "DU/2015/1274"⟩, ⟨187, "DU/2022/350"⟩, ⟨190, "DU/2022/583"⟩, ⟨240, "DU/2002/1204"⟩, ⟨250, "DU/2007/1170"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_547

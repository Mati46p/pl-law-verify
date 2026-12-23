import PlLaw.Ext

/-! DU/2014/1863: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2014_1863
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2006/1043" => .obowiazujacy
  | "DU/2011/814" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨7, "DU/2023/1234"⟩, ⟨14, "DU/2011/887"⟩, ⟨26, "DU/2013/1650"⟩, ⟨27, "DU/2006/1043"⟩, ⟨49, "DU/2023/1234"⟩, ⟨61, "DU/2011/887"⟩, ⟨75, "DU/2016/1579"⟩, ⟨97, "DU/2011/887"⟩, ⟨160, "DU/2011/814"⟩, ⟨199, "DU/2003/873"⟩, ⟨310, "DU/2004/593"⟩, ⟨311, "DU/2004/593"⟩, ⟨312, "DU/2004/593"⟩, ⟨313, "DU/2004/593"⟩, ⟨314, "DU/2004/593"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2014_1863

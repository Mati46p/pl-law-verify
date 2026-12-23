import PlLaw.Ext

/-! DU/2016/753: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_753
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2004/593" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2007/1280" => .obowiazujacy
  | "DU/2012/161" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2014/1187" => .uchylony
  | "DU/2015/1274" => .obowiazujacy
  | "DU/2015/163" => .uchylony
  | "DU/2015/783" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2015/1274"⟩, ⟨0, "DU/2007/1280"⟩, ⟨47, "DU/2004/593"⟩, ⟨48, "DU/2006/1635"⟩, ⟨49, "DU/2012/161"⟩, ⟨49, "DU/2013/1650"⟩, ⟨49, "DU/2015/1274"⟩, ⟨50, "DU/2013/1650"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2014/1187"⟩, ⟨47, "DU/2015/163"⟩, ⟨48, "DU/2015/783"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_753

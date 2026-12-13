import PlLaw.Ext

/-! DU/2015/1607: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1607
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/124" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/2003/1176" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/2572" => .uchylony
  | "DU/2004/593" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2007/1170" => .obowiazujacy
  | "DU/2011/1133" => .obowiazujacy
  | "DU/2011/1707" => .obowiazujacy
  | "DU/2011/814" => .obowiazujacy
  | "DU/2012/361" => .uchylony
  | "DU/2012/680" => .uchylony
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2014/1004" => .obowiazujacy
  | "DU/2014/1203" => .uchylony
  | "DU/2014/1402" => .uchylony
  | "DU/2015/1358" => .obowiazujacy
  | "DU/2015/149" => .uchylony
  | "DU/2015/163" => .uchylony
  | "DU/2015/45" => .uchylony
  | "DU/2015/615" => .uchylony
  | "DU/2015/783" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2013/1650"⟩, ⟨0, "DU/2014/1004"⟩, ⟨0, "DU/2003/1176"⟩, ⟨115, "DU/1990/462"⟩, ⟨116, "DU/1991/350"⟩, ⟨117, "DU/1991/425"⟩, ⟨118, "DU/2004/593"⟩, ⟨122, "DU/2015/1358"⟩, ⟨122, "DU/2006/1635"⟩, ⟨123, "DU/2007/1170"⟩, ⟨126, "DU/2011/814"⟩, ⟨127, "DU/2011/1133"⟩, ⟨127, "DU/2011/1707"⟩, ⟨131, "DU/2013/1650"⟩, ⟨222, "DU/1982/124"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2012/680"⟩, ⟨115, "DU/2014/1402"⟩, ⟨116, "DU/2012/361"⟩, ⟨117, "DU/2004/2572"⟩, ⟨118, "DU/2015/163"⟩, ⟨119, "DU/2015/149"⟩, ⟨119, "DU/2004/1001"⟩, ⟨122, "DU/2015/783"⟩, ⟨123, "DU/2014/1203"⟩, ⟨126, "DU/2015/45"⟩, ⟨222, "DU/2015/615"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1607

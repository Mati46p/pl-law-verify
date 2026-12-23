import PlLaw.Ext

/-! DU/2014/1004: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2014_1004
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/179" => .obowiazujacy
  | "DU/1991/27" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/2001/42" => .obowiazujacy
  | "DU/2001/509" => .obowiazujacy
  | "DU/2003/1176" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2005/1365" => .uchylony
  | "DU/2006/1043" => .obowiazujacy
  | "DU/2008/1027" => .uchylony
  | "DU/2008/394" => .uchylony
  | "DU/2008/856" => .uchylony
  | "DU/2009/767" => .uchylony
  | "DU/2011/1038" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2011/1634" => .uchylony
  | "DU/2011/925" => .uchylony
  | "DU/2012/572" => .uchylony
  | "DU/2012/680" => .uchylony
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2013/182" => .uchylony
  | "DU/2013/932" => .uchylony
  | "DU/2014/993" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2013/1650"⟩, ⟨0, "DU/2003/1176"⟩, ⟨11, "DU/1991/27"⟩, ⟨14, "DU/1991/179"⟩, ⟨17, "DU/1997/152"⟩, ⟨21, "DU/2001/42"⟩, ⟨25, "DU/2013/1650"⟩, ⟨25, "DU/2014/993"⟩, ⟨25, "DU/2001/509"⟩, ⟨28, "DU/2004/593"⟩, ⟨44, "DU/2004/2135"⟩, ⟨58, "DU/2006/1043"⟩, ⟨59, "DU/2013/1650"⟩, ⟨60, "DU/2011/1038"⟩, ⟨61, "DU/2011/1039"⟩, ⟨64, "DU/2013/1650"⟩, ⟨64, "DU/2014/463"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2012/680"⟩, ⟨11, "DU/2009/767"⟩, ⟨14, "DU/2008/856"⟩, ⟨17, "DU/2011/1634"⟩, ⟨21, "DU/2013/932"⟩, ⟨25, "DU/2011/925"⟩, ⟨28, "DU/2013/182"⟩, ⟨44, "DU/2008/1027"⟩, ⟨55, "DU/2012/572"⟩, ⟨55, "DU/2005/1365"⟩, ⟨59, "DU/2008/394"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2014_1004

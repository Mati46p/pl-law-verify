import PlLaw.Ext

/-! DU/2006/1043: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_1043
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1959/62" => .obowiazujacy
  | "DU/1960/168" => .obowiazujacy
  | "DU/1963/77" => .uchylony
  | "DU/1990/461" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/739" => .uchylony
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2002/1180" => .uchylony
  | "DU/2003/1175" => .uchylony
  | "DU/2003/1176" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2009/206" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2015/1274" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨9, "DU/1990/461"⟩, ⟨10, "DU/2013/1650"⟩, ⟨42, "DU/2018/646"⟩, ⟨45, "DU/2013/1650"⟩, ⟨47, "DU/2013/1650"⟩, ⟨49, "DU/2013/1650"⟩, ⟨51, "DU/2013/1650"⟩, ⟨52, "DU/2013/1650"⟩, ⟨54, "DU/1960/168"⟩, ⟨55, "DU/2015/1274"⟩, ⟨56, "DU/2009/206"⟩, ⟨57, "DU/1960/168"⟩, ⟨107, "DU/1960/168"⟩, ⟨109, "DU/1960/168"⟩, ⟨119, "DU/2013/1650"⟩, ⟨124, "DU/2013/1650"⟩, ⟨135, "DU/2013/1650"⟩, ⟨202, "DU/2004/2135"⟩, ⟨203, "DU/2004/2135"⟩, ⟨207, "DU/2004/2135"⟩, ⟨208, "DU/2004/2135"⟩, ⟨272, "DU/1960/168"⟩, ⟨397, "DU/1959/62"⟩, ⟨454, "DU/1997/553"⟩, ⟨784, "DU/2008/1570"⟩, ⟨828, "DU/2013/1650"⟩, ⟨835, "DU/1960/168"⟩, ⟨841, "DU/2013/1650"⟩, ⟨878, "DU/2013/1650"⟩, ⟨978, "DU/2001/1148"⟩, ⟨1001, "DU/2003/1176"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨995, "DU/1963/77"⟩, ⟨995, "DU/1997/739"⟩, ⟨995, "DU/2003/1175"⟩, ⟨996, "DU/2003/1175"⟩, ⟨1003, "DU/2003/1175"⟩, ⟨1005, "DU/2002/1180"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_1043

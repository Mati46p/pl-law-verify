import PlLaw.Ext

/-! DU/2015/1725: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1725
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/230" => .obowiazujacy
  | "DU/1985/49" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/2001/25" => .obowiazujacy
  | "DU/2001/473" => .uchylony
  | "DU/2003/1176" => .obowiazujacy
  | "DU/2004/1800" => .uchylony
  | "DU/2006/1225" => .obowiazujacy
  | "DU/2011/322" => .obowiazujacy
  | "DU/2012/680" => .uchylony
  | "DU/2012/769" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2013/330" => .uchylony
  | "DU/2013/475" => .uchylony
  | "DU/2014/148" => .uchylony
  | "DU/2014/243" => .uchylony
  | "DU/2015/1203" => .uchylony
  | "DU/2015/1286" => .uchylony
  | "DU/2015/1412" => .uchylony
  | "DU/2015/594" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/1982/230"⟩, ⟨1, "DU/2001/25"⟩, ⟨2, "DU/1985/49"⟩, ⟨2, "DU/2006/1225"⟩, ⟨2, "DU/2011/322"⟩, ⟨3, "DU/1994/591"⟩, ⟨7, "DU/1997/553"⟩, ⟨7, "DU/2013/1650"⟩, ⟨7, "DU/2012/769"⟩, ⟨7, "DU/2003/1176"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1, "DU/2015/1286"⟩, ⟨1, "DU/2014/148"⟩, ⟨2, "DU/2015/1412"⟩, ⟨2, "DU/2015/594"⟩, ⟨2, "DU/2013/475"⟩, ⟨2, "DU/2015/1203"⟩, ⟨2, "DU/2001/473"⟩, ⟨3, "DU/2013/330"⟩, ⟨4, "DU/2014/243"⟩, ⟨4, "DU/2004/1800"⟩, ⟨7, "DU/2012/680"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1725

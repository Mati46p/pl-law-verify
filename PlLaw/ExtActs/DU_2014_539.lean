import PlLaw.Ext

/-! DU/2014/539: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2014_539
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1971/114" => .obowiazujacy
  | "DU/1974/85" => .uchylony
  | "DU/1982/230" => .obowiazujacy
  | "DU/1999/549" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2003/1176" => .obowiazujacy
  | "DU/2005/1321" => .uchylony
  | "DU/2005/1494" => .uchylony
  | "DU/2006/1043" => .obowiazujacy
  | "DU/2006/993" => .uchylony
  | "DU/2009/206" => .obowiazujacy
  | "DU/2011/1240" => .obowiazujacy
  | "DU/2011/1367" => .obowiazujacy
  | "DU/2011/1454" => .obowiazujacy
  | "DU/2012/1356" => .uchylony
  | "DU/2012/576" => .uchylony
  | "DU/2012/680" => .uchylony
  | "DU/2013/1393" => .uchylony
  | "DU/2013/1414" => .uchylony
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2013/482" => .uchylony
  | "DU/2013/829" => .obowiazujacy
  | "DU/2014/295" => .obowiazujacy
  | "DU/2014/486" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨4, "DU/1971/114"⟩, ⟨6, "DU/2013/1563"⟩, ⟨6, "DU/1982/230"⟩, ⟨7, "DU/2013/829"⟩, ⟨7, "DU/2014/295"⟩, ⟨7, "DU/1999/549"⟩, ⟨8, "DU/2014/486"⟩, ⟨8, "DU/2001/1371"⟩, ⟨9, "DU/2002/1112"⟩, ⟨10, "DU/2013/1650"⟩, ⟨10, "DU/2014/463"⟩, ⟨11, "DU/2013/1650"⟩, ⟨11, "DU/2003/1176"⟩, ⟨13, "DU/2006/1043"⟩, ⟨14, "DU/2011/1367"⟩, ⟨14, "DU/2011/1454"⟩, ⟨15, "DU/2011/1240"⟩, ⟨16, "DU/2009/206"⟩, ⟨30, "DU/1971/114"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨4, "DU/2013/482"⟩, ⟨5, "DU/2006/993"⟩, ⟨5, "DU/1974/85"⟩, ⟨6, "DU/2012/1356"⟩, ⟨7, "DU/2012/576"⟩, ⟨8, "DU/2013/1414"⟩, ⟨9, "DU/2013/1393"⟩, ⟨11, "DU/2012/680"⟩, ⟨12, "DU/2005/1494"⟩, ⟨31, "DU/2005/1321"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2014_539

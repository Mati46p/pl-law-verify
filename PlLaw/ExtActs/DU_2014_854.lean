import PlLaw.Ext

/-! DU/2014/854: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2014_854
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1989/194" => .obowiazujacy
  | "DU/1989/195" => .obowiazujacy
  | "DU/1989/92" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/2000/1158" => .obowiazujacy
  | "DU/2001/508" => .obowiazujacy
  | "DU/2002/979" => .uchylony
  | "DU/2004/1001" => .uchylony
  | "DU/2005/141" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2006/1402" => .uchylony
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2008/730" => .obowiazujacy
  | "DU/2009/710" => .uchylony
  | "DU/2009/712" => .uchylony
  | "DU/2011/656" => .uchylony
  | "DU/2012/438" => .uchylony
  | "DU/2013/1382" => .uchylony
  | "DU/2013/1410" => .uchylony
  | "DU/2013/1540" => .uchylony
  | "DU/2013/1617" => .uchylony
  | "DU/2013/330" => .uchylony
  | "DU/2013/613" => .obowiazujacy
  | "DU/2013/674" => .uchylony
  | "DU/2013/691" => .uchylony
  | "DU/2014/226" => .uchylony
  | "DU/2014/768" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨42, "DU/2013/613"⟩, ⟨42, "DU/2014/768"⟩, ⟨42, "DU/1994/591"⟩, ⟨49, "DU/2001/508"⟩, ⟨61, "DU/2005/141"⟩, ⟨66, "DU/2005/1539"⟩, ⟨67, "DU/2000/1158"⟩, ⟨69, "DU/2000/1158"⟩, ⟨70, "DU/2006/1658"⟩, ⟨242, "DU/2000/1158"⟩, ⟨335, "DU/2001/508"⟩, ⟨389, "DU/2008/730"⟩, ⟨568, "DU/1989/92"⟩, ⟨569, "DU/1989/194"⟩, ⟨569, "DU/1997/769"⟩, ⟨569, "DU/1997/770"⟩, ⟨570, "DU/1989/195"⟩, ⟨1057, "DU/2006/1658"⟩, ⟨1063, "DU/2006/1658"⟩, ⟨1074, "DU/2006/1658"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨42, "DU/2013/330"⟩, ⟨49, "DU/2013/1410"⟩, ⟨59, "DU/2013/674"⟩, ⟨59, "DU/2004/1001"⟩, ⟨66, "DU/2013/1382"⟩, ⟨70, "DU/2009/712"⟩, ⟨309, "DU/2006/1402"⟩, ⟨309, "DU/2013/1540"⟩, ⟨389, "DU/2014/226"⟩, ⟨568, "DU/2002/979"⟩, ⟨570, "DU/2009/710"⟩, ⟨788, "DU/2011/656"⟩, ⟨1085, "DU/2012/438"⟩, ⟨1085, "DU/2013/691"⟩, ⟨1085, "DU/2013/1617"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2014_854

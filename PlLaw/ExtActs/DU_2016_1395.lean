import PlLaw.Ext

/-! DU/2016/1395: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_1395
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1989/163" => .obowiazujacy
  | "DU/2001/1229" => .uchylony
  | "DU/2001/627" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2007/493" => .obowiazujacy
  | "DU/2014/1789" => .uchylony
  | "DU/2015/1590" => .obowiazujacy
  | "DU/2015/1642" => .obowiazujacy
  | "DU/2015/1651" => .uchylony
  | "DU/2015/1688" => .obowiazujacy
  | "DU/2015/1926" => .obowiazujacy
  | "DU/2015/1936" => .obowiazujacy
  | "DU/2015/2295" => .obowiazujacy
  | "DU/2015/277" => .obowiazujacy
  | "DU/2015/469" => .uchylony
  | "DU/2015/520" => .uchylony
  | "DU/2016/1250" => .obowiazujacy
  | "DU/2016/352" => .uchylony
  | "DU/2016/422" => .obowiazujacy
  | "DU/2016/778" => .uchylony
  | "DU/2016/904" => .obowiazujacy
  | "DU/2016/961" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨11, "DU/2001/627"⟩, ⟨13, "DU/2015/277"⟩, ⟨13, "DU/2015/1926"⟩, ⟨13, "DU/2007/493"⟩, ⟨14, "DU/2001/627"⟩, ⟨15, "DU/2007/493"⟩, ⟨20, "DU/1989/163"⟩, ⟨47, "DU/2016/904"⟩, ⟨47, "DU/2016/961"⟩, ⟨47, "DU/2016/1250"⟩, ⟨47, "DU/2003/717"⟩, ⟨71, "DU/2015/1590"⟩, ⟨71, "DU/2015/1642"⟩, ⟨71, "DU/2015/2295"⟩, ⟨71, "DU/2016/1250"⟩, ⟨72, "DU/2015/1688"⟩, ⟨72, "DU/2015/1936"⟩, ⟨72, "DU/2016/422"⟩, ⟨72, "DU/2004/880"⟩, ⟨123, "DU/2001/627"⟩, ⟨177, "DU/2001/627"⟩, ⟨190, "DU/2001/627"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨13, "DU/2014/1789"⟩, ⟨20, "DU/2015/520"⟩, ⟨47, "DU/2016/778"⟩, ⟨71, "DU/2015/469"⟩, ⟨71, "DU/2016/352"⟩, ⟨71, "DU/2001/1229"⟩, ⟨72, "DU/2015/1651"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_1395

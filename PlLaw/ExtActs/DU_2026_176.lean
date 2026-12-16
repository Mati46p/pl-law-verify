import PlLaw.Ext

/-! DU/2026/176: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2026_176
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/91" => .obowiazujacy
  | "DU/1996/475" => .obowiazujacy
  | "DU/1997/44" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2001/509" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/639" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1800" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2007/136" => .obowiazujacy
  | "DU/2007/905" => .obowiazujacy
  | "DU/2009/1540" => .obowiazujacy
  | "DU/2010/226" => .obowiazujacy
  | "DU/2010/530" => .obowiazujacy
  | "DU/2013/888" => .obowiazujacy
  | "DU/2015/1688" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2015/978" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | "DU/2019/1798" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2000/1037"⟩, ⟨2, "DU/1991/91"⟩, ⟨2, "DU/1997/934"⟩, ⟨2, "DU/2000/1099"⟩, ⟨2, "DU/2002/1112"⟩, ⟨2, "DU/2005/1538"⟩, ⟨2, "DU/2007/136"⟩, ⟨2, "DU/2009/1540"⟩, ⟨2, "DU/2013/888"⟩, ⟨2, "DU/2015/1844"⟩, ⟨2, "DU/2019/1798"⟩, ⟨59, "DU/1991/91"⟩, ⟨60, "DU/1996/475"⟩, ⟨61, "DU/1997/44"⟩, ⟨62, "DU/1997/769"⟩, ⟨70, "DU/1997/934"⟩, ⟨71, "DU/1997/939"⟩, ⟨73, "DU/2000/1099"⟩, ⟨75, "DU/2001/509"⟩, ⟨76, "DU/2001/627"⟩, ⟨81, "DU/2001/639"⟩, ⟨82, "DU/2002/1112"⟩, ⟨83, "DU/2002/1800"⟩, ⟨84, "DU/2004/1546"⟩, ⟨88, "DU/2005/1538"⟩, ⟨95, "DU/1997/769"⟩, ⟨96, "DU/2005/1539"⟩, ⟨97, "DU/2007/136"⟩, ⟨98, "DU/2007/905"⟩, ⟨101, "DU/2009/1540"⟩, ⟨105, "DU/2010/226"⟩, ⟨106, "DU/2010/530"⟩, ⟨107, "DU/2013/888"⟩, ⟨110, "DU/2015/978"⟩, ⟨111, "DU/2015/1688"⟩, ⟨112, "DU/2015/1844"⟩, ⟨118, "DU/2016/996"⟩, ⟨121, "DU/2019/1798"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2026_176

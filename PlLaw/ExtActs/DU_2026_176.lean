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
  | "DU/2000/1098" => .obowiazujacy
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
def okRefs : List ExtRef := [⟨0, "DU/2000/1037"⟩, ⟨62, "DU/1991/91"⟩, ⟨63, "DU/1996/475"⟩, ⟨64, "DU/1997/44"⟩, ⟨65, "DU/1997/769"⟩, ⟨66, "DU/2000/1037"⟩, ⟨73, "DU/1997/934"⟩, ⟨74, "DU/1997/939"⟩, ⟨75, "DU/2000/1098"⟩, ⟨76, "DU/2000/1099"⟩, ⟨81, "DU/2001/509"⟩, ⟨82, "DU/2001/627"⟩, ⟨87, "DU/2001/639"⟩, ⟨88, "DU/2002/1112"⟩, ⟨89, "DU/2002/1800"⟩, ⟨90, "DU/2004/1546"⟩, ⟨94, "DU/2005/1538"⟩, ⟨102, "DU/2005/1539"⟩, ⟨103, "DU/2007/136"⟩, ⟨104, "DU/2007/905"⟩, ⟨107, "DU/2009/1540"⟩, ⟨111, "DU/2010/226"⟩, ⟨112, "DU/2010/530"⟩, ⟨113, "DU/2013/888"⟩, ⟨116, "DU/2015/978"⟩, ⟨117, "DU/2015/1688"⟩, ⟨118, "DU/2015/1844"⟩, ⟨124, "DU/2016/996"⟩, ⟨127, "DU/2019/1798"⟩, ⟨139, "DU/1991/91"⟩, ⟨139, "DU/1997/934"⟩, ⟨139, "DU/2000/1099"⟩, ⟨139, "DU/2002/1112"⟩, ⟨139, "DU/2005/1538"⟩, ⟨139, "DU/2007/136"⟩, ⟨139, "DU/2009/1540"⟩, ⟨139, "DU/2013/888"⟩, ⟨139, "DU/2015/1844"⟩, ⟨139, "DU/2019/1798"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2026_176

import PlLaw.Ext

/-! DU/2015/1505: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1505
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1991/351" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1991/493" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/24" => .obowiazujacy
  | "DU/1997/740" => .obowiazujacy
  | "DU/1999/549" => .obowiazujacy
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2001/18" => .obowiazujacy
  | "DU/2001/44" => .obowiazujacy
  | "DU/2001/508" => .obowiazujacy
  | "DU/2001/509" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2004/2702" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2009/1380" => .uchylony
  | "DU/2011/925" => .uchylony
  | "DU/2011/981" => .obowiazujacy
  | "DU/2012/406" => .uchylony
  | "DU/2012/576" => .uchylony
  | "DU/2012/987" => .uchylony
  | "DU/2013/1238" => .obowiazujacy
  | "DU/2013/1340" => .uchylony
  | "DU/2013/1410" => .uchylony
  | "DU/2013/330" => .uchylony
  | "DU/2013/829" => .obowiazujacy
  | "DU/2014/101" => .uchylony
  | "DU/2014/1099" => .uchylony
  | "DU/2014/1446" => .uchylony
  | "DU/2014/1512" => .uchylony
  | "DU/2014/197" => .uchylony
  | "DU/2014/295" => .obowiazujacy
  | "DU/2014/423" => .obowiazujacy
  | "DU/2014/94" => .uchylony
  | "DU/2015/1266" => .obowiazujacy
  | "DU/2015/1272" => .obowiazujacy
  | "DU/2015/196" => .uchylony
  | "DU/2015/337" => .obowiazujacy
  | "DU/2015/397" => .obowiazujacy
  | "DU/2015/487" => .uchylony
  | "DU/2015/614" => .uchylony
  | "DU/2015/678" => .uchylony
  | "DU/2015/774" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1964/296"⟩, ⟨1, "DU/1991/351"⟩, ⟨17, "DU/1991/400"⟩, ⟨29, "DU/2014/423"⟩, ⟨29, "DU/2015/337"⟩, ⟨29, "DU/1991/493"⟩, ⟨36, "DU/1997/24"⟩, ⟨41, "DU/1997/740"⟩, ⟨58, "DU/2013/829"⟩, ⟨58, "DU/2014/295"⟩, ⟨58, "DU/1999/549"⟩, ⟨64, "DU/2015/1266"⟩, ⟨64, "DU/2001/508"⟩, ⟨68, "DU/2000/1099"⟩, ⟨103, "DU/2001/18"⟩, ⟨110, "DU/2001/44"⟩, ⟨137, "DU/2001/509"⟩, ⟨174, "DU/2015/397"⟩, ⟨174, "DU/2015/774"⟩, ⟨174, "DU/2003/1568"⟩, ⟨178, "DU/2004/2702"⟩, ⟨187, "DU/2005/1538"⟩, ⟨211, "DU/2006/1119"⟩, ⟨212, "DU/2015/1272"⟩, ⟨212, "DU/2011/981"⟩, ⟨232, "DU/2013/1238"⟩, ⟨248, "DU/1994/591"⟩, ⟨251, "DU/1994/591"⟩, ⟨307, "DU/2013/1238"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2014/101"⟩, ⟨1, "DU/2009/1380"⟩, ⟨17, "DU/2013/1340"⟩, ⟨29, "DU/2012/406"⟩, ⟨36, "DU/2012/987"⟩, ⟨41, "DU/2014/1099"⟩, ⟨58, "DU/2012/576"⟩, ⟨64, "DU/2013/1410"⟩, ⟨68, "DU/2014/197"⟩, ⟨103, "DU/2014/1512"⟩, ⟨110, "DU/2015/678"⟩, ⟨137, "DU/2011/925"⟩, ⟨174, "DU/2014/1446"⟩, ⟨178, "DU/2015/487"⟩, ⟨187, "DU/2014/94"⟩, ⟨211, "DU/2015/614"⟩, ⟨212, "DU/2015/196"⟩, ⟨248, "DU/2013/330"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1505

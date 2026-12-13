import PlLaw.Ext

/-! DU/2016/1954: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_1954
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1984/272" => .obowiazujacy
  | "DU/1990/461" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1995/243" => .obowiazujacy
  | "DU/1996/493" => .uchylony
  | "DU/1997/44" => .obowiazujacy
  | "DU/1997/628" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1999/549" => .obowiazujacy
  | "DU/2001/43" => .obowiazujacy
  | "DU/2002/1301" => .obowiazujacy
  | "DU/2002/1672" => .uchylony
  | "DU/2002/558" => .obowiazujacy
  | "DU/2002/985" => .obowiazujacy
  | "DU/2003/1936" => .obowiazujacy
  | "DU/2004/1252" => .obowiazujacy
  | "DU/2004/1800" => .uchylony
  | "DU/2004/20" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/94" => .uchylony
  | "DU/2004/959" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2007/590" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2009/106" => .obowiazujacy
  | "DU/2010/1496" => .uchylony
  | "DU/2010/179" => .uchylony
  | "DU/2010/616" => .obowiazujacy
  | "DU/2011/13" => .obowiazujacy
  | "DU/2011/1367" => .obowiazujacy
  | "DU/2012/576" => .uchylony
  | "DU/2013/1014" => .obowiazujacy
  | "DU/2013/1166" => .uchylony
  | "DU/2013/1458" => .uchylony
  | "DU/2013/1646" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2013/829" => .obowiazujacy
  | "DU/2014/1389" => .uchylony
  | "DU/2014/1554" => .obowiazujacy
  | "DU/2014/295" => .obowiazujacy
  | "DU/2014/333" => .uchylony
  | "DU/2014/915" => .obowiazujacy
  | "DU/2015/1272" => .obowiazujacy
  | "DU/2015/1336" => .obowiazujacy
  | "DU/2015/1485" => .obowiazujacy
  | "DU/2015/1505" => .obowiazujacy
  | "DU/2015/1569" => .obowiazujacy
  | "DU/2015/1642" => .obowiazujacy
  | "DU/2015/1960" => .obowiazujacy
  | "DU/2015/434" => .uchylony
  | "DU/2015/881" => .obowiazujacy
  | "DU/2015/915" => .uchylony
  | "DU/2015/930" => .uchylony
  | "DU/2016/1228" => .obowiazujacy
  | "DU/2016/1250" => .obowiazujacy
  | "DU/2016/1345" => .uchylony
  | "DU/2016/1489" => .uchylony
  | "DU/2016/154" => .uchylony
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2016/1605" => .obowiazujacy
  | "DU/2016/1635" => .uchylony
  | "DU/2016/1666" => .uchylony
  | "DU/2016/17" => .uchylony
  | "DU/2016/1807" => .obowiazujacy
  | "DU/2016/1823" => .obowiazujacy
  | "DU/2016/1834" => .uchylony
  | "DU/2016/1867" => .uchylony
  | "DU/2016/1920" => .obowiazujacy
  | "DU/2016/1933" => .obowiazujacy
  | "DU/2016/1943" => .uchylony
  | "DU/2016/1948" => .obowiazujacy
  | "DU/2016/266" => .obowiazujacy
  | "DU/2016/383" => .uchylony
  | "DU/2016/50" => .obowiazujacy
  | "DU/2016/543" => .uchylony
  | "DU/2016/851" => .uchylony
  | "DU/2016/886" => .uchylony
  | "DU/2016/888" => .obowiazujacy
  | "DU/2016/900" => .uchylony
  | "DU/2016/904" => .obowiazujacy
  | "DU/2016/980" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/943"⟩, ⟨4, "DU/1984/272"⟩, ⟨21, "DU/2015/1336"⟩, ⟨21, "DU/2016/904"⟩, ⟨21, "DU/1990/461"⟩, ⟨22, "DU/1991/425"⟩, ⟨36, "DU/2015/881"⟩, ⟨36, "DU/1995/243"⟩, ⟨37, "DU/2016/888"⟩, ⟨37, "DU/2016/1933"⟩, ⟨40, "DU/2015/1569"⟩, ⟨40, "DU/2015/1642"⟩, ⟨40, "DU/1997/44"⟩, ⟨45, "DU/2004/959"⟩, ⟨45, "DU/2004/1252"⟩, ⟨45, "DU/2004/2135"⟩, ⟨45, "DU/2005/72"⟩, ⟨45, "DU/2009/106"⟩, ⟨45, "DU/1997/628"⟩, ⟨46, "DU/2013/829"⟩, ⟨46, "DU/2014/295"⟩, ⟨46, "DU/2015/1505"⟩, ⟨46, "DU/2016/1948"⟩, ⟨46, "DU/1999/549"⟩, ⟨47, "DU/2015/1690"⟩, ⟨47, "DU/2015/1960"⟩, ⟨47, "DU/2001/43"⟩, ⟨48, "DU/2014/915"⟩, ⟨48, "DU/2002/558"⟩, ⟨49, "DU/2002/985"⟩, ⟨50, "DU/2002/1301"⟩, ⟨53, "DU/2013/1646"⟩, ⟨56, "DU/2003/1936"⟩, ⟨57, "DU/2016/50"⟩, ⟨57, "DU/2016/1228"⟩, ⟨57, "DU/2016/1948"⟩, ⟨58, "DU/2016/1579"⟩, ⟨58, "DU/2016/1823"⟩, ⟨58, "DU/2016/1948"⟩, ⟨61, "DU/2016/1250"⟩, ⟨61, "DU/2016/1948"⟩, ⟨61, "DU/2006/1658"⟩, ⟨62, "DU/2015/1485"⟩, ⟨62, "DU/2016/266"⟩, ⟨62, "DU/2016/904"⟩, ⟨62, "DU/2016/1250"⟩, ⟨62, "DU/2007/590"⟩, ⟨63, "DU/2016/1250"⟩, ⟨63, "DU/2016/1933"⟩, ⟨63, "DU/2010/616"⟩, ⟨71, "DU/2016/1920"⟩, ⟨71, "DU/2011/13"⟩, ⟨77, "DU/2016/1948"⟩, ⟨77, "DU/2011/1367"⟩, ⟨99, "DU/2013/21"⟩, ⟨103, "DU/2013/1014"⟩, ⟨103, "DU/2014/1554"⟩, ⟨104, "DU/2015/1272"⟩, ⟨131, "DU/1974/141"⟩, ⟨132, "DU/2016/1605"⟩, ⟨132, "DU/2016/1807"⟩, ⟨132, "DU/2016/1948"⟩, ⟨132, "DU/2008/1505"⟩, ⟨133, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2016/543"⟩, ⟨4, "DU/2015/915"⟩, ⟨21, "DU/2015/930"⟩, ⟨22, "DU/2016/1943"⟩, ⟨36, "DU/2015/434"⟩, ⟨37, "DU/2016/154"⟩, ⟨37, "DU/1996/493"⟩, ⟨40, "DU/2010/179"⟩, ⟨45, "DU/2004/20"⟩, ⟨46, "DU/2012/576"⟩, ⟨47, "DU/2013/1458"⟩, ⟨48, "DU/2014/333"⟩, ⟨49, "DU/2016/886"⟩, ⟨50, "DU/2016/851"⟩, ⟨53, "DU/2002/1672"⟩, ⟨56, "DU/2014/1389"⟩, ⟨57, "DU/2016/17"⟩, ⟨57, "DU/2004/94"⟩, ⟨58, "DU/2016/1489"⟩, ⟨58, "DU/2004/1800"⟩, ⟨61, "DU/2016/383"⟩, ⟨62, "DU/2013/1166"⟩, ⟨63, "DU/2016/900"⟩, ⟨66, "DU/2016/1635"⟩, ⟨66, "DU/2010/1496"⟩, ⟨71, "DU/2016/1867"⟩, ⟨77, "DU/2016/1834"⟩, ⟨104, "DU/2016/980"⟩, ⟨131, "DU/2016/1666"⟩, ⟨132, "DU/2016/1345"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_1954

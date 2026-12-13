import PlLaw.Ext

/-! DU/2009/700: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_700
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1991/351" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1994/398" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/96" => .uchylony
  | "DU/1995/78" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/44" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2000/1071" => .uchylony
  | "DU/2001/1229" => .uchylony
  | "DU/2001/609" => .uchylony
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1229" => .uchylony
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2002/967" => .uchylony
  | "DU/2003/1502" => .uchylony
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/1689" => .uchylony
  | "DU/2003/717" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/1266" => .uchylony
  | "DU/2004/177" => .uchylony
  | "DU/2004/2603" => .uchylony
  | "DU/2004/880" => .obowiazujacy
  | "DU/2004/959" => .obowiazujacy
  | "DU/2005/1204" => .obowiazujacy
  | "DU/2005/1399" => .obowiazujacy
  | "DU/2005/1947" => .uchylony
  | "DU/2005/2019" => .uchylony
  | "DU/2005/2027" => .uchylony
  | "DU/2005/435" => .uchylony
  | "DU/2006/1118" => .uchylony
  | "DU/2006/625" => .uchylony
  | "DU/2006/696" => .uchylony
  | "DU/2007/115" => .uchylony
  | "DU/2007/1655" => .uchylony
  | "DU/2007/921" => .uchylony
  | "DU/2007/94" => .uchylony
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2008/150" => .uchylony
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2009/340" => .obowiazujacy
  | "DU/2009/504" => .obowiazujacy
  | "DU/2009/700" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨5, "DU/1989/163"⟩, ⟨9, "DU/1997/741"⟩, ⟨30, "DU/1997/741"⟩, ⟨47, "DU/2008/1227"⟩, ⟨47, "DU/2008/1505"⟩, ⟨47, "DU/2009/340"⟩, ⟨47, "DU/2009/700"⟩, ⟨57, "DU/2005/1399"⟩, ⟨57, "DU/2009/504"⟩, ⟨58, "DU/1991/131"⟩, ⟨59, "DU/1991/131"⟩, ⟨61, "DU/1995/78"⟩, ⟨62, "DU/1991/351"⟩, ⟨62, "DU/2001/627"⟩, ⟨63, "DU/1991/444"⟩, ⟨64, "DU/2003/1568"⟩, ⟨65, "DU/1985/60"⟩, ⟨66, "DU/2003/789"⟩, ⟨68, "DU/2002/1112"⟩, ⟨69, "DU/1997/44"⟩, ⟨70, "DU/2004/880"⟩, ⟨86, "DU/2003/717"⟩, ⟨91, "DU/1960/168"⟩, ⟨114, "DU/2003/717"⟩, ⟨121, "DU/1994/414"⟩, ⟨127, "DU/2004/880"⟩, ⟨142, "DU/2008/1227"⟩, ⟨156, "DU/1997/741"⟩, ⟨158, "DU/1964/93"⟩, ⟨158, "DU/1997/741"⟩, ⟨159, "DU/1997/741"⟩, ⟨160, "DU/1997/44"⟩, ⟨178, "DU/1997/741"⟩, ⟨181, "DU/1997/741"⟩, ⟨188, "DU/1991/444"⟩, ⟨194, "DU/1997/741"⟩, ⟨210, "DU/1997/484"⟩, ⟨211, "DU/1997/348"⟩, ⟨217, "DU/1960/168"⟩, ⟨219, "DU/1960/168"⟩, ⟨221, "DU/2002/1270"⟩, ⟨226, "DU/1960/168"⟩, ⟨227, "DU/1960/168"⟩, ⟨250, "DU/2004/959"⟩, ⟨250, "DU/2005/1204"⟩, ⟨250, "DU/1994/398"⟩, ⟨261, "DU/2008/1227"⟩, ⟨261, "DU/2008/1505"⟩, ⟨261, "DU/2009/340"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨5, "DU/2005/2027"⟩, ⟨7, "DU/2007/1655"⟩, ⟨7, "DU/2004/177"⟩, ⟨9, "DU/2004/2603"⟩, ⟨57, "DU/2007/921"⟩, ⟨58, "DU/2003/1502"⟩, ⟨61, "DU/2004/1266"⟩, ⟨61, "DU/2005/2019"⟩, ⟨61, "DU/2001/1229"⟩, ⟨62, "DU/2002/1229"⟩, ⟨62, "DU/2008/150"⟩, ⟨63, "DU/2005/435"⟩, ⟨65, "DU/2007/115"⟩, ⟨66, "DU/2007/94"⟩, ⟨68, "DU/2006/696"⟩, ⟨69, "DU/2002/967"⟩, ⟨91, "DU/2000/1071"⟩, ⟨121, "DU/2006/1118"⟩, ⟨136, "DU/2001/1229"⟩, ⟨137, "DU/2001/1229"⟩, ⟨185, "DU/2001/1229"⟩, ⟨186, "DU/2001/1229"⟩, ⟨197, "DU/2004/177"⟩, ⟨198, "DU/2004/177"⟩, ⟨202, "DU/2004/177"⟩, ⟨210, "DU/2003/1689"⟩, ⟨211, "DU/2006/625"⟩, ⟨250, "DU/2001/609"⟩, ⟨258, "DU/2005/1947"⟩, ⟨258, "DU/1994/96"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_700

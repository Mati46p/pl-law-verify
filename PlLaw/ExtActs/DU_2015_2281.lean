import PlLaw.Ext

/-! DU/2015/2281: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_2281
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1967/220" => .uchylony
  | "DU/1974/141" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/442" => .uchylony
  | "DU/1991/75" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/883" => .uchylony
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2002/1301" => .obowiazujacy
  | "DU/2002/1956" => .obowiazujacy
  | "DU/2002/985" => .obowiazujacy
  | "DU/2003/1152" => .obowiazujacy
  | "DU/2004/1800" => .uchylony
  | "DU/2006/1027" => .uchylony
  | "DU/2007/556" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2009/1708" => .obowiazujacy
  | "DU/2010/1131" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2010/616" => .obowiazujacy
  | "DU/2010/675" => .obowiazujacy
  | "DU/2010/679" => .uchylony
  | "DU/2011/112" => .obowiazujacy
  | "DU/2011/151" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2011/903" => .obowiazujacy
  | "DU/2012/1137" => .uchylony
  | "DU/2012/1314" => .uchylony
  | "DU/2012/1445" => .obowiazujacy
  | "DU/2012/1456" => .obowiazujacy
  | "DU/2012/591" => .uchylony
  | "DU/2013/21" => .obowiazujacy
  | "DU/2013/268" => .uchylony
  | "DU/2013/392" => .uchylony
  | "DU/2014/1111" => .uchylony
  | "DU/2014/1191" => .uchylony
  | "DU/2014/1206" => .uchylony
  | "DU/2014/1402" => .uchylony
  | "DU/2014/1502" => .uchylony
  | "DU/2014/1533" => .obowiazujacy
  | "DU/2014/1741" => .obowiazujacy
  | "DU/2014/1788" => .uchylony
  | "DU/2014/1815" => .uchylony
  | "DU/2014/243" => .uchylony
  | "DU/2014/575" => .obowiazujacy
  | "DU/2015/1045" => .obowiazujacy
  | "DU/2015/1066" => .obowiazujacy
  | "DU/2015/121" => .uchylony
  | "DU/2015/1224" => .obowiazujacy
  | "DU/2015/1272" => .obowiazujacy
  | "DU/2015/1273" => .obowiazujacy
  | "DU/2015/155" => .uchylony
  | "DU/2015/1777" => .obowiazujacy
  | "DU/2015/1864" => .obowiazujacy
  | "DU/2015/1991" => .obowiazujacy
  | "DU/2015/21" => .obowiazujacy
  | "DU/2015/2135" => .uchylony
  | "DU/2015/2183" => .obowiazujacy
  | "DU/2015/249" => .obowiazujacy
  | "DU/2015/355" => .uchylony
  | "DU/2015/388" => .uchylony
  | "DU/2015/460" => .uchylony
  | "DU/2015/520" => .uchylony
  | "DU/2015/529" => .obowiazujacy
  | "DU/2015/553" => .uchylony
  | "DU/2015/636" => .uchylony
  | "DU/2015/651" => .uchylony
  | "DU/2015/693" => .obowiazujacy
  | "DU/2015/812" => .uchylony
  | "DU/2015/827" => .uchylony
  | "DU/2015/880" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/943"⟩, ⟨6, "DU/1985/60"⟩, ⟨7, "DU/1989/163"⟩, ⟨8, "DU/1990/179"⟩, ⟨11, "DU/1990/462"⟩, ⟨12, "DU/2015/693"⟩, ⟨12, "DU/1991/75"⟩, ⟨14, "DU/1995/439"⟩, ⟨15, "DU/1995/702"⟩, ⟨16, "DU/1997/555"⟩, ⟨19, "DU/1997/602"⟩, ⟨40, "DU/1998/887"⟩, ⟨45, "DU/2002/985"⟩, ⟨46, "DU/2015/529"⟩, ⟨46, "DU/2002/1301"⟩, ⟨47, "DU/2002/1956"⟩, ⟨48, "DU/2003/1152"⟩, ⟨70, "DU/2007/556"⟩, ⟨70, "DU/2012/1445"⟩, ⟨71, "DU/2015/1066"⟩, ⟨71, "DU/2015/1991"⟩, ⟨71, "DU/2009/1708"⟩, ⟨75, "DU/2015/249"⟩, ⟨75, "DU/2010/616"⟩, ⟨76, "DU/2015/1045"⟩, ⟨76, "DU/2015/1777"⟩, ⟨76, "DU/2010/675"⟩, ⟨77, "DU/2010/1228"⟩, ⟨77, "DU/2015/21"⟩, ⟨77, "DU/2015/1224"⟩, ⟨78, "DU/2010/1131"⟩, ⟨88, "DU/2015/1337"⟩, ⟨88, "DU/2015/1864"⟩, ⟨88, "DU/2010/1427"⟩, ⟨100, "DU/2011/112"⟩, ⟨101, "DU/2011/151"⟩, ⟨115, "DU/2011/657"⟩, ⟨116, "DU/2011/903"⟩, ⟨116, "DU/2012/1456"⟩, ⟨117, "DU/2013/21"⟩, ⟨118, "DU/2014/575"⟩, ⟨119, "DU/2014/1533"⟩, ⟨120, "DU/2014/1741"⟩, ⟨132, "DU/2015/1272"⟩, ⟨133, "DU/2015/1273"⟩, ⟨133, "DU/2015/2183"⟩, ⟨145, "DU/2015/1864"⟩, ⟨163, "DU/1974/141"⟩, ⟨164, "DU/2008/1505"⟩, ⟨165, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2015/812"⟩, ⟨3, "DU/2015/827"⟩, ⟨3, "DU/1967/220"⟩, ⟨6, "DU/2015/460"⟩, ⟨7, "DU/2015/520"⟩, ⟨8, "DU/2015/355"⟩, ⟨11, "DU/2014/1402"⟩, ⟨12, "DU/2014/1206"⟩, ⟨13, "DU/2015/553"⟩, ⟨13, "DU/1991/442"⟩, ⟨14, "DU/2012/591"⟩, ⟨15, "DU/2012/1314"⟩, ⟨19, "DU/2012/1137"⟩, ⟨37, "DU/2015/2135"⟩, ⟨37, "DU/1997/883"⟩, ⟨40, "DU/2015/121"⟩, ⟨45, "DU/2014/1191"⟩, ⟨46, "DU/2014/1815"⟩, ⟨48, "DU/2013/392"⟩, ⟨49, "DU/2014/243"⟩, ⟨49, "DU/2004/1800"⟩, ⟨65, "DU/2013/268"⟩, ⟨65, "DU/2006/1027"⟩, ⟨70, "DU/2010/679"⟩, ⟨71, "DU/2015/651"⟩, ⟨75, "DU/2014/1788"⟩, ⟨76, "DU/2015/880"⟩, ⟨88, "DU/2015/388"⟩, ⟨101, "DU/2015/155"⟩, ⟨115, "DU/2015/636"⟩, ⟨163, "DU/2014/1502"⟩, ⟨164, "DU/2014/1111"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_2281

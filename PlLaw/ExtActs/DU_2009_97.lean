import PlLaw.Ext

/-! DU/2009/97: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_97
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/230" => .obowiazujacy
  | "DU/1985/49" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/335" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1991/442" => .uchylony
  | "DU/1991/444" => .obowiazujacy
  | "DU/1993/34" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/600" => .obowiazujacy
  | "DU/1994/96" => .uchylony
  | "DU/1995/439" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1996/622" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/724" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/1178" => .uchylony
  | "DU/1999/802" => .uchylony
  | "DU/2000/1250" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2001/1409" => .uchylony
  | "DU/2001/1450" => .uchylony
  | "DU/2001/1591" => .uchylony
  | "DU/2001/18" => .obowiazujacy
  | "DU/2001/25" => .obowiazujacy
  | "DU/2001/44" => .obowiazujacy
  | "DU/2001/473" => .uchylony
  | "DU/2001/628" => .uchylony
  | "DU/2001/636" => .obowiazujacy
  | "DU/2001/679" => .uchylony
  | "DU/2001/747" => .obowiazujacy
  | "DU/2001/811" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1178" => .obowiazujacy
  | "DU/2002/1360" => .obowiazujacy
  | "DU/2002/1385" => .uchylony
  | "DU/2002/665" => .uchylony
  | "DU/2003/1002" => .uchylony
  | "DU/2003/1151" => .uchylony
  | "DU/2003/1154" => .uchylony
  | "DU/2003/1188" => .uchylony
  | "DU/2003/2275" => .uchylony
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/145" => .uchylony
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2004/1641" => .uchylony
  | "DU/2004/1667" => .uchylony
  | "DU/2004/1800" => .uchylony
  | "DU/2004/1807" => .uchylony
  | "DU/2004/1808" => .uchylony
  | "DU/2004/2087" => .uchylony
  | "DU/2004/2315" => .uchylony
  | "DU/2004/2441" => .uchylony
  | "DU/2004/2531" => .uchylony
  | "DU/2004/2681" => .uchylony
  | "DU/2004/27" => .uchylony
  | "DU/2004/287" => .obowiazujacy
  | "DU/2004/465" => .uchylony
  | "DU/2004/574" => .uchylony
  | "DU/2004/65" => .uchylony
  | "DU/2004/880" => .obowiazujacy
  | "DU/2004/881" => .obowiazujacy
  | "DU/2004/959" => .obowiazujacy
  | "DU/2005/1249" => .obowiazujacy
  | "DU/2005/1485" => .obowiazujacy
  | "DU/2005/1537" => .obowiazujacy
  | "DU/2005/1577" => .uchylony
  | "DU/2005/1947" => .uchylony
  | "DU/2005/2008" => .uchylony
  | "DU/2005/289" => .uchylony
  | "DU/2005/435" => .uchylony
  | "DU/2005/60" => .uchylony
  | "DU/2005/807" => .uchylony
  | "DU/2005/908" => .uchylony
  | "DU/2006/1042" => .obowiazujacy
  | "DU/2006/1045" => .obowiazujacy
  | "DU/2006/1118" => .uchylony
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2006/1200" => .obowiazujacy
  | "DU/2006/1217" => .uchylony
  | "DU/2006/1225" => .obowiazujacy
  | "DU/2006/127" => .obowiazujacy
  | "DU/2006/1600" => .obowiazujacy
  | "DU/2006/1636" => .uchylony
  | "DU/2006/696" => .uchylony
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/851" => .uchylony
  | "DU/2006/858" => .uchylony
  | "DU/2007/1033" => .obowiazujacy
  | "DU/2007/1095" => .uchylony
  | "DU/2007/1186" => .uchylony
  | "DU/2007/1238" => .obowiazujacy
  | "DU/2007/125" => .obowiazujacy
  | "DU/2007/215" => .uchylony
  | "DU/2007/233" => .uchylony
  | "DU/2007/251" => .uchylony
  | "DU/2007/274" => .uchylony
  | "DU/2007/276" => .uchylony
  | "DU/2007/287" => .uchylony
  | "DU/2007/331" => .obowiazujacy
  | "DU/2007/473" => .uchylony
  | "DU/2007/74" => .uchylony
  | "DU/2007/793" => .obowiazujacy
  | "DU/2007/842" => .uchylony
  | "DU/2007/874" => .uchylony
  | "DU/2007/94" => .uchylony
  | "DU/2008/1159" => .uchylony
  | "DU/2008/1464" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2008/271" => .uchylony
  | "DU/2008/888" => .obowiazujacy
  | "DU/2008/916" => .obowiazujacy
  | "DU/2008/976" => .obowiazujacy
  | "DU/2009/68" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨37, "DU/2007/793"⟩, ⟨37, "DU/2007/1238"⟩, ⟨37, "DU/2008/1505"⟩, ⟨37, "DU/1982/230"⟩, ⟨38, "DU/1985/49"⟩, ⟨41, "DU/1991/335"⟩, ⟨46, "DU/1991/400"⟩, ⟨55, "DU/1991/444"⟩, ⟨59, "DU/1993/34"⟩, ⟨61, "DU/1994/414"⟩, ⟨64, "DU/2008/746"⟩, ⟨64, "DU/1994/600"⟩, ⟨65, "DU/1995/439"⟩, ⟨76, "DU/1995/702"⟩, ⟨90, "DU/2006/1042"⟩, ⟨90, "DU/2008/1464"⟩, ⟨90, "DU/1996/622"⟩, ⟨94, "DU/1997/602"⟩, ⟨100, "DU/2008/888"⟩, ⟨100, "DU/1997/769"⟩, ⟨107, "DU/1997/724"⟩, ⟨108, "DU/1997/934"⟩, ⟨114, "DU/1997/939"⟩, ⟨117, "DU/1997/926"⟩, ⟨128, "DU/1998/887"⟩, ⟨152, "DU/2000/1250"⟩, ⟨157, "DU/2008/583"⟩, ⟨157, "DU/2008/1505"⟩, ⟨157, "DU/2001/18"⟩, ⟨158, "DU/2001/25"⟩, ⟨179, "DU/2001/44"⟩, ⟨184, "DU/2001/636"⟩, ⟨188, "DU/2007/1033"⟩, ⟨188, "DU/2001/747"⟩, ⟨190, "DU/2001/811"⟩, ⟨194, "DU/2008/1505"⟩, ⟨194, "DU/2008/1570"⟩, ⟨194, "DU/2001/1381"⟩, ⟨199, "DU/2004/959"⟩, ⟨202, "DU/2001/1371"⟩, ⟨226, "DU/2002/1112"⟩, ⟨231, "DU/2002/1178"⟩, ⟨237, "DU/2002/1360"⟩, ⟨241, "DU/2003/789"⟩, ⟨265, "DU/2006/127"⟩, ⟨265, "DU/2008/916"⟩, ⟨266, "DU/2008/976"⟩, ⟨269, "DU/2004/287"⟩, ⟨275, "DU/2006/1600"⟩, ⟨275, "DU/2007/125"⟩, ⟨279, "DU/2004/880"⟩, ⟨280, "DU/2004/881"⟩, ⟨291, "DU/2004/1546"⟩, ⟨292, "DU/2008/888"⟩, ⟨311, "DU/2006/1225"⟩, ⟨311, "DU/2006/1600"⟩, ⟨314, "DU/2005/1249"⟩, ⟨318, "DU/2005/1485"⟩, ⟨319, "DU/2005/1537"⟩, ⟨319, "DU/2006/1119"⟩, ⟨319, "DU/2007/331"⟩, ⟨338, "DU/2006/708"⟩, ⟨341, "DU/2006/1045"⟩, ⟨341, "DU/2008/899"⟩, ⟨342, "DU/2006/1200"⟩, ⟨342, "DU/2008/976"⟩, ⟨349, "DU/2007/331"⟩, ⟨364, "DU/1990/95"⟩, ⟨371, "DU/1995/702"⟩, ⟨372, "DU/1995/702"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2007/1095"⟩, ⟨0, "DU/2004/1807"⟩, ⟨37, "DU/2007/473"⟩, ⟨38, "DU/2006/851"⟩, ⟨41, "DU/2007/287"⟩, ⟨46, "DU/2009/68"⟩, ⟨47, "DU/2004/65"⟩, ⟨47, "DU/1991/442"⟩, ⟨55, "DU/2005/435"⟩, ⟨56, "DU/2004/27"⟩, ⟨59, "DU/2004/2531"⟩, ⟨60, "DU/2005/1947"⟩, ⟨60, "DU/1994/96"⟩, ⟨61, "DU/2006/1118"⟩, ⟨64, "DU/2007/274"⟩, ⟨76, "DU/2004/2681"⟩, ⟨90, "DU/2005/2008"⟩, ⟨94, "DU/2005/908"⟩, ⟨100, "DU/2007/1186"⟩, ⟨107, "DU/2003/1002"⟩, ⟨108, "DU/2004/1667"⟩, ⟨114, "DU/2002/665"⟩, ⟨117, "DU/2005/60"⟩, ⟨128, "DU/2007/74"⟩, ⟨137, "DU/2004/1641"⟩, ⟨137, "DU/1999/802"⟩, ⟨145, "DU/1999/1178"⟩, ⟨152, "DU/2004/2315"⟩, ⟨157, "DU/2007/276"⟩, ⟨179, "DU/2005/1577"⟩, ⟨182, "DU/2001/473"⟩, ⟨183, "DU/2007/251"⟩, ⟨183, "DU/2001/628"⟩, ⟨184, "DU/2004/2441"⟩, ⟨188, "DU/2006/858"⟩, ⟨189, "DU/2001/679"⟩, ⟨190, "DU/2007/233"⟩, ⟨194, "DU/2008/271"⟩, ⟨199, "DU/2001/1409"⟩, ⟨199, "DU/2004/465"⟩, ⟨199, "DU/2004/1808"⟩, ⟨202, "DU/2007/874"⟩, ⟨218, "DU/2001/1450"⟩, ⟨226, "DU/2006/696"⟩, ⟨237, "DU/2004/2087"⟩, ⟨240, "DU/2002/1385"⟩, ⟨241, "DU/2007/94"⟩, ⟨244, "DU/2003/1151"⟩, ⟨251, "DU/2003/1154"⟩, ⟨260, "DU/2008/1159"⟩, ⟨260, "DU/2003/1188"⟩, ⟨265, "DU/2004/145"⟩, ⟨266, "DU/2003/2275"⟩, ⟨266, "DU/2007/215"⟩, ⟨269, "DU/2007/842"⟩, ⟨275, "DU/2004/574"⟩, ⟨275, "DU/2005/807"⟩, ⟨292, "DU/2004/1808"⟩, ⟨292, "DU/2006/1636"⟩, ⟨301, "DU/2004/1800"⟩, ⟨311, "DU/2005/289"⟩, ⟨319, "DU/2006/1217"⟩, ⟨360, "DU/1999/1178"⟩, ⟨364, "DU/2001/1591"⟩, ⟨371, "DU/2004/2681"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_97

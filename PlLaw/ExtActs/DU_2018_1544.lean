import PlLaw.Ext

/-! DU/2018/1544: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_1544
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1996/491" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/580" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1083" => .uchylony
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2002/1007" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/622" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/709" => .obowiazujacy
  | "DU/2007/1378" => .obowiazujacy
  | "DU/2010/1131" => .obowiazujacy
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2011/151" => .obowiazujacy
  | "DU/2011/235" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2011/696" => .obowiazujacy
  | "DU/2011/814" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2014/1146" => .obowiazujacy
  | "DU/2014/1863" => .obowiazujacy
  | "DU/2014/498" => .obowiazujacy
  | "DU/2015/1274" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2015/881" => .obowiazujacy
  | "DU/2015/978" => .obowiazujacy
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2016/195" => .obowiazujacy
  | "DU/2016/2261" => .obowiazujacy
  | "DU/2017/2217" => .obowiazujacy
  | "DU/2017/2422" => .obowiazujacy
  | "DU/2017/599" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/647" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/1579"⟩, ⟨22, "DU/1960/168"⟩, ⟨23, "DU/1964/296"⟩, ⟨24, "DU/1990/179"⟩, ⟨30, "DU/1990/462"⟩, ⟨32, "DU/1996/491"⟩, ⟨38, "DU/1997/152"⟩, ⟨39, "DU/1997/602"⟩, ⟨40, "DU/1997/769"⟩, ⟨41, "DU/1997/926"⟩, ⟨44, "DU/1997/943"⟩, ⟨45, "DU/1998/887"⟩, ⟨46, "DU/1999/636"⟩, ⟨47, "DU/2000/580"⟩, ⟨52, "DU/2000/1037"⟩, ⟨55, "DU/2001/1070"⟩, ⟨59, "DU/2001/1353"⟩, ⟨60, "DU/2001/1371"⟩, ⟨63, "DU/2001/1381"⟩, ⟨66, "DU/2002/676"⟩, ⟨73, "DU/2002/1007"⟩, ⟨74, "DU/2003/535"⟩, ⟨75, "DU/2003/717"⟩, ⟨76, "DU/2003/2255"⟩, ⟨79, "DU/2004/622"⟩, ⟨86, "DU/2004/2135"⟩, ⟨87, "DU/2005/565"⟩, ⟨180, "DU/2006/708"⟩, ⟨186, "DU/2006/709"⟩, ⟨193, "DU/2006/1410"⟩, ⟨194, "DU/2007/1378"⟩, ⟨197, "DU/2012/855"⟩, ⟨198, "DU/2010/1427"⟩, ⟨203, "DU/2011/151"⟩, ⟨206, "DU/2011/235"⟩, ⟨209, "DU/2011/814"⟩, ⟨210, "DU/2011/657"⟩, ⟨214, "DU/2011/696"⟩, ⟨215, "DU/2011/887"⟩, ⟨216, "DU/2011/1039"⟩, ⟨217, "DU/2013/21"⟩, ⟨219, "DU/2014/498"⟩, ⟨220, "DU/2014/1146"⟩, ⟨221, "DU/2014/1863"⟩, ⟨224, "DU/2015/478"⟩, ⟨225, "DU/2015/978"⟩, ⟨226, "DU/2015/881"⟩, ⟨227, "DU/2015/1274"⟩, ⟨228, "DU/2016/195"⟩, ⟨232, "DU/2016/1947"⟩, ⟨238, "DU/2016/2261"⟩, ⟨239, "DU/2017/599"⟩, ⟨240, "DU/2017/2217"⟩, ⟨241, "DU/2017/2422"⟩, ⟨242, "DU/2018/138"⟩, ⟨248, "DU/2018/647"⟩, ⟨252, "DU/2003/2255"⟩, ⟨254, "DU/2007/1378"⟩, ⟨255, "DU/2011/235"⟩, ⟨256, "DU/2014/1863"⟩, ⟨257, "DU/2016/195"⟩, ⟨258, "DU/2018/647"⟩, ⟨270, "DU/2010/1131"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨58, "DU/2001/1083"⟩, ⟨80, "DU/2004/1001"⟩, ⟨253, "DU/2004/1001"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_1544

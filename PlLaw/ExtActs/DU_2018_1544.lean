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
  | "DU/2003/717" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/622" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/709" => .obowiazujacy
  | "DU/2007/1378" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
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
  | "DU/2014/1146" => .obowiazujacy
  | "DU/2014/183" => .obowiazujacy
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
def okRefs : List ExtRef := [⟨0, "DU/2016/1579"⟩, ⟨1, "DU/1960/168"⟩, ⟨1, "DU/1996/491"⟩, ⟨1, "DU/1997/602"⟩, ⟨1, "DU/1998/887"⟩, ⟨1, "DU/2000/1037"⟩, ⟨1, "DU/2001/1371"⟩, ⟨1, "DU/2002/1007"⟩, ⟨1, "DU/2003/2255"⟩, ⟨1, "DU/2004/2135"⟩, ⟨1, "DU/2006/708"⟩, ⟨1, "DU/2007/1378"⟩, ⟨1, "DU/2011/151"⟩, ⟨1, "DU/2011/657"⟩, ⟨1, "DU/2011/887"⟩, ⟨1, "DU/2014/183"⟩, ⟨1, "DU/2014/1146"⟩, ⟨1, "DU/2015/478"⟩, ⟨22, "DU/1960/168"⟩, ⟨23, "DU/1964/296"⟩, ⟨24, "DU/1990/179"⟩, ⟨30, "DU/1990/462"⟩, ⟨32, "DU/1996/491"⟩, ⟨38, "DU/1997/152"⟩, ⟨39, "DU/1997/602"⟩, ⟨40, "DU/1997/769"⟩, ⟨41, "DU/1997/926"⟩, ⟨41, "DU/2016/1579"⟩, ⟨43, "DU/1997/943"⟩, ⟨44, "DU/1998/887"⟩, ⟨45, "DU/1999/636"⟩, ⟨46, "DU/2000/580"⟩, ⟨51, "DU/2000/1037"⟩, ⟨54, "DU/2001/1070"⟩, ⟨57, "DU/2001/1353"⟩, ⟨58, "DU/2001/1371"⟩, ⟨61, "DU/2001/1381"⟩, ⟨64, "DU/2002/676"⟩, ⟨71, "DU/2002/1007"⟩, ⟨73, "DU/2003/717"⟩, ⟨74, "DU/2003/2255"⟩, ⟨77, "DU/2004/622"⟩, ⟨84, "DU/2004/2135"⟩, ⟨85, "DU/2005/565"⟩, ⟨92, "DU/2002/676"⟩, ⟨92, "DU/2009/1240"⟩, ⟨178, "DU/2006/708"⟩, ⟨184, "DU/2006/709"⟩, ⟨191, "DU/2006/1410"⟩, ⟨192, "DU/2007/1378"⟩, ⟨195, "DU/2012/855"⟩, ⟨196, "DU/2010/1427"⟩, ⟨201, "DU/2011/151"⟩, ⟨204, "DU/2011/235"⟩, ⟨207, "DU/2011/814"⟩, ⟨208, "DU/2011/657"⟩, ⟨212, "DU/2011/696"⟩, ⟨213, "DU/2011/887"⟩, ⟨214, "DU/2011/1039"⟩, ⟨217, "DU/2014/498"⟩, ⟨217, "DU/2014/1146"⟩, ⟨217, "DU/2016/1579"⟩, ⟨218, "DU/2014/1863"⟩, ⟨221, "DU/2015/478"⟩, ⟨222, "DU/2015/978"⟩, ⟨223, "DU/2015/881"⟩, ⟨224, "DU/2015/1274"⟩, ⟨225, "DU/2016/195"⟩, ⟨229, "DU/2016/1947"⟩, ⟨235, "DU/2016/2261"⟩, ⟨236, "DU/2017/599"⟩, ⟨237, "DU/2017/2217"⟩, ⟨237, "DU/2017/2422"⟩, ⟨238, "DU/2018/138"⟩, ⟨244, "DU/2018/647"⟩, ⟨248, "DU/2003/2255"⟩, ⟨250, "DU/2007/1378"⟩, ⟨251, "DU/2011/235"⟩, ⟨252, "DU/2014/1863"⟩, ⟨253, "DU/2016/195"⟩, ⟨265, "DU/2010/1131"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨56, "DU/2001/1083"⟩, ⟨78, "DU/2004/1001"⟩, ⟨249, "DU/2004/1001"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_1544

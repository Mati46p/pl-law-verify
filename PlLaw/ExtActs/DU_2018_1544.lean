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
def okRefs : List ExtRef := [⟨0, "DU/2016/1579"⟩, ⟨1, "DU/1960/168"⟩, ⟨1, "DU/1996/491"⟩, ⟨1, "DU/1997/602"⟩, ⟨1, "DU/1998/887"⟩, ⟨1, "DU/2000/1037"⟩, ⟨1, "DU/2001/1371"⟩, ⟨1, "DU/2002/1007"⟩, ⟨1, "DU/2003/2255"⟩, ⟨1, "DU/2004/2135"⟩, ⟨1, "DU/2006/708"⟩, ⟨1, "DU/2007/1378"⟩, ⟨1, "DU/2011/151"⟩, ⟨1, "DU/2011/657"⟩, ⟨1, "DU/2011/887"⟩, ⟨1, "DU/2014/183"⟩, ⟨1, "DU/2014/1146"⟩, ⟨1, "DU/2015/478"⟩, ⟨22, "DU/1960/168"⟩, ⟨23, "DU/1964/296"⟩, ⟨24, "DU/1990/179"⟩, ⟨30, "DU/1990/462"⟩, ⟨32, "DU/1996/491"⟩, ⟨38, "DU/1997/152"⟩, ⟨39, "DU/1997/602"⟩, ⟨40, "DU/1997/769"⟩, ⟨41, "DU/1997/926"⟩, ⟨41, "DU/2016/1579"⟩, ⟨43, "DU/1997/943"⟩, ⟨44, "DU/1998/887"⟩, ⟨45, "DU/1999/636"⟩, ⟨46, "DU/2000/580"⟩, ⟨51, "DU/2000/1037"⟩, ⟨54, "DU/2001/1070"⟩, ⟨57, "DU/2001/1353"⟩, ⟨58, "DU/2001/1371"⟩, ⟨61, "DU/2001/1381"⟩, ⟨64, "DU/2002/676"⟩, ⟨71, "DU/2002/1007"⟩, ⟨73, "DU/2003/717"⟩, ⟨74, "DU/2003/2255"⟩, ⟨77, "DU/2004/622"⟩, ⟨84, "DU/2004/2135"⟩, ⟨85, "DU/2005/565"⟩, ⟨92, "DU/2002/676"⟩, ⟨92, "DU/2009/1240"⟩, ⟨114, "DU/2006/708"⟩, ⟨120, "DU/2006/709"⟩, ⟨127, "DU/2006/1410"⟩, ⟨128, "DU/2007/1378"⟩, ⟨131, "DU/2012/855"⟩, ⟨132, "DU/2010/1427"⟩, ⟨137, "DU/2011/151"⟩, ⟨140, "DU/2011/235"⟩, ⟨143, "DU/2011/814"⟩, ⟨144, "DU/2011/657"⟩, ⟨148, "DU/2011/696"⟩, ⟨149, "DU/2011/887"⟩, ⟨150, "DU/2011/1039"⟩, ⟨153, "DU/2014/498"⟩, ⟨153, "DU/2014/1146"⟩, ⟨153, "DU/2016/1579"⟩, ⟨154, "DU/2014/1863"⟩, ⟨157, "DU/2015/478"⟩, ⟨158, "DU/2015/978"⟩, ⟨159, "DU/2015/881"⟩, ⟨160, "DU/2015/1274"⟩, ⟨161, "DU/2016/195"⟩, ⟨165, "DU/2016/1947"⟩, ⟨171, "DU/2016/2261"⟩, ⟨172, "DU/2017/599"⟩, ⟨173, "DU/2017/2217"⟩, ⟨173, "DU/2017/2422"⟩, ⟨174, "DU/2018/138"⟩, ⟨180, "DU/2018/647"⟩, ⟨184, "DU/2003/2255"⟩, ⟨186, "DU/2007/1378"⟩, ⟨187, "DU/2011/235"⟩, ⟨188, "DU/2014/1863"⟩, ⟨189, "DU/2016/195"⟩, ⟨201, "DU/2010/1131"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨56, "DU/2001/1083"⟩, ⟨78, "DU/2004/1001"⟩, ⟨185, "DU/2004/1001"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_1544

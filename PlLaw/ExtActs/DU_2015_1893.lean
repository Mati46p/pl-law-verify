import PlLaw.Ext

/-! DU/2015/1893: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1893
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/230" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1998/930" => .obowiazujacy
  | "DU/2001/1083" => .uchylony
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2001/1450" => .uchylony
  | "DU/2001/18" => .obowiazujacy
  | "DU/2001/353" => .obowiazujacy
  | "DU/2001/44" => .obowiazujacy
  | "DU/2001/679" => .uchylony
  | "DU/2001/747" => .obowiazujacy
  | "DU/2001/761" => .obowiazujacy
  | "DU/2001/86" => .obowiazujacy
  | "DU/2002/1007" => .obowiazujacy
  | "DU/2002/110" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1178" => .obowiazujacy
  | "DU/2002/2052" => .uchylony
  | "DU/2003/1154" => .uchylony
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/1800" => .uchylony
  | "DU/2004/1807" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/386" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2004/622" => .obowiazujacy
  | "DU/2004/872" => .uchylony
  | "DU/2004/897" => .obowiazujacy
  | "DU/2004/95" => .obowiazujacy
  | "DU/2005/1411" => .obowiazujacy
  | "DU/2005/1414" => .obowiazujacy
  | "DU/2005/1485" => .obowiazujacy
  | "DU/2005/1494" => .uchylony
  | "DU/2006/1045" => .obowiazujacy
  | "DU/2006/1225" => .obowiazujacy
  | "DU/2006/127" => .obowiazujacy
  | "DU/2006/1539" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2007/1033" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2010/278" => .uchylony
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2011/13" => .obowiazujacy
  | "DU/2011/1367" => .obowiazujacy
  | "DU/2011/1385" => .obowiazujacy
  | "DU/2011/151" => .obowiazujacy
  | "DU/2011/529" => .obowiazujacy
  | "DU/2011/789" => .obowiazujacy
  | "DU/2012/1512" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨63, "DU/1982/230"⟩, ⟨64, "DU/1991/350"⟩, ⟨75, "DU/1994/591"⟩, ⟨76, "DU/1995/439"⟩, ⟨79, "DU/1995/702"⟩, ⟨80, "DU/1997/152"⟩, ⟨81, "DU/1997/348"⟩, ⟨87, "DU/1997/602"⟩, ⟨90, "DU/1997/769"⟩, ⟨91, "DU/1998/887"⟩, ⟨92, "DU/1998/930"⟩, ⟨101, "DU/2001/18"⟩, ⟨102, "DU/2001/44"⟩, ⟨103, "DU/2001/86"⟩, ⟨106, "DU/2001/353"⟩, ⟨107, "DU/2001/761"⟩, ⟨108, "DU/2001/747"⟩, ⟨112, "DU/2002/110"⟩, ⟨116, "DU/2001/1371"⟩, ⟨124, "DU/2002/1007"⟩, ⟨125, "DU/2002/1112"⟩, ⟨129, "DU/2002/1178"⟩, ⟨131, "DU/2003/789"⟩, ⟨133, "DU/2004/95"⟩, ⟨136, "DU/2004/386"⟩, ⟨139, "DU/2004/593"⟩, ⟨142, "DU/2004/622"⟩, ⟨144, "DU/2004/897"⟩, ⟨148, "DU/2004/2135"⟩, ⟨149, "DU/2005/1411"⟩, ⟨150, "DU/2005/1414"⟩, ⟨154, "DU/2005/1485"⟩, ⟨155, "DU/2006/127"⟩, ⟨158, "DU/2006/1045"⟩, ⟨161, "DU/2006/1225"⟩, ⟨164, "DU/2006/1539"⟩, ⟨165, "DU/2006/1635"⟩, ⟨166, "DU/2007/1033"⟩, ⟨167, "DU/2009/11"⟩, ⟨179, "DU/2011/13"⟩, ⟨187, "DU/2011/151"⟩, ⟨191, "DU/2011/529"⟩, ⟨196, "DU/2011/789"⟩, ⟨197, "DU/2011/1039"⟩, ⟨198, "DU/2011/1175"⟩, ⟨202, "DU/2011/1367"⟩, ⟨205, "DU/2011/1385"⟩, ⟨208, "DU/2012/1512"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2004/1807"⟩, ⟨109, "DU/2001/679"⟩, ⟨115, "DU/2001/1083"⟩, ⟨121, "DU/2001/1450"⟩, ⟨130, "DU/2002/2052"⟩, ⟨132, "DU/2003/1154"⟩, ⟨143, "DU/2004/872"⟩, ⟨145, "DU/2004/1800"⟩, ⟨153, "DU/2005/1494"⟩, ⟨176, "DU/2010/278"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1893

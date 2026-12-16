import PlLaw.Ext

/-! DU/2011/1016: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_1016
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1967/220" => .uchylony
  | "DU/1983/173" => .obowiazujacy
  | "DU/1983/207" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/178" => .uchylony
  | "DU/1991/31" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/740" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/884" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/1178" => .uchylony
  | "DU/1999/930" => .obowiazujacy
  | "DU/2001/353" => .obowiazujacy
  | "DU/2001/43" => .obowiazujacy
  | "DU/2001/628" => .uchylony
  | "DU/2002/110" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1178" => .obowiazujacy
  | "DU/2002/1671" => .uchylony
  | "DU/2003/1188" => .uchylony
  | "DU/2003/1299" => .uchylony
  | "DU/2003/1750" => .uchylony
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/1205" => .obowiazujacy
  | "DU/2004/1207" => .obowiazujacy
  | "DU/2004/1800" => .uchylony
  | "DU/2004/1807" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/386" => .obowiazujacy
  | "DU/2004/76" => .obowiazujacy
  | "DU/2004/94" => .uchylony
  | "DU/2004/962" => .uchylony
  | "DU/2005/1468" => .uchylony
  | "DU/2005/1494" => .uchylony
  | "DU/2005/1495" => .uchylony
  | "DU/2006/1225" => .obowiazujacy
  | "DU/2006/1539" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2006/379" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2007/1033" => .obowiazujacy
  | "DU/2007/1378" => .obowiazujacy
  | "DU/2007/343" => .obowiazujacy
  | "DU/2007/589" => .obowiazujacy
  | "DU/2008/1656" => .obowiazujacy
  | "DU/2008/274" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2009/1241" => .obowiazujacy
  | "DU/2009/1323" => .uchylony
  | "DU/2009/666" => .obowiazujacy
  | "DU/2009/799" => .obowiazujacy
  | "DU/2010/530" => .obowiazujacy
  | "DU/2010/857" => .obowiazujacy
  | "DU/2011/112" => .obowiazujacy
  | "DU/2011/235" => .obowiazujacy
  | "DU/2011/690" => .uchylony
  | "DU/2011/780" => .obowiazujacy
  | "DU/2011/897" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1995/702"⟩, ⟨46, "DU/1983/173"⟩, ⟨47, "DU/1983/207"⟩, ⟨50, "DU/1990/179"⟩, ⟨51, "DU/1990/462"⟩, ⟨52, "DU/1991/31"⟩, ⟨56, "DU/1991/400"⟩, ⟨57, "DU/1995/439"⟩, ⟨58, "DU/1997/602"⟩, ⟨62, "DU/1997/740"⟩, ⟨63, "DU/1997/776"⟩, ⟨66, "DU/1997/934"⟩, ⟨67, "DU/1997/884"⟩, ⟨68, "DU/1997/926"⟩, ⟨69, "DU/1998/887"⟩, ⟨76, "DU/1999/930"⟩, ⟨78, "DU/2001/43"⟩, ⟨79, "DU/2001/353"⟩, ⟨81, "DU/2002/110"⟩, ⟨82, "DU/2002/1112"⟩, ⟨85, "DU/2002/1178"⟩, ⟨93, "DU/2003/2255"⟩, ⟨94, "DU/2004/76"⟩, ⟨101, "DU/2004/386"⟩, ⟨103, "DU/2004/1205"⟩, ⟨104, "DU/2004/1207"⟩, ⟨115, "DU/2004/2135"⟩, ⟨153, "DU/2006/379"⟩, ⟨154, "DU/2006/708"⟩, ⟨155, "DU/2006/1225"⟩, ⟨161, "DU/2006/1539"⟩, ⟨162, "DU/2006/1635"⟩, ⟨165, "DU/2007/343"⟩, ⟨166, "DU/2007/589"⟩, ⟨167, "DU/2007/1033"⟩, ⟨168, "DU/2007/1378"⟩, ⟨169, "DU/2008/274"⟩, ⟨170, "DU/2009/11"⟩, ⟨173, "DU/2008/1656"⟩, ⟨176, "DU/2009/666"⟩, ⟨181, "DU/2009/799"⟩, ⟨182, "DU/2009/1241"⟩, ⟨184, "DU/2010/530"⟩, ⟨187, "DU/2010/857"⟩, ⟨188, "DU/2011/112"⟩, ⟨192, "DU/2011/235"⟩, ⟨194, "DU/2011/780"⟩, ⟨195, "DU/2011/897"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨45, "DU/1967/220"⟩, ⟨55, "DU/1991/178"⟩, ⟨77, "DU/1999/1178"⟩, ⟨80, "DU/2001/628"⟩, ⟨86, "DU/2002/1671"⟩, ⟨87, "DU/2003/1188"⟩, ⟨91, "DU/2003/1299"⟩, ⟨92, "DU/2003/1750"⟩, ⟨95, "DU/2004/94"⟩, ⟨102, "DU/2004/962"⟩, ⟨107, "DU/2004/1001"⟩, ⟨108, "DU/2004/1807"⟩, ⟨112, "DU/2004/1800"⟩, ⟨126, "DU/2005/1494"⟩, ⟨130, "DU/2005/1495"⟩, ⟨152, "DU/2005/1468"⟩, ⟨183, "DU/2009/1323"⟩, ⟨193, "DU/2011/690"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_1016

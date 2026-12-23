import PlLaw.Ext

/-! DU/2006/708: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_708
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1981/101" => .obowiazujacy
  | "DU/1984/24" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/255" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1993/34" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1997/604" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/883" => .uchylony
  | "DU/1998/1016" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2002/361" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2010/857" => .obowiazujacy
  | "DU/2011/235" => .obowiazujacy
  | "DU/2011/696" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2013/628" => .obowiazujacy
  | "DU/2014/616" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/125" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2019/53" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2021/2333" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨12, "DU/1997/553"⟩, ⟨16, "DU/1997/553"⟩, ⟨17, "DU/1997/553"⟩, ⟨17, "DU/2005/1538"⟩, ⟨18, "DU/1997/604"⟩, ⟨19, "DU/1999/930"⟩, ⟨20, "DU/2010/857"⟩, ⟨21, "DU/2011/696"⟩, ⟨23, "DU/1997/679"⟩, ⟨24, "DU/1990/255"⟩, ⟨27, "DU/1997/553"⟩, ⟨35, "DU/2020/2320"⟩, ⟨64, "DU/1998/1016"⟩, ⟨92, "DU/1997/555"⟩, ⟨92, "DU/1997/557"⟩, ⟨93, "DU/1997/555"⟩, ⟨113, "DU/1997/555"⟩, ⟨119, "DU/2013/628"⟩, ⟨154, "DU/1997/555"⟩, ⟨172, "DU/1997/555"⟩, ⟨180, "DU/2013/628"⟩, ⟨181, "DU/2013/628"⟩, ⟨182, "DU/2013/628"⟩, ⟨187, "DU/2002/1679"⟩, ⟨188, "DU/1997/553"⟩, ⟨210, "DU/1997/555"⟩, ⟨212, "DU/2018/646"⟩, ⟨215, "DU/1997/555"⟩, ⟨216, "DU/1997/555"⟩, ⟨223, "DU/1997/555"⟩, ⟨224, "DU/1997/555"⟩, ⟨227, "DU/1997/555"⟩, ⟨229, "DU/1997/555"⟩, ⟨233, "DU/1997/555"⟩, ⟨238, "DU/2024/1221"⟩, ⟨239, "DU/2012/1529"⟩, ⟨240, "DU/2002/1204"⟩, ⟨264, "DU/2024/1221"⟩, ⟨265, "DU/2024/1221"⟩, ⟨275, "DU/1997/555"⟩, ⟨291, "DU/2019/125"⟩, ⟨324, "DU/2000/1099"⟩, ⟨327, "DU/2005/1538"⟩, ⟨346, "DU/1964/93"⟩, ⟨350, "DU/2019/53"⟩, ⟨369, "DU/1981/101"⟩, ⟨374, "DU/1993/34"⟩, ⟨375, "DU/1984/24"⟩, ⟨421, "DU/1997/679"⟩, ⟨473, "DU/1997/555"⟩, ⟨479, "DU/1997/555"⟩, ⟨522, "DU/1997/555"⟩, ⟨526, "DU/2018/646"⟩, ⟨527, "DU/2019/2019"⟩, ⟨528, "DU/1960/168"⟩, ⟨537, "DU/1998/1016"⟩, ⟨584, "DU/1974/141"⟩, ⟨589, "DU/1974/141"⟩, ⟨604, "DU/2014/616"⟩, ⟨608, "DU/1974/141"⟩, ⟨613, "DU/1974/141"⟩, ⟨667, "DU/1997/679"⟩, ⟨676, "DU/1997/679"⟩, ⟨709, "DU/1997/679"⟩, ⟨734, "DU/1998/887"⟩, ⟨737, "DU/1998/1118"⟩, ⟨744, "DU/1998/1118"⟩, ⟨746, "DU/1974/141"⟩, ⟨812, "DU/2002/361"⟩, ⟨844, "DU/2021/2333"⟩, ⟨931, "DU/2021/2333"⟩, ⟨932, "DU/2021/2333"⟩, ⟨933, "DU/2021/2333"⟩, ⟨938, "DU/2021/2333"⟩, ⟨939, "DU/2021/2333"⟩, ⟨943, "DU/2021/2333"⟩, ⟨944, "DU/2021/2333"⟩, ⟨945, "DU/2021/2333"⟩, ⟨953, "DU/1994/214"⟩, ⟨995, "DU/1998/1118"⟩, ⟨998, "DU/1974/141"⟩, ⟨999, "DU/1974/141"⟩, ⟨1001, "DU/1974/141"⟩, ⟨1002, "DU/1974/141"⟩, ⟨1003, "DU/1974/141"⟩, ⟨1005, "DU/1974/141"⟩, ⟨1006, "DU/1974/141"⟩, ⟨1007, "DU/2003/2255"⟩, ⟨1008, "DU/1974/141"⟩, ⟨1015, "DU/1999/636"⟩, ⟨1020, "DU/2011/235"⟩, ⟨1042, "DU/1999/636"⟩, ⟨1322, "DU/1997/555"⟩, ⟨1344, "DU/1997/555"⟩, ⟨1435, "DU/2002/676"⟩, ⟨1444, "DU/2002/676"⟩, ⟨1445, "DU/1990/179"⟩, ⟨1446, "DU/1990/462"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨310, "DU/1997/883"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_708

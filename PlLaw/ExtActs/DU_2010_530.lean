import PlLaw.Ext

/-! DU/2010/530: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2010_530
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/85" => .uchylony
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/442" => .uchylony
  | "DU/1995/59" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1999/95" => .uchylony
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2000/1216" => .uchylony
  | "DU/2001/1081" => .uchylony
  | "DU/2001/298" => .uchylony
  | "DU/2002/1661" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2002/665" => .uchylony
  | "DU/2002/676" => .obowiazujacy
  | "DU/2003/1151" => .uchylony
  | "DU/2003/424" => .uchylony
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2004/1712" => .uchylony
  | "DU/2004/1800" => .uchylony
  | "DU/2004/1807" => .uchylony
  | "DU/2004/2407" => .obowiazujacy
  | "DU/2004/65" => .uchylony
  | "DU/2005/1314" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1631" => .uchylony
  | "DU/2005/1997" => .uchylony
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2006/625" => .uchylony
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/993" => .uchylony
  | "DU/2007/1095" => .uchylony
  | "DU/2007/1378" => .obowiazujacy
  | "DU/2007/1701" => .uchylony
  | "DU/2007/277" => .uchylony
  | "DU/2008/1315" => .obowiazujacy
  | "DU/2008/1502" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2009/33" => .obowiazujacy
  | "DU/2009/7" => .uchylony
  | "DU/2009/800" => .obowiazujacy
  | "DU/2009/817" => .obowiazujacy
  | "DU/2010/154" => .uchylony
  | "DU/2010/276" => .uchylony
  | "DU/2010/284" => .uchylony
  | "DU/2010/66" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨60, "DU/1964/93"⟩, ⟨60, "DU/2009/33"⟩, ⟨60, "DU/2009/800"⟩, ⟨60, "DU/2009/817"⟩, ⟨60, "DU/2007/1378"⟩, ⟨61, "DU/2007/1378"⟩, ⟨64, "DU/1997/939"⟩, ⟨80, "DU/1997/939"⟩, ⟨110, "DU/1997/939"⟩, ⟨113, "DU/1964/296"⟩, ⟨165, "DU/2007/1378"⟩, ⟨223, "DU/2002/1679"⟩, ⟨223, "DU/2004/2407"⟩, ⟨223, "DU/2005/1314"⟩, ⟨228, "DU/1997/939"⟩, ⟨232, "DU/2002/676"⟩, ⟨233, "DU/1990/179"⟩, ⟨239, "DU/2006/1119"⟩, ⟨240, "DU/2008/1315"⟩, ⟨240, "DU/2008/1502"⟩, ⟨240, "DU/2008/1505"⟩, ⟨240, "DU/1995/59"⟩, ⟨241, "DU/2006/708"⟩, ⟨242, "DU/1990/462"⟩, ⟨246, "DU/2002/1679"⟩, ⟨260, "DU/2002/1679"⟩, ⟨358, "DU/1997/348"⟩, ⟨359, "DU/1997/939"⟩, ⟨363, "DU/2000/1099"⟩, ⟨364, "DU/2002/1661"⟩, ⟨365, "DU/2010/66"⟩, ⟨366, "DU/2004/1546"⟩, ⟨368, "DU/2005/1538"⟩, ⟨369, "DU/2009/33"⟩, ⟨369, "DU/2009/800"⟩, ⟨369, "DU/2009/817"⟩, ⟨369, "DU/2007/1378"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨16, "DU/2007/1095"⟩, ⟨16, "DU/2004/1807"⟩, ⟨32, "DU/2004/1807"⟩, ⟨34, "DU/2004/1807"⟩, ⟨60, "DU/2009/7"⟩, ⟨62, "DU/2001/1081"⟩, ⟨64, "DU/2002/665"⟩, ⟨232, "DU/2010/154"⟩, ⟨233, "DU/2007/277"⟩, ⟨234, "DU/2004/1712"⟩, ⟨234, "DU/2001/298"⟩, ⟨235, "DU/2004/65"⟩, ⟨235, "DU/1991/442"⟩, ⟨236, "DU/2010/276"⟩, ⟨236, "DU/2000/1216"⟩, ⟨240, "DU/2007/1701"⟩, ⟨242, "DU/2005/1997"⟩, ⟨262, "DU/2006/993"⟩, ⟨262, "DU/1974/85"⟩, ⟨305, "DU/2005/1631"⟩, ⟨305, "DU/1999/95"⟩, ⟨343, "DU/2004/1807"⟩, ⟨358, "DU/2006/625"⟩, ⟨359, "DU/2002/665"⟩, ⟨363, "DU/2010/284"⟩, ⟨365, "DU/2003/1151"⟩, ⟨367, "DU/2004/1800"⟩, ⟨369, "DU/2009/7"⟩, ⟨385, "DU/2003/424"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_530

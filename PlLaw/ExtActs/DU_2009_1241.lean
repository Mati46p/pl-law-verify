import PlLaw.Ext

/-! DU/2009/1241: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_1241
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1966/151" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1981/122" => .obowiazujacy
  | "DU/1982/228" => .uchylony
  | "DU/1985/49" => .obowiazujacy
  | "DU/1985/90" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/18" => .uchylony
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/408" => .uchylony
  | "DU/1991/425" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/1992/428" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1994/83" => .obowiazujacy
  | "DU/1995/420" => .uchylony
  | "DU/1995/433" => .obowiazujacy
  | "DU/1995/78" => .obowiazujacy
  | "DU/1996/404" => .uchylony
  | "DU/1996/405" => .uchylony
  | "DU/1996/492" => .obowiazujacy
  | "DU/1996/493" => .uchylony
  | "DU/1996/561" => .obowiazujacy
  | "DU/1997/1080" => .obowiazujacy
  | "DU/1997/43" => .obowiazujacy
  | "DU/1997/469" => .uchylony
  | "DU/1997/753" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/777" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/940" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/1014" => .uchylony
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1998/930" => .obowiazujacy
  | "DU/1999/1255" => .obowiazujacy
  | "DU/1999/802" => .uchylony
  | "DU/1999/930" => .obowiazujacy
  | "DU/2000/1158" => .obowiazujacy
  | "DU/2000/306" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1082" => .uchylony
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2001/804" => .uchylony
  | "DU/2002/2052" => .uchylony
  | "DU/2002/676" => .obowiazujacy
  | "DU/2003/1143" => .obowiazujacy
  | "DU/2003/1299" => .uchylony
  | "DU/2003/1323" => .uchylony
  | "DU/2003/1966" => .uchylony
  | "DU/2003/789" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/1206" => .obowiazujacy
  | "DU/2004/177" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/287" => .obowiazujacy
  | "DU/2004/386" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2005/114" => .obowiazujacy
  | "DU/2005/1365" => .uchylony
  | "DU/2005/141" => .obowiazujacy
  | "DU/2005/2104" => .uchylony
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1121" => .obowiazujacy
  | "DU/2006/1381" => .obowiazujacy
  | "DU/2006/1537" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2007/1031" => .obowiazujacy
  | "DU/2007/331" => .obowiazujacy
  | "DU/2007/789" => .uchylony
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2008/1458" => .obowiazujacy
  | "DU/2008/1459" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2008/634" => .obowiazujacy
  | "DU/2009/101" => .uchylony
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/308" => .obowiazujacy
  | "DU/2009/619" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2009/1240"⟩, ⟨3, "DU/1966/151"⟩, ⟨7, "DU/1974/141"⟩, ⟨8, "DU/1981/122"⟩, ⟨12, "DU/1985/49"⟩, ⟨13, "DU/1985/90"⟩, ⟨16, "DU/1989/163"⟩, ⟨23, "DU/1990/95"⟩, ⟨33, "DU/1990/179"⟩, ⟨38, "DU/1990/462"⟩, ⟨43, "DU/1991/350"⟩, ⟨58, "DU/1991/425"⟩, ⟨65, "DU/1991/444"⟩, ⟨66, "DU/1991/464"⟩, ⟨69, "DU/1992/86"⟩, ⟨83, "DU/1992/428"⟩, ⟨94, "DU/1994/83"⟩, ⟨95, "DU/1994/163"⟩, ⟨96, "DU/1994/591"⟩, ⟨97, "DU/1994/627"⟩, ⟨103, "DU/1995/78"⟩, ⟨120, "DU/1996/492"⟩, ⟨123, "DU/1996/561"⟩, ⟨127, "DU/1997/43"⟩, ⟨136, "DU/1997/769"⟩, ⟨137, "DU/1997/753"⟩, ⟨141, "DU/1997/777"⟩, ⟨142, "DU/1997/940"⟩, ⟨143, "DU/1997/926"⟩, ⟨144, "DU/1997/943"⟩, ⟨145, "DU/1997/1080"⟩, ⟨146, "DU/1998/576"⟩, ⟨155, "DU/1998/578"⟩, ⟨165, "DU/1998/887"⟩, ⟨166, "DU/1998/930"⟩, ⟨168, "DU/1999/930"⟩, ⟨169, "DU/1999/1255"⟩, ⟨178, "DU/2000/306"⟩, ⟨191, "DU/2000/718"⟩, ⟨193, "DU/2001/1070"⟩, ⟨195, "DU/2001/1353"⟩, ⟨196, "DU/2002/676"⟩, ⟨198, "DU/2003/789"⟩, ⟨201, "DU/2003/873"⟩, ⟨206, "DU/2003/1143"⟩, ⟨218, "DU/2004/287"⟩, ⟨220, "DU/2004/593"⟩, ⟨221, "DU/2004/880"⟩, ⟨222, "DU/2004/2135"⟩, ⟨223, "DU/2005/114"⟩, ⟨233, "DU/2005/141"⟩, ⟨238, "DU/2005/565"⟩, ⟨243, "DU/2006/708"⟩, ⟨246, "DU/2006/1121"⟩, ⟨270, "DU/2006/1381"⟩, ⟨273, "DU/2006/1537"⟩, ⟨274, "DU/2006/1658"⟩, ⟨275, "DU/2007/331"⟩, ⟨277, "DU/2007/1031"⟩, ⟨278, "DU/2008/1227"⟩, ⟨279, "DU/2008/1458"⟩, ⟨282, "DU/2008/1459"⟩, ⟨283, "DU/2008/1505"⟩, ⟨289, "DU/2009/308"⟩, ⟨293, "DU/2009/619"⟩, ⟨326, "DU/1989/163"⟩, ⟨327, "DU/1995/78"⟩, ⟨332, "DU/2006/1121"⟩, ⟨336, "DU/1991/464"⟩, ⟨337, "DU/1995/433"⟩, ⟨340, "DU/2000/1158"⟩, ⟨341, "DU/2004/386"⟩, ⟨342, "DU/2008/634"⟩, ⟨362, "DU/2006/1658"⟩, ⟨391, "DU/1974/141"⟩, ⟨397, "DU/2008/1505"⟩, ⟨398, "DU/1974/141"⟩, ⟨403, "DU/2006/1658"⟩, ⟨421, "DU/2004/1206"⟩, ⟨434, "DU/2004/1206"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨9, "DU/1982/228"⟩, ⟨49, "DU/1991/408"⟩, ⟨115, "DU/1995/420"⟩, ⟨117, "DU/1996/493"⟩, ⟨131, "DU/1997/469"⟩, ⟨167, "DU/1999/802"⟩, ⟨192, "DU/2001/804"⟩, ⟨194, "DU/2001/1082"⟩, ⟨197, "DU/2002/2052"⟩, ⟨205, "DU/2003/1323"⟩, ⟨212, "DU/2003/1299"⟩, ⟨213, "DU/2003/1966"⟩, ⟨219, "DU/2004/177"⟩, ⟨242, "DU/2005/1365"⟩, ⟨276, "DU/2007/789"⟩, ⟨288, "DU/2009/101"⟩, ⟨294, "DU/2005/2104"⟩, ⟨338, "DU/1996/405"⟩, ⟨339, "DU/1996/404"⟩, ⟨428, "DU/1998/1014"⟩, ⟨450, "DU/1998/1014"⟩, ⟨451, "DU/1991/18"⟩, ⟨451, "DU/1998/1014"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_1241

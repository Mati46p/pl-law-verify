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
  | "DU/2003/1323" => .uchylony
  | "DU/2003/1966" => .uchylony
  | "DU/2003/789" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/1206" => .obowiazujacy
  | "DU/2004/177" => .uchylony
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
  | "DU/2009/964" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/1966/151"⟩, ⟨4, "DU/2009/1240"⟩, ⟨7, "DU/1974/141"⟩, ⟨8, "DU/1981/122"⟩, ⟨12, "DU/1985/49"⟩, ⟨13, "DU/1985/90"⟩, ⟨16, "DU/1989/163"⟩, ⟨23, "DU/1990/95"⟩, ⟨33, "DU/1990/179"⟩, ⟨38, "DU/1990/462"⟩, ⟨43, "DU/1991/350"⟩, ⟨49, "DU/2009/964"⟩, ⟨62, "DU/1991/425"⟩, ⟨69, "DU/1991/444"⟩, ⟨70, "DU/1991/464"⟩, ⟨73, "DU/1992/86"⟩, ⟨89, "DU/1992/428"⟩, ⟨99, "DU/2009/1240"⟩, ⟨100, "DU/1994/83"⟩, ⟨101, "DU/1994/163"⟩, ⟨102, "DU/1994/591"⟩, ⟨103, "DU/1994/627"⟩, ⟨109, "DU/1995/78"⟩, ⟨143, "DU/2009/1240"⟩, ⟨148, "DU/1996/492"⟩, ⟨152, "DU/1997/43"⟩, ⟨161, "DU/1997/769"⟩, ⟨162, "DU/1997/753"⟩, ⟨164, "DU/1997/777"⟩, ⟨165, "DU/1997/940"⟩, ⟨165, "DU/2009/1240"⟩, ⟨166, "DU/1997/926"⟩, ⟨167, "DU/1997/943"⟩, ⟨168, "DU/1997/1080"⟩, ⟨168, "DU/2009/1240"⟩, ⟨169, "DU/1998/576"⟩, ⟨178, "DU/1998/578"⟩, ⟨188, "DU/1998/887"⟩, ⟨189, "DU/1998/930"⟩, ⟨191, "DU/1999/930"⟩, ⟨192, "DU/1999/1255"⟩, ⟨201, "DU/2000/306"⟩, ⟨214, "DU/2000/718"⟩, ⟨216, "DU/2001/1070"⟩, ⟨217, "DU/2009/1240"⟩, ⟨218, "DU/2001/1353"⟩, ⟨219, "DU/2002/676"⟩, ⟨221, "DU/2003/789"⟩, ⟨224, "DU/2003/873"⟩, ⟨226, "DU/2009/1240"⟩, ⟨229, "DU/2003/1143"⟩, ⟨241, "DU/2004/287"⟩, ⟨243, "DU/2004/593"⟩, ⟨243, "DU/2009/1240"⟩, ⟨244, "DU/2004/880"⟩, ⟨244, "DU/2009/1240"⟩, ⟨245, "DU/2009/1240"⟩, ⟨246, "DU/2005/114"⟩, ⟨256, "DU/2005/141"⟩, ⟨261, "DU/2005/565"⟩, ⟨266, "DU/2006/708"⟩, ⟨269, "DU/2006/1121"⟩, ⟨319, "DU/2006/1381"⟩, ⟨321, "DU/2009/1240"⟩, ⟨322, "DU/2006/1537"⟩, ⟨322, "DU/2009/1240"⟩, ⟨323, "DU/2006/1658"⟩, ⟨324, "DU/2007/331"⟩, ⟨326, "DU/2007/1031"⟩, ⟨327, "DU/2008/1227"⟩, ⟨328, "DU/2008/1458"⟩, ⟨331, "DU/2008/1459"⟩, ⟨332, "DU/2008/1505"⟩, ⟨338, "DU/2009/308"⟩, ⟨340, "DU/2009/619"⟩, ⟨340, "DU/2009/1240"⟩, ⟨373, "DU/1989/163"⟩, ⟨374, "DU/1995/78"⟩, ⟨383, "DU/1991/464"⟩, ⟨384, "DU/1995/433"⟩, ⟨387, "DU/2000/1158"⟩, ⟨388, "DU/2004/386"⟩, ⟨389, "DU/2008/634"⟩, ⟨407, "DU/2006/1658"⟩, ⟨434, "DU/1974/141"⟩, ⟨440, "DU/2008/1505"⟩, ⟨441, "DU/1974/141"⟩, ⟨446, "DU/2006/1658"⟩, ⟨464, "DU/2004/1206"⟩, ⟨478, "DU/2004/1206"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨9, "DU/1982/228"⟩, ⟨53, "DU/1991/408"⟩, ⟨143, "DU/1995/420"⟩, ⟨145, "DU/1996/493"⟩, ⟨156, "DU/1997/469"⟩, ⟨190, "DU/1999/802"⟩, ⟨215, "DU/2001/804"⟩, ⟨217, "DU/2001/1082"⟩, ⟨220, "DU/2002/2052"⟩, ⟨228, "DU/2003/1323"⟩, ⟨236, "DU/2003/1966"⟩, ⟨242, "DU/2004/177"⟩, ⟨265, "DU/2005/1365"⟩, ⟨325, "DU/2007/789"⟩, ⟨337, "DU/2009/101"⟩, ⟨341, "DU/2005/2104"⟩, ⟨385, "DU/1996/405"⟩, ⟨386, "DU/1996/404"⟩, ⟨472, "DU/1998/1014"⟩, ⟨494, "DU/1998/1014"⟩, ⟨495, "DU/1991/18"⟩, ⟨495, "DU/1998/1014"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_1241

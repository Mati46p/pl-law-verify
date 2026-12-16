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
def okRefs : List ExtRef := [⟨3, "DU/1966/151"⟩, ⟨4, "DU/2009/1240"⟩, ⟨7, "DU/1974/141"⟩, ⟨8, "DU/1981/122"⟩, ⟨12, "DU/1985/49"⟩, ⟨13, "DU/1985/90"⟩, ⟨16, "DU/1989/163"⟩, ⟨23, "DU/1990/95"⟩, ⟨33, "DU/1990/179"⟩, ⟨38, "DU/1990/462"⟩, ⟨43, "DU/1991/350"⟩, ⟨49, "DU/2009/964"⟩, ⟨62, "DU/1991/425"⟩, ⟨69, "DU/1991/444"⟩, ⟨70, "DU/1991/464"⟩, ⟨73, "DU/1992/86"⟩, ⟨89, "DU/1992/428"⟩, ⟨99, "DU/2009/1240"⟩, ⟨100, "DU/1994/83"⟩, ⟨101, "DU/1994/163"⟩, ⟨102, "DU/1994/591"⟩, ⟨103, "DU/1994/627"⟩, ⟨109, "DU/1995/78"⟩, ⟨121, "DU/2009/1240"⟩, ⟨126, "DU/1996/492"⟩, ⟨130, "DU/1997/43"⟩, ⟨139, "DU/1997/769"⟩, ⟨140, "DU/1997/753"⟩, ⟨142, "DU/1997/777"⟩, ⟨143, "DU/1997/940"⟩, ⟨143, "DU/2009/1240"⟩, ⟨144, "DU/1997/926"⟩, ⟨145, "DU/1997/943"⟩, ⟨146, "DU/1997/1080"⟩, ⟨146, "DU/2009/1240"⟩, ⟨147, "DU/1998/576"⟩, ⟨156, "DU/1998/578"⟩, ⟨166, "DU/1998/887"⟩, ⟨167, "DU/1998/930"⟩, ⟨169, "DU/1999/930"⟩, ⟨170, "DU/1999/1255"⟩, ⟨179, "DU/2000/306"⟩, ⟨192, "DU/2000/718"⟩, ⟨194, "DU/2001/1070"⟩, ⟨195, "DU/2009/1240"⟩, ⟨196, "DU/2001/1353"⟩, ⟨197, "DU/2002/676"⟩, ⟨199, "DU/2003/789"⟩, ⟨202, "DU/2003/873"⟩, ⟨204, "DU/2009/1240"⟩, ⟨207, "DU/2003/1143"⟩, ⟨219, "DU/2004/287"⟩, ⟨221, "DU/2004/593"⟩, ⟨221, "DU/2009/1240"⟩, ⟨222, "DU/2004/880"⟩, ⟨222, "DU/2009/1240"⟩, ⟨223, "DU/2009/1240"⟩, ⟨224, "DU/2005/114"⟩, ⟨234, "DU/2005/141"⟩, ⟨239, "DU/2005/565"⟩, ⟨244, "DU/2006/708"⟩, ⟨247, "DU/2006/1121"⟩, ⟨271, "DU/2006/1381"⟩, ⟨273, "DU/2009/1240"⟩, ⟨274, "DU/2006/1537"⟩, ⟨274, "DU/2009/1240"⟩, ⟨275, "DU/2006/1658"⟩, ⟨276, "DU/2007/331"⟩, ⟨278, "DU/2007/1031"⟩, ⟨279, "DU/2008/1227"⟩, ⟨280, "DU/2008/1458"⟩, ⟨283, "DU/2008/1459"⟩, ⟨284, "DU/2008/1505"⟩, ⟨290, "DU/2009/308"⟩, ⟨292, "DU/2009/619"⟩, ⟨292, "DU/2009/1240"⟩, ⟨325, "DU/1989/163"⟩, ⟨326, "DU/1995/78"⟩, ⟨335, "DU/1991/464"⟩, ⟨336, "DU/1995/433"⟩, ⟨339, "DU/2000/1158"⟩, ⟨340, "DU/2004/386"⟩, ⟨341, "DU/2008/634"⟩, ⟨359, "DU/2006/1658"⟩, ⟨386, "DU/1974/141"⟩, ⟨392, "DU/2008/1505"⟩, ⟨393, "DU/1974/141"⟩, ⟨398, "DU/2006/1658"⟩, ⟨416, "DU/2004/1206"⟩, ⟨430, "DU/2004/1206"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨9, "DU/1982/228"⟩, ⟨53, "DU/1991/408"⟩, ⟨121, "DU/1995/420"⟩, ⟨123, "DU/1996/493"⟩, ⟨134, "DU/1997/469"⟩, ⟨168, "DU/1999/802"⟩, ⟨193, "DU/2001/804"⟩, ⟨195, "DU/2001/1082"⟩, ⟨198, "DU/2002/2052"⟩, ⟨206, "DU/2003/1323"⟩, ⟨214, "DU/2003/1966"⟩, ⟨220, "DU/2004/177"⟩, ⟨243, "DU/2005/1365"⟩, ⟨277, "DU/2007/789"⟩, ⟨289, "DU/2009/101"⟩, ⟨293, "DU/2005/2104"⟩, ⟨337, "DU/1996/405"⟩, ⟨338, "DU/1996/404"⟩, ⟨424, "DU/1998/1014"⟩, ⟨446, "DU/1998/1014"⟩, ⟨447, "DU/1991/18"⟩, ⟨447, "DU/1998/1014"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_1241

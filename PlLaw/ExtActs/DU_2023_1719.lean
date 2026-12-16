import PlLaw.Ext

/-! DU/2023/1719: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1719
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1959/167" => .uchylony
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1980/6" => .uchylony
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/335" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1995/78" => .obowiazujacy
  | "DU/1997/592" => .uchylony
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/1360" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2007/493" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2014/40" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨9, "DU/2001/627"⟩, ⟨10, "DU/2001/627"⟩, ⟨11, "DU/2001/627"⟩, ⟨12, "DU/2017/1566"⟩, ⟨13, "DU/2017/1566"⟩, ⟨14, "DU/2017/1566"⟩, ⟨15, "DU/2001/627"⟩, ⟨16, "DU/2013/21"⟩, ⟨16, "DU/2001/627"⟩, ⟨17, "DU/1995/78"⟩, ⟨18, "DU/2001/627"⟩, ⟨19, "DU/2013/21"⟩, ⟨20, "DU/2001/627"⟩, ⟨21, "DU/2001/627"⟩, ⟨23, "DU/2001/627"⟩, ⟨24, "DU/2017/1566"⟩, ⟨29, "DU/2001/627"⟩, ⟨36, "DU/2001/627"⟩, ⟨39, "DU/1991/335"⟩, ⟨40, "DU/2005/565"⟩, ⟨51, "DU/2013/21"⟩, ⟨58, "DU/2001/627"⟩, ⟨60, "DU/2017/1566"⟩, ⟨72, "DU/2010/1228"⟩, ⟨81, "DU/1990/95"⟩, ⟨86, "DU/2001/627"⟩, ⟨87, "DU/2017/1566"⟩, ⟨90, "DU/2002/1360"⟩, ⟨97, "DU/1966/151"⟩, ⟨98, "DU/1964/93"⟩, ⟨124, "DU/2001/627"⟩, ⟨124, "DU/2002/1360"⟩, ⟨125, "DU/2001/627"⟩, ⟨126, "DU/2001/627"⟩, ⟨130, "DU/2002/1360"⟩, ⟨147, "DU/2003/789"⟩, ⟨147, "DU/2001/627"⟩, ⟨148, "DU/2003/789"⟩, ⟨148, "DU/1997/741"⟩, ⟨154, "DU/1960/168"⟩, ⟨174, "DU/2013/21"⟩, ⟨175, "DU/2013/21"⟩, ⟨176, "DU/2013/21"⟩, ⟨177, "DU/2013/21"⟩, ⟨178, "DU/2001/627"⟩, ⟨179, "DU/2001/627"⟩, ⟨180, "DU/2007/493"⟩, ⟨181, "DU/1995/78"⟩, ⟨182, "DU/2008/1227"⟩, ⟨188, "DU/2013/21"⟩, ⟨189, "DU/2013/21"⟩, ⟨190, "DU/2001/627"⟩, ⟨191, "DU/2007/493"⟩, ⟨192, "DU/1995/78"⟩, ⟨194, "DU/2007/493"⟩, ⟨198, "DU/2005/565"⟩, ⟨218, "DU/2007/493"⟩, ⟨219, "DU/2002/1360"⟩, ⟨223, "DU/2017/1566"⟩, ⟨225, "DU/2001/627"⟩, ⟨238, "DU/1997/741"⟩, ⟨244, "DU/2001/627"⟩, ⟨249, "DU/2003/789"⟩, ⟨260, "DU/1997/741"⟩, ⟨276, "DU/1997/741"⟩, ⟨282, "DU/2014/40"⟩, ⟨293, "DU/2003/789"⟩, ⟨294, "DU/1997/741"⟩, ⟨295, "DU/1964/93"⟩, ⟨300, "DU/1997/741"⟩, ⟨309, "DU/2004/1291"⟩, ⟨311, "DU/1966/151"⟩, ⟨324, "DU/2013/21"⟩, ⟨325, "DU/2013/21"⟩, ⟨326, "DU/2013/21"⟩, ⟨327, "DU/2013/21"⟩, ⟨328, "DU/2013/21"⟩, ⟨329, "DU/2001/627"⟩, ⟨330, "DU/2001/627"⟩, ⟨331, "DU/2007/493"⟩, ⟨332, "DU/1995/78"⟩, ⟨333, "DU/2008/1227"⟩, ⟨334, "DU/2007/493"⟩, ⟨335, "DU/2007/493"⟩, ⟨336, "DU/2007/493"⟩, ⟨337, "DU/2007/493"⟩, ⟨338, "DU/2007/493"⟩, ⟨341, "DU/1994/414"⟩, ⟨342, "DU/1994/414"⟩, ⟨343, "DU/1995/78"⟩, ⟨345, "DU/1995/78"⟩, ⟨346, "DU/2001/627"⟩, ⟨347, "DU/2001/627"⟩, ⟨348, "DU/2001/627"⟩, ⟨349, "DU/2013/21"⟩, ⟨358, "DU/1994/414"⟩, ⟨366, "DU/1997/926"⟩, ⟨373, "DU/2017/1566"⟩, ⟨375, "DU/2001/627"⟩, ⟨387, "DU/2007/493"⟩, ⟨408, "DU/1997/926"⟩, ⟨423, "DU/1997/926"⟩, ⟨424, "DU/1991/335"⟩, ⟨425, "DU/2001/627"⟩, ⟨431, "DU/2008/1227"⟩, ⟨438, "DU/2007/493"⟩, ⟨440, "DU/2007/493"⟩, ⟨441, "DU/2007/493"⟩, ⟨455, "DU/1997/926"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨184, "DU/1959/167"⟩, ⟨185, "DU/1980/6"⟩, ⟨186, "DU/1997/592"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1719

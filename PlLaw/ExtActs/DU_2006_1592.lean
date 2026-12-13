import PlLaw.Ext

/-! DU/2006/1592: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_1592
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1981/101" => .obowiazujacy
  | "DU/1982/124" => .obowiazujacy
  | "DU/1982/145" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1984/24" => .obowiazujacy
  | "DU/1985/138" => .uchylony
  | "DU/1990/398" => .uchylony
  | "DU/1991/91" => .obowiazujacy
  | "DU/1996/491" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1997/443" => .uchylony
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/1016" => .obowiazujacy
  | "DU/1998/602" => .uchylony
  | "DU/1998/860" => .obowiazujacy
  | "DU/1999/428" => .uchylony
  | "DU/1999/802" => .uchylony
  | "DU/1999/95" => .uchylony
  | "DU/2000/544" => .uchylony
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1403" => .uchylony
  | "DU/2001/499" => .uchylony
  | "DU/2001/953" => .uchylony
  | "DU/2002/1058" => .uchylony
  | "DU/2002/1059" => .uchylony
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2002/1397" => .uchylony
  | "DU/2002/206" => .uchylony
  | "DU/2002/253" => .obowiazujacy
  | "DU/2002/369" => .uchylony
  | "DU/2002/676" => .obowiazujacy
  | "DU/2002/984" => .uchylony
  | "DU/2003/1326" => .uchylony
  | "DU/2003/1547" => .uchylony
  | "DU/2003/844" => .obowiazujacy
  | "DU/2004/1641" => .uchylony
  | "DU/2004/219" => .uchylony
  | "DU/2004/2703" => .obowiazujacy
  | "DU/2005/1298" => .uchylony
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2005/1417" => .uchylony
  | "DU/2005/1631" => .uchylony
  | "DU/2005/2205" => .uchylony
  | "DU/2006/1078" => .obowiazujacy
  | "DU/2006/1122" => .obowiazujacy
  | "DU/2006/1217" => .uchylony
  | "DU/2006/1218" => .uchylony
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2006/448" => .uchylony
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/709" => .obowiazujacy
  | "DU/2006/711" => .obowiazujacy
  | "DU/2006/970" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨21, "DU/1998/1016"⟩, ⟨30, "DU/1981/101"⟩, ⟨36, "DU/2004/2703"⟩, ⟨49, "DU/1984/24"⟩, ⟨77, "DU/1996/561"⟩, ⟨80, "DU/2006/970"⟩, ⟨115, "DU/1984/24"⟩, ⟨116, "DU/1984/24"⟩, ⟨247, "DU/2002/1270"⟩, ⟨249, "DU/1960/168"⟩, ⟨250, "DU/1960/168"⟩, ⟨251, "DU/1960/168"⟩, ⟨289, "DU/1960/168"⟩, ⟨299, "DU/1960/168"⟩, ⟨302, "DU/2002/1270"⟩, ⟨313, "DU/1964/296"⟩, ⟨315, "DU/1998/1016"⟩, ⟨317, "DU/1982/124"⟩, ⟨318, "DU/1982/145"⟩, ⟨319, "DU/1982/214"⟩, ⟨328, "DU/1991/91"⟩, ⟨329, "DU/1996/491"⟩, ⟨329, "DU/1997/943"⟩, ⟨329, "DU/1998/860"⟩, ⟨330, "DU/1997/553"⟩, ⟨336, "DU/1998/1016"⟩, ⟨394, "DU/2006/708"⟩, ⟨394, "DU/2006/711"⟩, ⟨394, "DU/2006/1078"⟩, ⟨398, "DU/2006/1592"⟩, ⟨399, "DU/2006/1592"⟩, ⟨413, "DU/2001/1070"⟩, ⟨417, "DU/2004/2703"⟩, ⟨418, "DU/2002/253"⟩, ⟨419, "DU/2002/676"⟩, ⟨432, "DU/2006/1592"⟩, ⟨433, "DU/2005/1398"⟩, ⟨433, "DU/2006/876"⟩, ⟨434, "DU/2006/708"⟩, ⟨434, "DU/2006/1122"⟩, ⟨437, "DU/2006/709"⟩, ⟨441, "DU/2006/711"⟩, ⟨443, "DU/2006/1592"⟩, ⟨444, "DU/2006/1592"⟩, ⟨445, "DU/2006/1592"⟩, ⟨467, "DU/1974/141"⟩, ⟨473, "DU/1982/214"⟩, ⟨474, "DU/2003/844"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨36, "DU/2001/1403"⟩, ⟨36, "DU/2006/1217"⟩, ⟨36, "DU/2006/1218"⟩, ⟨77, "DU/2002/1397"⟩, ⟨80, "DU/2005/1298"⟩, ⟨80, "DU/2006/448"⟩, ⟨317, "DU/2002/1058"⟩, ⟨318, "DU/2002/1059"⟩, ⟨319, "DU/2001/953"⟩, ⟨322, "DU/2002/206"⟩, ⟨322, "DU/1985/138"⟩, ⟨323, "DU/2000/544"⟩, ⟨323, "DU/1990/398"⟩, ⟨328, "DU/2002/369"⟩, ⟨329, "DU/1997/443"⟩, ⟨333, "DU/2003/1547"⟩, ⟨333, "DU/1998/602"⟩, ⟨394, "DU/2005/1631"⟩, ⟨394, "DU/1999/95"⟩, ⟨397, "DU/2004/1641"⟩, ⟨397, "DU/1999/802"⟩, ⟨398, "DU/1997/443"⟩, ⟨399, "DU/1997/443"⟩, ⟨400, "DU/2001/499"⟩, ⟨417, "DU/2001/1403"⟩, ⟨417, "DU/2006/1217"⟩, ⟨417, "DU/2006/1218"⟩, ⟨423, "DU/2002/984"⟩, ⟨426, "DU/2003/1326"⟩, ⟨429, "DU/2004/219"⟩, ⟨432, "DU/2005/1417"⟩, ⟨432, "DU/2005/2205"⟩, ⟨432, "DU/2006/1217"⟩, ⟨432, "DU/1997/443"⟩, ⟨442, "DU/2006/1218"⟩, ⟨443, "DU/1997/443"⟩, ⟨444, "DU/1997/443"⟩, ⟨445, "DU/1997/443"⟩, ⟨473, "DU/2001/953"⟩, ⟨493, "DU/1999/428"⟩, ⟨493, "DU/1997/443"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_1592

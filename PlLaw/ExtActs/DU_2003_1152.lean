import PlLaw.Ext

/-! DU/2003/1152: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_1152
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1982/124" => .obowiazujacy
  | "DU/1982/145" => .obowiazujacy
  | "DU/1991/408" => .uchylony
  | "DU/1991/91" => .obowiazujacy
  | "DU/1992/315" => .uchylony
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/592" => .uchylony
  | "DU/1995/682" => .uchylony
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/475" => .obowiazujacy
  | "DU/1997/1041" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/661" => .obowiazujacy
  | "DU/1997/680" => .uchylony
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/882" => .uchylony
  | "DU/1997/884" => .obowiazujacy
  | "DU/1998/1115" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/756" => .obowiazujacy
  | "DU/1999/1063" => .obowiazujacy
  | "DU/1999/1255" => .obowiazujacy
  | "DU/1999/255" => .uchylony
  | "DU/1999/935" => .uchylony
  | "DU/2000/1126" => .uchylony
  | "DU/2000/1193" => .obowiazujacy
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/28" => .uchylony
  | "DU/2000/489" => .uchylony
  | "DU/2000/543" => .uchylony
  | "DU/2000/554" => .obowiazujacy
  | "DU/2000/948" => .obowiazujacy
  | "DU/2001/1069" => .obowiazujacy
  | "DU/2001/1083" => .uchylony
  | "DU/2001/1085" => .obowiazujacy
  | "DU/2001/1193" => .uchylony
  | "DU/2001/1207" => .uchylony
  | "DU/2001/1298" => .uchylony
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2001/1382" => .obowiazujacy
  | "DU/2001/1383" => .obowiazujacy
  | "DU/2001/1407" => .obowiazujacy
  | "DU/2001/1447" => .obowiazujacy
  | "DU/2001/1450" => .uchylony
  | "DU/2001/1452" => .obowiazujacy
  | "DU/2001/18" => .obowiazujacy
  | "DU/2001/1800" => .obowiazujacy
  | "DU/2001/1801" => .obowiazujacy
  | "DU/2001/359" => .uchylony
  | "DU/2001/42" => .obowiazujacy
  | "DU/2001/45" => .obowiazujacy
  | "DU/2001/509" => .obowiazujacy
  | "DU/2001/578" => .uchylony
  | "DU/2001/961" => .obowiazujacy
  | "DU/2002/1058" => .uchylony
  | "DU/2002/1059" => .uchylony
  | "DU/2002/1069" => .obowiazujacy
  | "DU/2002/1070" => .obowiazujacy
  | "DU/2002/110" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1145" => .obowiazujacy
  | "DU/2002/1271" => .obowiazujacy
  | "DU/2002/1682" => .obowiazujacy
  | "DU/2002/2021" => .obowiazujacy
  | "DU/2002/2052" => .uchylony
  | "DU/2002/2058" => .obowiazujacy
  | "DU/2002/2073" => .uchylony
  | "DU/2002/253" => .obowiazujacy
  | "DU/2002/369" => .uchylony
  | "DU/2002/676" => .obowiazujacy
  | "DU/2002/694" => .uchylony
  | "DU/2002/86" => .uchylony
  | "DU/2002/984" => .uchylony
  | "DU/2003/1151" => .uchylony
  | "DU/2003/1153" => .obowiazujacy
  | "DU/2003/15" => .obowiazujacy
  | "DU/2003/361" => .obowiazujacy
  | "DU/2003/391" => .uchylony
  | "DU/2003/408" => .obowiazujacy
  | "DU/2003/515" => .uchylony
  | "DU/2003/535" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2003/720" => .obowiazujacy
  | "DU/2003/874" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨8, "DU/1994/414"⟩, ⟨9, "DU/1997/602"⟩, ⟨11, "DU/1999/1063"⟩, ⟨11, "DU/2003/536"⟩, ⟨12, "DU/2003/1153"⟩, ⟨95, "DU/1964/93"⟩, ⟨160, "DU/2003/535"⟩, ⟨567, "DU/1964/93"⟩, ⟨734, "DU/2002/1069"⟩, ⟨734, "DU/2002/1271"⟩, ⟨734, "DU/1982/124"⟩, ⟨735, "DU/2002/1069"⟩, ⟨735, "DU/2002/1271"⟩, ⟨735, "DU/1982/145"⟩, ⟨736, "DU/2003/408"⟩, ⟨736, "DU/1991/91"⟩, ⟨737, "DU/1994/591"⟩, ⟨737, "DU/1996/110"⟩, ⟨737, "DU/1997/661"⟩, ⟨737, "DU/1997/769"⟩, ⟨737, "DU/1997/1041"⟩, ⟨737, "DU/1998/668"⟩, ⟨737, "DU/1998/756"⟩, ⟨737, "DU/1998/1115"⟩, ⟨737, "DU/2000/136"⟩, ⟨737, "DU/2000/948"⟩, ⟨737, "DU/2000/1193"⟩, ⟨737, "DU/2000/1268"⟩, ⟨737, "DU/2001/45"⟩, ⟨737, "DU/2001/961"⟩, ⟨737, "DU/2001/1382"⟩, ⟨737, "DU/2001/1383"⟩, ⟨737, "DU/2001/1407"⟩, ⟨738, "DU/2003/535"⟩, ⟨738, "DU/1994/591"⟩, ⟨740, "DU/2002/1271"⟩, ⟨740, "DU/1996/475"⟩, ⟨741, "DU/1997/602"⟩, ⟨758, "DU/2001/1447"⟩, ⟨758, "DU/2001/1800"⟩, ⟨758, "DU/2002/253"⟩, ⟨758, "DU/2002/676"⟩, ⟨758, "DU/2002/1070"⟩, ⟨758, "DU/2002/1112"⟩, ⟨758, "DU/2002/1271"⟩, ⟨758, "DU/2002/1682"⟩, ⟨758, "DU/2002/2058"⟩, ⟨758, "DU/2003/15"⟩, ⟨758, "DU/2003/717"⟩, ⟨758, "DU/2003/720"⟩, ⟨758, "DU/2003/874"⟩, ⟨758, "DU/1997/741"⟩, ⟨762, "DU/2001/1353"⟩, ⟨762, "DU/2002/253"⟩, ⟨763, "DU/1999/1255"⟩, ⟨763, "DU/2000/554"⟩, ⟨763, "DU/2001/1069"⟩, ⟨763, "DU/2001/1452"⟩, ⟨763, "DU/2003/361"⟩, ⟨764, "DU/1997/884"⟩, ⟨767, "DU/2001/18"⟩, ⟨767, "DU/2001/1085"⟩, ⟨767, "DU/2001/1800"⟩, ⟨767, "DU/2002/676"⟩, ⟨767, "DU/2002/1145"⟩, ⟨767, "DU/2003/717"⟩, ⟨776, "DU/2001/42"⟩, ⟨776, "DU/2002/221"⟩, ⟨776, "DU/2002/1271"⟩, ⟨777, "DU/2001/509"⟩, ⟨777, "DU/2002/1271"⟩, ⟨778, "DU/2002/110"⟩, ⟨778, "DU/2002/2021"⟩, ⟨779, "DU/2001/1801"⟩, ⟨780, "DU/2002/1271"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨8, "DU/2000/1126"⟩, ⟨9, "DU/2003/515"⟩, ⟨734, "DU/2002/1058"⟩, ⟨735, "DU/2002/1059"⟩, ⟨736, "DU/2002/369"⟩, ⟨737, "DU/1991/408"⟩, ⟨737, "DU/1992/315"⟩, ⟨737, "DU/1995/682"⟩, ⟨737, "DU/1999/255"⟩, ⟨737, "DU/1999/935"⟩, ⟨737, "DU/2000/28"⟩, ⟨737, "DU/2000/489"⟩, ⟨737, "DU/2001/1083"⟩, ⟨737, "DU/2001/1193"⟩, ⟨737, "DU/2001/1207"⟩, ⟨737, "DU/2002/984"⟩, ⟨737, "DU/2003/391"⟩, ⟨737, "DU/2003/1151"⟩, ⟨738, "DU/2002/694"⟩, ⟨739, "DU/2001/359"⟩, ⟨739, "DU/2002/2052"⟩, ⟨739, "DU/1994/592"⟩, ⟨740, "DU/2002/86"⟩, ⟨740, "DU/2002/2052"⟩, ⟨741, "DU/2003/515"⟩, ⟨758, "DU/2000/543"⟩, ⟨758, "DU/2002/984"⟩, ⟨762, "DU/2001/1298"⟩, ⟨762, "DU/1997/680"⟩, ⟨763, "DU/1997/882"⟩, ⟨764, "DU/2001/578"⟩, ⟨776, "DU/2002/2052"⟩, ⟨777, "DU/2002/2052"⟩, ⟨779, "DU/2001/1207"⟩, ⟨779, "DU/2002/2073"⟩, ⟨779, "DU/2003/391"⟩, ⟨780, "DU/2001/1450"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_1152

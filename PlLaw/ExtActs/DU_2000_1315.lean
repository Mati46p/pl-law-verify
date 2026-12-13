import PlLaw.Ext

/-! DU/2000/1315: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_1315
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1966/151" => .obowiazujacy
  | "DU/1991/161" => .uchylony
  | "DU/1991/31" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1992/78" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1993/127" => .obowiazujacy
  | "DU/1994/600" => .obowiazujacy
  | "DU/1995/418" => .obowiazujacy
  | "DU/1995/426" => .obowiazujacy
  | "DU/1995/60" => .obowiazujacy
  | "DU/1996/189" => .obowiazujacy
  | "DU/1996/409" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1996/680" => .obowiazujacy
  | "DU/1996/704" => .obowiazujacy
  | "DU/1996/775" => .obowiazujacy
  | "DU/1997/1083" => .obowiazujacy
  | "DU/1997/24" => .obowiazujacy
  | "DU/1997/673" => .obowiazujacy
  | "DU/1997/754" => .uchylony
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/780" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1997/945" => .uchylony
  | "DU/1998/1014" => .uchylony
  | "DU/1998/1126" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/669" => .obowiazujacy
  | "DU/1998/715" => .obowiazujacy
  | "DU/1998/983" => .uchylony
  | "DU/1999/1062" => .obowiazujacy
  | "DU/1999/1178" => .uchylony
  | "DU/1999/1255" => .obowiazujacy
  | "DU/1999/360" => .obowiazujacy
  | "DU/1999/485" => .uchylony
  | "DU/1999/778" => .obowiazujacy
  | "DU/1999/95" => .uchylony
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1041" => .obowiazujacy
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2000/1100" => .uchylony
  | "DU/2000/1191" => .uchylony
  | "DU/2000/1193" => .obowiazujacy
  | "DU/2000/1216" => .uchylony
  | "DU/2000/1228" => .obowiazujacy
  | "DU/2000/1251" => .uchylony
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/270" => .uchylony
  | "DU/2000/306" => .obowiazujacy
  | "DU/2000/383" => .obowiazujacy
  | "DU/2000/550" => .uchylony
  | "DU/2000/654" => .uchylony
  | "DU/2000/69" => .obowiazujacy
  | "DU/2000/700" => .obowiazujacy
  | "DU/2000/702" => .obowiazujacy
  | "DU/2000/703" => .obowiazujacy
  | "DU/2000/948" => .obowiazujacy
  | "DU/2000/958" => .obowiazujacy
  | "DU/2000/983" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1992/78"⟩, ⟨0, "DU/1993/127"⟩, ⟨0, "DU/1995/426"⟩, ⟨0, "DU/1996/189"⟩, ⟨0, "DU/1996/680"⟩, ⟨0, "DU/1997/926"⟩, ⟨0, "DU/1997/943"⟩, ⟨0, "DU/1998/1126"⟩, ⟨0, "DU/2000/1193"⟩, ⟨0, "DU/1966/151"⟩, ⟨8, "DU/1991/31"⟩, ⟨8, "DU/1991/444"⟩, ⟨8, "DU/1992/86"⟩, ⟨8, "DU/1994/600"⟩, ⟨8, "DU/1996/409"⟩, ⟨8, "DU/1996/704"⟩, ⟨8, "DU/1997/24"⟩, ⟨8, "DU/1997/689"⟩, ⟨8, "DU/1997/770"⟩, ⟨8, "DU/1998/668"⟩, ⟨8, "DU/1998/1058"⟩, ⟨8, "DU/2000/983"⟩, ⟨8, "DU/2000/1041"⟩, ⟨21, "DU/1995/60"⟩, ⟨21, "DU/1995/418"⟩, ⟨21, "DU/1996/719"⟩, ⟨21, "DU/1997/504"⟩, ⟨21, "DU/1997/690"⟩, ⟨21, "DU/1997/770"⟩, ⟨21, "DU/1997/1044"⟩, ⟨21, "DU/1999/243"⟩, ⟨21, "DU/1999/702"⟩, ⟨21, "DU/1999/778"⟩, ⟨32, "DU/1998/669"⟩, ⟨32, "DU/1998/715"⟩, ⟨32, "DU/2000/702"⟩, ⟨32, "DU/2000/1037"⟩, ⟨32, "DU/2000/1099"⟩, ⟨206, "DU/1997/926"⟩, ⟨206, "DU/1997/1083"⟩, ⟨206, "DU/1998/668"⟩, ⟨206, "DU/1999/1062"⟩, ⟨206, "DU/2000/1037"⟩, ⟨206, "DU/2000/1268"⟩, ⟨217, "DU/1999/360"⟩, ⟨217, "DU/1999/778"⟩, ⟨217, "DU/1999/1255"⟩, ⟨217, "DU/2000/69"⟩, ⟨217, "DU/2000/136"⟩, ⟨217, "DU/2000/1041"⟩, ⟨232, "DU/2000/700"⟩, ⟨232, "DU/2000/958"⟩, ⟨232, "DU/2000/1228"⟩, ⟨232, "DU/1992/86"⟩, ⟨233, "DU/1996/561"⟩, ⟨233, "DU/1996/775"⟩, ⟨233, "DU/1997/184"⟩, ⟨233, "DU/1997/603"⟩, ⟨233, "DU/1997/673"⟩, ⟨233, "DU/1997/770"⟩, ⟨233, "DU/1997/926"⟩, ⟨233, "DU/1998/668"⟩, ⟨233, "DU/1999/400"⟩, ⟨233, "DU/2000/180"⟩, ⟨233, "DU/2000/306"⟩, ⟨233, "DU/2000/383"⟩, ⟨233, "DU/2000/703"⟩, ⟨233, "DU/2000/948"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1991/161"⟩, ⟨8, "DU/1997/780"⟩, ⟨8, "DU/1998/983"⟩, ⟨32, "DU/1997/754"⟩, ⟨32, "DU/1997/945"⟩, ⟨32, "DU/2000/270"⟩, ⟨32, "DU/2000/1191"⟩, ⟨32, "DU/2000/1216"⟩, ⟨206, "DU/1999/95"⟩, ⟨206, "DU/2000/1216"⟩, ⟨217, "DU/1998/1014"⟩, ⟨217, "DU/1999/485"⟩, ⟨217, "DU/2000/550"⟩, ⟨217, "DU/2000/1251"⟩, ⟨232, "DU/2000/654"⟩, ⟨232, "DU/2000/1100"⟩, ⟨233, "DU/1997/945"⟩, ⟨233, "DU/1999/1178"⟩, ⟨241, "DU/1997/754"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_1315

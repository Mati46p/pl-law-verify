import PlLaw.Ext

/-! DU/2001/961: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_961
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1967/220" => .uchylony
  | "DU/1970/134" => .uchylony
  | "DU/1990/344" => .uchylony
  | "DU/1990/506" => .uchylony
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/408" => .uchylony
  | "DU/1991/452" => .uchylony
  | "DU/1992/16" => .uchylony
  | "DU/1992/254" => .obowiazujacy
  | "DU/1992/315" => .uchylony
  | "DU/1994/165" => .uchylony
  | "DU/1994/591" => .obowiazujacy
  | "DU/1995/1" => .uchylony
  | "DU/1995/682" => .uchylony
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/44" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/56" => .obowiazujacy
  | "DU/1996/62" => .uchylony
  | "DU/1997/1041" => .obowiazujacy
  | "DU/1997/153" => .uchylony
  | "DU/1997/272" => .obowiazujacy
  | "DU/1997/31" => .obowiazujacy
  | "DU/1997/468" => .uchylony
  | "DU/1997/495" => .uchylony
  | "DU/1997/55" => .uchylony
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/661" => .obowiazujacy
  | "DU/1997/678" => .obowiazujacy
  | "DU/1997/685" => .uchylony
  | "DU/1997/688" => .uchylony
  | "DU/1997/753" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/944" => .uchylony
  | "DU/1998/1014" => .uchylony
  | "DU/1998/1015" => .uchylony
  | "DU/1998/1114" => .uchylony
  | "DU/1998/1115" => .obowiazujacy
  | "DU/1998/1116" => .obowiazujacy
  | "DU/1998/1117" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/414" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/756" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1998/929" => .uchylony
  | "DU/1998/930" => .obowiazujacy
  | "DU/1999/1001" => .obowiazujacy
  | "DU/1999/1178" => .uchylony
  | "DU/1999/1236" => .uchylony
  | "DU/1999/1255" => .obowiazujacy
  | "DU/1999/170" => .uchylony
  | "DU/1999/255" => .uchylony
  | "DU/1999/360" => .obowiazujacy
  | "DU/1999/439" => .uchylony
  | "DU/1999/483" => .uchylony
  | "DU/1999/485" => .uchylony
  | "DU/1999/500" => .uchylony
  | "DU/1999/700" => .uchylony
  | "DU/1999/777" => .uchylony
  | "DU/1999/778" => .obowiazujacy
  | "DU/1999/802" => .uchylony
  | "DU/1999/885" => .uchylony
  | "DU/1999/935" => .uchylony
  | "DU/2000/1041" => .obowiazujacy
  | "DU/2000/1104" => .obowiazujacy
  | "DU/2000/1156" => .uchylony
  | "DU/2000/1193" => .obowiazujacy
  | "DU/2000/1216" => .uchylony
  | "DU/2000/1228" => .obowiazujacy
  | "DU/2000/1251" => .uchylony
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/1311" => .uchylony
  | "DU/2000/1315" => .obowiazujacy
  | "DU/2000/1324" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/176" => .uchylony
  | "DU/2000/230" => .uchylony
  | "DU/2000/238" => .obowiazujacy
  | "DU/2000/270" => .uchylony
  | "DU/2000/28" => .uchylony
  | "DU/2000/483" => .obowiazujacy
  | "DU/2000/489" => .uchylony
  | "DU/2000/550" => .uchylony
  | "DU/2000/552" => .obowiazujacy
  | "DU/2000/69" => .obowiazujacy
  | "DU/2000/703" => .obowiazujacy
  | "DU/2000/816" => .obowiazujacy
  | "DU/2000/819" => .uchylony
  | "DU/2000/948" => .obowiazujacy
  | "DU/2001/27" => .obowiazujacy
  | "DU/2001/424" => .uchylony
  | "DU/2001/45" => .obowiazujacy
  | "DU/2001/497" => .obowiazujacy
  | "DU/2001/499" => .uchylony
  | "DU/2001/506" => .obowiazujacy
  | "DU/2001/539" => .obowiazujacy
  | "DU/2001/64" => .obowiazujacy
  | "DU/2001/748" => .obowiazujacy
  | "DU/2001/764" => .uchylony
  | "DU/2001/784" => .uchylony
  | "DU/2001/877" => .obowiazujacy
  | "DU/2001/925" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1998/756"⟩, ⟨0, "DU/1998/887"⟩, ⟨0, "DU/1998/1116"⟩, ⟨0, "DU/1999/1255"⟩, ⟨0, "DU/2000/136"⟩, ⟨0, "DU/2000/1041"⟩, ⟨0, "DU/2001/64"⟩, ⟨0, "DU/2001/539"⟩, ⟨223, "DU/1992/174"⟩, ⟨223, "DU/1992/254"⟩, ⟨223, "DU/1996/56"⟩, ⟨223, "DU/1996/496"⟩, ⟨223, "DU/1997/31"⟩, ⟨223, "DU/1997/554"⟩, ⟨223, "DU/1997/770"⟩, ⟨223, "DU/1998/961"⟩, ⟨223, "DU/2000/136"⟩, ⟨223, "DU/2001/506"⟩, ⟨223, "DU/2001/877"⟩, ⟨224, "DU/1997/678"⟩, ⟨224, "DU/1997/753"⟩, ⟨224, "DU/1997/770"⟩, ⟨224, "DU/1998/1117"⟩, ⟨224, "DU/1999/7"⟩, ⟨225, "DU/1997/272"⟩, ⟨225, "DU/1997/554"⟩, ⟨225, "DU/1997/769"⟩, ⟨225, "DU/1997/934"⟩, ⟨225, "DU/1999/1255"⟩, ⟨225, "DU/2000/483"⟩, ⟨225, "DU/2000/552"⟩, ⟨225, "DU/2000/1193"⟩, ⟨226, "DU/1998/668"⟩, ⟨226, "DU/1998/756"⟩, ⟨226, "DU/1998/1118"⟩, ⟨226, "DU/1999/1001"⟩, ⟨226, "DU/2000/136"⟩, ⟨226, "DU/2000/238"⟩, ⟨226, "DU/2001/748"⟩, ⟨227, "DU/2000/703"⟩, ⟨227, "DU/2000/816"⟩, ⟨227, "DU/2000/1104"⟩, ⟨227, "DU/2000/1228"⟩, ⟨227, "DU/2000/1324"⟩, ⟨227, "DU/2001/27"⟩, ⟨227, "DU/2001/64"⟩, ⟨227, "DU/2001/539"⟩, ⟨227, "DU/1991/350"⟩, ⟨228, "DU/1994/591"⟩, ⟨228, "DU/1996/110"⟩, ⟨228, "DU/1997/661"⟩, ⟨228, "DU/1997/769"⟩, ⟨228, "DU/1997/1041"⟩, ⟨228, "DU/1998/668"⟩, ⟨228, "DU/1998/756"⟩, ⟨228, "DU/1998/1115"⟩, ⟨228, "DU/2000/136"⟩, ⟨228, "DU/2000/948"⟩, ⟨228, "DU/2000/1193"⟩, ⟨228, "DU/2000/1268"⟩, ⟨228, "DU/2001/45"⟩, ⟨234, "DU/1998/930"⟩, ⟨234, "DU/2000/1104"⟩, ⟨234, "DU/2000/1324"⟩, ⟨235, "DU/1999/360"⟩, ⟨235, "DU/1999/778"⟩, ⟨235, "DU/1999/1255"⟩, ⟨235, "DU/2000/69"⟩, ⟨235, "DU/2000/136"⟩, ⟨235, "DU/2000/1041"⟩, ⟨235, "DU/2000/1315"⟩, ⟨235, "DU/2001/497"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1997/153"⟩, ⟨0, "DU/1997/468"⟩, ⟨0, "DU/1998/929"⟩, ⟨0, "DU/1999/439"⟩, ⟨0, "DU/1999/483"⟩, ⟨0, "DU/1999/700"⟩, ⟨0, "DU/1999/777"⟩, ⟨0, "DU/1999/802"⟩, ⟨0, "DU/1999/1236"⟩, ⟨0, "DU/2000/230"⟩, ⟨0, "DU/2000/1311"⟩, ⟨21, "DU/1990/344"⟩, ⟨32, "DU/1995/1"⟩, ⟨142, "DU/1991/452"⟩, ⟨223, "DU/1992/16"⟩, ⟨223, "DU/1994/165"⟩, ⟨223, "DU/1996/44"⟩, ⟨223, "DU/1997/153"⟩, ⟨223, "DU/1997/495"⟩, ⟨223, "DU/1997/944"⟩, ⟨223, "DU/1998/1114"⟩, ⟨223, "DU/1999/500"⟩, ⟨223, "DU/2000/1156"⟩, ⟨223, "DU/2001/925"⟩, ⟨223, "DU/1967/220"⟩, ⟨224, "DU/1997/55"⟩, ⟨224, "DU/1997/688"⟩, ⟨224, "DU/1997/944"⟩, ⟨224, "DU/2001/925"⟩, ⟨224, "DU/1970/134"⟩, ⟨225, "DU/1996/62"⟩, ⟨225, "DU/1997/685"⟩, ⟨225, "DU/1998/1015"⟩, ⟨225, "DU/1999/483"⟩, ⟨225, "DU/1999/1178"⟩, ⟨225, "DU/2000/819"⟩, ⟨225, "DU/2000/1216"⟩, ⟨225, "DU/2001/424"⟩, ⟨225, "DU/1990/344"⟩, ⟨226, "DU/1998/414"⟩, ⟨226, "DU/1999/170"⟩, ⟨226, "DU/1999/885"⟩, ⟨226, "DU/1990/506"⟩, ⟨227, "DU/2000/176"⟩, ⟨227, "DU/2000/270"⟩, ⟨227, "DU/2001/764"⟩, ⟨227, "DU/2001/784"⟩, ⟨228, "DU/1991/408"⟩, ⟨228, "DU/1992/315"⟩, ⟨228, "DU/1995/682"⟩, ⟨228, "DU/1999/255"⟩, ⟨228, "DU/1999/935"⟩, ⟨228, "DU/2000/28"⟩, ⟨228, "DU/2000/489"⟩, ⟨234, "DU/2001/784"⟩, ⟨235, "DU/1998/1014"⟩, ⟨235, "DU/1999/485"⟩, ⟨235, "DU/2000/550"⟩, ⟨235, "DU/2000/1251"⟩, ⟨235, "DU/2001/499"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_961

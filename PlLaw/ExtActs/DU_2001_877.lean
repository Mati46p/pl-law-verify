import PlLaw.Ext

/-! DU/2001/877: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_877
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1967/220" => .uchylony
  | "DU/1972/345" => .uchylony
  | "DU/1974/117" => .obowiazujacy
  | "DU/1974/282" => .uchylony
  | "DU/1983/68" => .uchylony
  | "DU/1983/79" => .uchylony
  | "DU/1985/181" => .uchylony
  | "DU/1985/85" => .obowiazujacy
  | "DU/1989/192" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/180" => .uchylony
  | "DU/1990/206" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1991/442" => .uchylony
  | "DU/1991/450" => .uchylony
  | "DU/1992/16" => .uchylony
  | "DU/1992/18" => .uchylony
  | "DU/1992/254" => .obowiazujacy
  | "DU/1992/84" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1993/602" => .obowiazujacy
  | "DU/1994/165" => .uchylony
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/36" => .obowiazujacy
  | "DU/1995/163" => .uchylony
  | "DU/1995/17" => .uchylony
  | "DU/1995/433" => .obowiazujacy
  | "DU/1995/681" => .obowiazujacy
  | "DU/1996/283" => .uchylony
  | "DU/1996/44" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/56" => .obowiazujacy
  | "DU/1996/636" => .uchylony
  | "DU/1996/647" => .uchylony
  | "DU/1997/153" => .uchylony
  | "DU/1997/31" => .obowiazujacy
  | "DU/1997/449" => .uchylony
  | "DU/1997/495" => .uchylony
  | "DU/1997/496" => .uchylony
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/678" => .obowiazujacy
  | "DU/1997/680" => .uchylony
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/883" => .uchylony
  | "DU/1997/943" => .obowiazujacy
  | "DU/1997/944" => .uchylony
  | "DU/1998/1114" => .uchylony
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/886" => .uchylony
  | "DU/1999/1063" => .obowiazujacy
  | "DU/1999/1178" => .uchylony
  | "DU/1999/1215" => .obowiazujacy
  | "DU/1999/1255" => .obowiazujacy
  | "DU/1999/483" => .uchylony
  | "DU/1999/500" => .uchylony
  | "DU/1999/526" => .uchylony
  | "DU/1999/548" => .obowiazujacy
  | "DU/1999/572" => .uchylony
  | "DU/1999/931" => .obowiazujacy
  | "DU/2000/1092" => .uchylony
  | "DU/2000/1103" => .obowiazujacy
  | "DU/2000/1156" => .uchylony
  | "DU/2000/1216" => .uchylony
  | "DU/2000/1313" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/5" => .uchylony
  | "DU/2000/550" => .uchylony
  | "DU/2000/70" => .obowiazujacy
  | "DU/2000/816" => .obowiazujacy
  | "DU/2000/852" => .uchylony
  | "DU/2001/143" => .obowiazujacy
  | "DU/2001/24" => .obowiazujacy
  | "DU/2001/298" => .uchylony
  | "DU/2001/465" => .obowiazujacy
  | "DU/2001/506" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1992/174"⟩, ⟨0, "DU/1992/254"⟩, ⟨0, "DU/1996/56"⟩, ⟨0, "DU/1996/496"⟩, ⟨0, "DU/1997/31"⟩, ⟨0, "DU/1997/554"⟩, ⟨0, "DU/1997/770"⟩, ⟨0, "DU/1998/961"⟩, ⟨0, "DU/2000/136"⟩, ⟨0, "DU/2001/506"⟩, ⟨69, "DU/1985/85"⟩, ⟨69, "DU/1989/192"⟩, ⟨75, "DU/1990/206"⟩, ⟨75, "DU/1992/84"⟩, ⟨75, "DU/1993/602"⟩, ⟨75, "DU/1994/37"⟩, ⟨75, "DU/1995/681"⟩, ⟨75, "DU/1998/668"⟩, ⟨75, "DU/1998/1118"⟩, ⟨75, "DU/1974/117"⟩, ⟨78, "DU/1997/678"⟩, ⟨78, "DU/1997/943"⟩, ⟨78, "DU/1999/1255"⟩, ⟨84, "DU/2001/465"⟩, ⟨84, "DU/1990/179"⟩, ⟨116, "DU/1999/548"⟩, ⟨116, "DU/1999/1255"⟩, ⟨173, "DU/1991/400"⟩, ⟨173, "DU/1992/86"⟩, ⟨173, "DU/1992/254"⟩, ⟨173, "DU/1994/214"⟩, ⟨173, "DU/1996/496"⟩, ⟨173, "DU/1996/723"⟩, ⟨173, "DU/1997/554"⟩, ⟨173, "DU/1998/668"⟩, ⟨173, "DU/1999/436"⟩, ⟨173, "DU/1999/1255"⟩, ⟨173, "DU/2001/874"⟩, ⟨215, "DU/1999/931"⟩, ⟨215, "DU/2000/816"⟩, ⟨215, "DU/2000/1103"⟩, ⟨215, "DU/2001/143"⟩, ⟨218, "DU/1994/36"⟩, ⟨218, "DU/1996/1"⟩, ⟨218, "DU/1998/1118"⟩, ⟨218, "DU/1999/1215"⟩, ⟨218, "DU/2000/1313"⟩, ⟨223, "DU/1994/214"⟩, ⟨223, "DU/1998/1118"⟩, ⟨223, "DU/1999/1215"⟩, ⟨223, "DU/2000/1313"⟩, ⟨239, "DU/1995/433"⟩, ⟨239, "DU/1996/496"⟩, ⟨239, "DU/1997/31"⟩, ⟨239, "DU/1997/506"⟩, ⟨239, "DU/1997/678"⟩, ⟨239, "DU/1998/668"⟩, ⟨239, "DU/1999/964"⟩, ⟨239, "DU/1999/1063"⟩, ⟨239, "DU/2000/70"⟩, ⟨239, "DU/2001/24"⟩, ⟨261, "DU/1996/496"⟩, ⟨261, "DU/1997/554"⟩, ⟨261, "DU/1999/1255"⟩, ⟨308, "DU/1999/931"⟩, ⟨308, "DU/2000/1103"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1992/16"⟩, ⟨0, "DU/1994/165"⟩, ⟨0, "DU/1996/44"⟩, ⟨0, "DU/1997/153"⟩, ⟨0, "DU/1997/495"⟩, ⟨0, "DU/1997/944"⟩, ⟨0, "DU/1998/1114"⟩, ⟨0, "DU/1999/500"⟩, ⟨0, "DU/2000/1156"⟩, ⟨0, "DU/1967/220"⟩, ⟨69, "DU/1972/345"⟩, ⟨69, "DU/1983/79"⟩, ⟨69, "DU/1985/181"⟩, ⟨75, "DU/1983/68"⟩, ⟨75, "DU/1991/450"⟩, ⟨75, "DU/1995/17"⟩, ⟨75, "DU/1996/636"⟩, ⟨75, "DU/1997/153"⟩, ⟨78, "DU/1992/18"⟩, ⟨78, "DU/1995/17"⟩, ⟨78, "DU/1995/163"⟩, ⟨78, "DU/1996/44"⟩, ⟨78, "DU/1996/647"⟩, ⟨78, "DU/1997/496"⟩, ⟨78, "DU/1999/500"⟩, ⟨78, "DU/1974/282"⟩, ⟨84, "DU/2000/1092"⟩, ⟨116, "DU/1999/526"⟩, ⟨116, "DU/2000/852"⟩, ⟨116, "DU/1990/180"⟩, ⟨173, "DU/1995/17"⟩, ⟨173, "DU/1995/163"⟩, ⟨173, "DU/1997/153"⟩, ⟨173, "DU/1997/680"⟩, ⟨215, "DU/1999/572"⟩, ⟨215, "DU/2000/1216"⟩, ⟨215, "DU/1991/442"⟩, ⟨218, "DU/1995/17"⟩, ⟨218, "DU/1997/153"⟩, ⟨218, "DU/1997/944"⟩, ⟨223, "DU/1995/17"⟩, ⟨223, "DU/1997/153"⟩, ⟨223, "DU/2001/298"⟩, ⟨239, "DU/2000/550"⟩, ⟨261, "DU/1996/283"⟩, ⟨261, "DU/1997/153"⟩, ⟨261, "DU/1997/883"⟩, ⟨261, "DU/2000/5"⟩, ⟨308, "DU/1997/449"⟩, ⟨308, "DU/1998/886"⟩, ⟨308, "DU/1999/483"⟩, ⟨308, "DU/1999/1178"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_877

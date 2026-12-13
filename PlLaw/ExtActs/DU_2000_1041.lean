import PlLaw.Ext

/-! DU/2000/1041: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_1041
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/31" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/509" => .uchylony
  | "DU/1994/600" => .obowiazujacy
  | "DU/1996/405" => .uchylony
  | "DU/1996/409" => .obowiazujacy
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/622" => .obowiazujacy
  | "DU/1996/704" => .obowiazujacy
  | "DU/1996/74" => .uchylony
  | "DU/1996/775" => .obowiazujacy
  | "DU/1997/153" => .uchylony
  | "DU/1997/24" => .obowiazujacy
  | "DU/1997/43" => .obowiazujacy
  | "DU/1997/468" => .uchylony
  | "DU/1997/509" => .uchylony
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/734" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/775" => .obowiazujacy
  | "DU/1997/780" => .uchylony
  | "DU/1998/1014" => .uchylony
  | "DU/1998/1060" => .obowiazujacy
  | "DU/1998/1116" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/1119" => .uchylony
  | "DU/1998/1126" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/756" => .obowiazujacy
  | "DU/1998/787" => .uchylony
  | "DU/1998/872" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1998/929" => .uchylony
  | "DU/1998/983" => .uchylony
  | "DU/1999/1236" => .uchylony
  | "DU/1999/1255" => .obowiazujacy
  | "DU/1999/1256" => .obowiazujacy
  | "DU/1999/1281" => .uchylony
  | "DU/1999/360" => .obowiazujacy
  | "DU/1999/439" => .uchylony
  | "DU/1999/483" => .uchylony
  | "DU/1999/485" => .uchylony
  | "DU/1999/636" => .obowiazujacy
  | "DU/1999/700" => .uchylony
  | "DU/1999/777" => .uchylony
  | "DU/1999/778" => .obowiazujacy
  | "DU/1999/802" => .uchylony
  | "DU/2000/1009" => .obowiazujacy
  | "DU/2000/118" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/228" => .obowiazujacy
  | "DU/2000/230" => .uchylony
  | "DU/2000/239" => .obowiazujacy
  | "DU/2000/306" => .obowiazujacy
  | "DU/2000/46" => .uchylony
  | "DU/2000/550" => .uchylony
  | "DU/2000/552" => .obowiazujacy
  | "DU/2000/632" => .obowiazujacy
  | "DU/2000/67" => .obowiazujacy
  | "DU/2000/679" => .uchylony
  | "DU/2000/69" => .obowiazujacy
  | "DU/2000/70" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2000/946" => .uchylony
  | "DU/2000/958" => .obowiazujacy
  | "DU/2000/983" => .obowiazujacy
  | "DU/2000/985" => .obowiazujacy
  | "DU/2000/988" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨24, "DU/1996/261"⟩, ⟨24, "DU/1996/496"⟩, ⟨24, "DU/1996/622"⟩, ⟨24, "DU/1997/43"⟩, ⟨24, "DU/1997/679"⟩, ⟨24, "DU/1997/686"⟩, ⟨24, "DU/1997/734"⟩, ⟨24, "DU/1997/775"⟩, ⟨24, "DU/1998/1126"⟩, ⟨24, "DU/2000/306"⟩, ⟨24, "DU/2000/552"⟩, ⟨24, "DU/2000/718"⟩, ⟨24, "DU/2000/985"⟩, ⟨24, "DU/2000/1009"⟩, ⟨24, "DU/1990/95"⟩, ⟨25, "DU/1991/31"⟩, ⟨25, "DU/1991/444"⟩, ⟨25, "DU/1992/86"⟩, ⟨25, "DU/1994/600"⟩, ⟨25, "DU/1996/409"⟩, ⟨25, "DU/1996/704"⟩, ⟨25, "DU/1997/24"⟩, ⟨25, "DU/1997/689"⟩, ⟨25, "DU/1997/770"⟩, ⟨25, "DU/1998/668"⟩, ⟨25, "DU/1998/1058"⟩, ⟨25, "DU/2000/983"⟩, ⟨31, "DU/2000/67"⟩, ⟨34, "DU/1996/775"⟩, ⟨34, "DU/1997/770"⟩, ⟨35, "DU/1998/756"⟩, ⟨35, "DU/1998/887"⟩, ⟨35, "DU/1998/1116"⟩, ⟨35, "DU/1999/1255"⟩, ⟨35, "DU/2000/136"⟩, ⟨36, "DU/1998/578"⟩, ⟨36, "DU/2000/136"⟩, ⟨36, "DU/2000/306"⟩, ⟨36, "DU/2000/552"⟩, ⟨36, "DU/2000/718"⟩, ⟨36, "DU/2000/985"⟩, ⟨36, "DU/2000/1009"⟩, ⟨37, "DU/1998/576"⟩, ⟨37, "DU/1998/1060"⟩, ⟨37, "DU/1998/1126"⟩, ⟨37, "DU/2000/136"⟩, ⟨37, "DU/2000/306"⟩, ⟨37, "DU/2000/718"⟩, ⟨37, "DU/2000/985"⟩, ⟨37, "DU/2000/1009"⟩, ⟨38, "DU/1998/872"⟩, ⟨38, "DU/1998/1126"⟩, ⟨38, "DU/2000/70"⟩, ⟨38, "DU/2000/136"⟩, ⟨38, "DU/2000/228"⟩, ⟨38, "DU/2000/239"⟩, ⟨38, "DU/2000/632"⟩, ⟨39, "DU/1998/887"⟩, ⟨39, "DU/1998/1118"⟩, ⟨39, "DU/1999/228"⟩, ⟨39, "DU/1999/636"⟩, ⟨39, "DU/1999/875"⟩, ⟨39, "DU/1999/1256"⟩, ⟨39, "DU/2000/118"⟩, ⟨40, "DU/1999/360"⟩, ⟨40, "DU/1999/778"⟩, ⟨40, "DU/1999/1255"⟩, ⟨40, "DU/2000/69"⟩, ⟨40, "DU/2000/136"⟩, ⟨41, "DU/2000/136"⟩, ⟨45, "DU/2000/958"⟩, ⟨45, "DU/1991/444"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1998/983"⟩, ⟨0, "DU/1998/1119"⟩, ⟨24, "DU/1996/74"⟩, ⟨24, "DU/1998/1014"⟩, ⟨25, "DU/1997/780"⟩, ⟨25, "DU/1998/983"⟩, ⟨31, "DU/1998/787"⟩, ⟨31, "DU/1998/1119"⟩, ⟨31, "DU/1999/1281"⟩, ⟨31, "DU/2000/46"⟩, ⟨31, "DU/2000/946"⟩, ⟨31, "DU/2000/988"⟩, ⟨31, "DU/1994/509"⟩, ⟨34, "DU/1996/405"⟩, ⟨34, "DU/1997/509"⟩, ⟨34, "DU/2000/550"⟩, ⟨35, "DU/1997/153"⟩, ⟨35, "DU/1997/468"⟩, ⟨35, "DU/1998/929"⟩, ⟨35, "DU/1999/439"⟩, ⟨35, "DU/1999/483"⟩, ⟨35, "DU/1999/700"⟩, ⟨35, "DU/1999/777"⟩, ⟨35, "DU/1999/802"⟩, ⟨35, "DU/1999/1236"⟩, ⟨35, "DU/2000/230"⟩, ⟨36, "DU/1998/1014"⟩, ⟨37, "DU/1998/1014"⟩, ⟨37, "DU/2000/550"⟩, ⟨39, "DU/1999/802"⟩, ⟨40, "DU/1998/1014"⟩, ⟨40, "DU/1999/485"⟩, ⟨40, "DU/2000/550"⟩, ⟨42, "DU/2000/550"⟩, ⟨45, "DU/2000/679"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_1041

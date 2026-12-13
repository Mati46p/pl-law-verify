import PlLaw.Ext

/-! DU/2001/1196: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_1196
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1985/170" => .uchylony
  | "DU/1990/19" => .uchylony
  | "DU/1990/298" => .uchylony
  | "DU/1990/59" => .uchylony
  | "DU/1991/372" => .uchylony
  | "DU/1991/457" => .uchylony
  | "DU/1991/491" => .uchylony
  | "DU/1992/84" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/1" => .uchylony
  | "DU/1994/344" => .uchylony
  | "DU/1995/2" => .uchylony
  | "DU/1995/221" => .uchylony
  | "DU/1995/420" => .uchylony
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/493" => .uchylony
  | "DU/1996/561" => .obowiazujacy
  | "DU/1996/775" => .obowiazujacy
  | "DU/1997/1083" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/511" => .obowiazujacy
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/673" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/754" => .uchylony
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1997/945" => .uchylony
  | "DU/1998/1014" => .uchylony
  | "DU/1998/1112" => .uchylony
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/669" => .obowiazujacy
  | "DU/1998/715" => .obowiazujacy
  | "DU/1998/773" => .uchylony
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/1062" => .obowiazujacy
  | "DU/1999/1178" => .uchylony
  | "DU/1999/1256" => .obowiazujacy
  | "DU/1999/437" => .uchylony
  | "DU/1999/636" => .obowiazujacy
  | "DU/1999/802" => .uchylony
  | "DU/1999/95" => .uchylony
  | "DU/2000/1027" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1041" => .obowiazujacy
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2000/1100" => .uchylony
  | "DU/2000/1104" => .obowiazujacy
  | "DU/2000/1167" => .uchylony
  | "DU/2000/118" => .obowiazujacy
  | "DU/2000/1191" => .uchylony
  | "DU/2000/1216" => .uchylony
  | "DU/2000/1228" => .obowiazujacy
  | "DU/2000/1249" => .obowiazujacy
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/1315" => .obowiazujacy
  | "DU/2000/1319" => .uchylony
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/270" => .uchylony
  | "DU/2000/306" => .obowiazujacy
  | "DU/2000/383" => .obowiazujacy
  | "DU/2000/543" => .uchylony
  | "DU/2000/550" => .uchylony
  | "DU/2000/654" => .uchylony
  | "DU/2000/693" => .obowiazujacy
  | "DU/2000/700" => .obowiazujacy
  | "DU/2000/702" => .obowiazujacy
  | "DU/2000/703" => .obowiazujacy
  | "DU/2000/948" => .obowiazujacy
  | "DU/2000/958" => .obowiazujacy
  | "DU/2001/1080" => .uchylony
  | "DU/2001/1117" => .obowiazujacy
  | "DU/2001/1150" => .obowiazujacy
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2001/1194" => .obowiazujacy
  | "DU/2001/166" => .obowiazujacy
  | "DU/2001/167" => .obowiazujacy
  | "DU/2001/26" => .uchylony
  | "DU/2001/298" => .uchylony
  | "DU/2001/388" => .uchylony
  | "DU/2001/45" => .obowiazujacy
  | "DU/2001/459" => .obowiazujacy
  | "DU/2001/475" => .uchylony
  | "DU/2001/580" => .uchylony
  | "DU/2001/637" => .obowiazujacy
  | "DU/2001/64" => .obowiazujacy
  | "DU/2001/745" => .obowiazujacy
  | "DU/2001/748" => .obowiazujacy
  | "DU/2001/813" => .uchylony
  | "DU/2001/876" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨31, "DU/2000/700"⟩, ⟨31, "DU/2000/958"⟩, ⟨31, "DU/2000/1228"⟩, ⟨31, "DU/2000/1315"⟩, ⟨31, "DU/2001/1150"⟩, ⟨31, "DU/2001/1190"⟩, ⟨31, "DU/1992/86"⟩, ⟨33, "DU/2000/1037"⟩, ⟨33, "DU/2001/1117"⟩, ⟨35, "DU/1996/561"⟩, ⟨35, "DU/1996/775"⟩, ⟨35, "DU/1997/184"⟩, ⟨35, "DU/1997/603"⟩, ⟨35, "DU/1997/673"⟩, ⟨35, "DU/1997/770"⟩, ⟨35, "DU/1997/926"⟩, ⟨35, "DU/1998/668"⟩, ⟨35, "DU/1999/400"⟩, ⟨35, "DU/2000/180"⟩, ⟨35, "DU/2000/306"⟩, ⟨35, "DU/2000/383"⟩, ⟨35, "DU/2000/703"⟩, ⟨35, "DU/2000/948"⟩, ⟨35, "DU/2000/1315"⟩, ⟨35, "DU/2001/637"⟩, ⟨35, "DU/2001/745"⟩, ⟨35, "DU/2001/807"⟩, ⟨36, "DU/1998/669"⟩, ⟨36, "DU/1998/715"⟩, ⟨36, "DU/2000/702"⟩, ⟨36, "DU/2000/1037"⟩, ⟨36, "DU/2000/1099"⟩, ⟨36, "DU/2000/1315"⟩, ⟨36, "DU/2001/1189"⟩, ⟨37, "DU/1997/926"⟩, ⟨37, "DU/1997/1083"⟩, ⟨37, "DU/1998/668"⟩, ⟨37, "DU/1999/1062"⟩, ⟨37, "DU/2000/1037"⟩, ⟨37, "DU/2000/1268"⟩, ⟨37, "DU/2000/1315"⟩, ⟨37, "DU/2001/166"⟩, ⟨37, "DU/2001/459"⟩, ⟨37, "DU/2001/1189"⟩, ⟨67, "DU/1998/887"⟩, ⟨67, "DU/1998/1118"⟩, ⟨67, "DU/1999/228"⟩, ⟨67, "DU/1999/636"⟩, ⟨67, "DU/1999/875"⟩, ⟨67, "DU/1999/1256"⟩, ⟨67, "DU/2000/118"⟩, ⟨67, "DU/2000/1041"⟩, ⟨67, "DU/2000/1104"⟩, ⟨67, "DU/2000/1249"⟩, ⟨67, "DU/2001/64"⟩, ⟨67, "DU/2001/459"⟩, ⟨67, "DU/2001/748"⟩, ⟨67, "DU/2001/1189"⟩, ⟨67, "DU/2001/1194"⟩, ⟨72, "DU/1997/770"⟩, ⟨72, "DU/2001/45"⟩, ⟨86, "DU/1995/574"⟩, ⟨86, "DU/1997/554"⟩, ⟨86, "DU/1998/668"⟩, ⟨86, "DU/2000/702"⟩, ⟨86, "DU/2000/1037"⟩, ⟨97, "DU/1997/484"⟩, ⟨97, "DU/1997/511"⟩, ⟨97, "DU/2000/693"⟩, ⟨97, "DU/2000/958"⟩, ⟨97, "DU/2001/167"⟩, ⟨97, "DU/2001/876"⟩, ⟨111, "DU/1992/84"⟩, ⟨111, "DU/1996/110"⟩, ⟨111, "DU/2000/136"⟩, ⟨129, "DU/1996/775"⟩, ⟨129, "DU/1997/673"⟩, ⟨129, "DU/1997/741"⟩, ⟨129, "DU/1997/943"⟩, ⟨133, "DU/2001/1189"⟩, ⟨139, "DU/2000/136"⟩, ⟨139, "DU/2000/1027"⟩, ⟨146, "DU/2000/1037"⟩, ⟨161, "DU/1997/741"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨31, "DU/2000/654"⟩, ⟨31, "DU/2000/1100"⟩, ⟨35, "DU/1997/945"⟩, ⟨35, "DU/1999/1178"⟩, ⟨36, "DU/1997/754"⟩, ⟨36, "DU/1997/945"⟩, ⟨36, "DU/2000/270"⟩, ⟨36, "DU/2000/1191"⟩, ⟨36, "DU/2000/1216"⟩, ⟨37, "DU/1999/95"⟩, ⟨37, "DU/2000/1216"⟩, ⟨37, "DU/2001/475"⟩, ⟨67, "DU/1999/802"⟩, ⟨67, "DU/2001/298"⟩, ⟨67, "DU/2001/1080"⟩, ⟨72, "DU/1995/2"⟩, ⟨72, "DU/1995/221"⟩, ⟨72, "DU/1998/1112"⟩, ⟨72, "DU/2001/1080"⟩, ⟨86, "DU/1995/420"⟩, ⟨86, "DU/1997/754"⟩, ⟨97, "DU/2000/550"⟩, ⟨111, "DU/1990/19"⟩, ⟨111, "DU/1990/59"⟩, ⟨111, "DU/1990/298"⟩, ⟨111, "DU/1991/372"⟩, ⟨111, "DU/1991/457"⟩, ⟨111, "DU/1991/491"⟩, ⟨111, "DU/1994/1"⟩, ⟨129, "DU/1996/493"⟩, ⟨129, "DU/1998/1014"⟩, ⟨129, "DU/2000/550"⟩, ⟨129, "DU/2001/26"⟩, ⟨133, "DU/2000/1319"⟩, ⟨139, "DU/1998/773"⟩, ⟨139, "DU/1999/437"⟩, ⟨139, "DU/2000/1167"⟩, ⟨139, "DU/2001/580"⟩, ⟨139, "DU/2001/813"⟩, ⟨139, "DU/1994/344"⟩, ⟨144, "DU/2001/388"⟩, ⟨144, "DU/1985/170"⟩, ⟨161, "DU/2000/543"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_1196

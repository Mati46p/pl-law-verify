import PlLaw.Ext

/-! DU/2001/907: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_907
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1974/230" => .uchylony
  | "DU/1975/105" => .uchylony
  | "DU/1980/6" => .uchylony
  | "DU/1983/144" => .uchylony
  | "DU/1983/201" => .uchylony
  | "DU/1989/139" => .uchylony
  | "DU/1989/192" => .obowiazujacy
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/206" => .obowiazujacy
  | "DU/1990/222" => .uchylony
  | "DU/1991/131" => .obowiazujacy
  | "DU/1991/335" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/422" => .uchylony
  | "DU/1992/86" => .obowiazujacy
  | "DU/1993/183" => .uchylony
  | "DU/1993/202" => .uchylony
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/196" => .uchylony
  | "DU/1994/385" => .obowiazujacy
  | "DU/1994/96" => .uchylony
  | "DU/1995/17" => .uchylony
  | "DU/1995/243" => .obowiazujacy
  | "DU/1995/368" => .uchylony
  | "DU/1995/418" => .obowiazujacy
  | "DU/1995/446" => .uchylony
  | "DU/1995/515" => .obowiazujacy
  | "DU/1995/60" => .obowiazujacy
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/335" => .uchylony
  | "DU/1996/461" => .obowiazujacy
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1996/622" => .obowiazujacy
  | "DU/1996/647" => .uchylony
  | "DU/1996/686" => .obowiazujacy
  | "DU/1997/153" => .uchylony
  | "DU/1997/164" => .obowiazujacy
  | "DU/1997/296" => .uchylony
  | "DU/1997/298" => .uchylony
  | "DU/1997/299" => .uchylony
  | "DU/1997/468" => .uchylony
  | "DU/1997/471" => .obowiazujacy
  | "DU/1997/518" => .obowiazujacy
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/592" => .uchylony
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/726" => .obowiazujacy
  | "DU/1997/739" => .uchylony
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/885" => .uchylony
  | "DU/1997/971" => .obowiazujacy
  | "DU/1998/1014" => .uchylony
  | "DU/1998/1116" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/1119" => .uchylony
  | "DU/1998/1126" => .obowiazujacy
  | "DU/1998/486" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/717" => .obowiazujacy
  | "DU/1998/756" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1998/929" => .uchylony
  | "DU/1998/983" => .uchylony
  | "DU/1999/1178" => .uchylony
  | "DU/1999/1236" => .uchylony
  | "DU/1999/1255" => .obowiazujacy
  | "DU/1999/360" => .obowiazujacy
  | "DU/1999/439" => .uchylony
  | "DU/1999/483" => .uchylony
  | "DU/1999/485" => .uchylony
  | "DU/1999/690" => .obowiazujacy
  | "DU/1999/700" => .uchylony
  | "DU/1999/777" => .uchylony
  | "DU/1999/778" => .obowiazujacy
  | "DU/1999/802" => .uchylony
  | "DU/1999/853" => .obowiazujacy
  | "DU/2000/1008" => .uchylony
  | "DU/2000/1041" => .obowiazujacy
  | "DU/2000/1100" => .uchylony
  | "DU/2000/1104" => .obowiazujacy
  | "DU/2000/1157" => .uchylony
  | "DU/2000/1228" => .obowiazujacy
  | "DU/2000/1251" => .uchylony
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/1311" => .uchylony
  | "DU/2000/1315" => .obowiazujacy
  | "DU/2000/1319" => .uchylony
  | "DU/2000/1324" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/176" => .uchylony
  | "DU/2000/230" => .uchylony
  | "DU/2000/270" => .uchylony
  | "DU/2000/5" => .uchylony
  | "DU/2000/543" => .uchylony
  | "DU/2000/550" => .uchylony
  | "DU/2000/552" => .obowiazujacy
  | "DU/2000/654" => .uchylony
  | "DU/2000/69" => .obowiazujacy
  | "DU/2000/700" => .obowiazujacy
  | "DU/2000/703" => .obowiazujacy
  | "DU/2000/704" => .uchylony
  | "DU/2000/718" => .obowiazujacy
  | "DU/2000/816" => .obowiazujacy
  | "DU/2000/958" => .obowiazujacy
  | "DU/2000/991" => .uchylony
  | "DU/2001/27" => .obowiazujacy
  | "DU/2001/43" => .obowiazujacy
  | "DU/2001/452" => .uchylony
  | "DU/2001/459" => .obowiazujacy
  | "DU/2001/497" => .obowiazujacy
  | "DU/2001/499" => .uchylony
  | "DU/2001/508" => .obowiazujacy
  | "DU/2001/539" => .obowiazujacy
  | "DU/2001/634" => .uchylony
  | "DU/2001/637" => .obowiazujacy
  | "DU/2001/64" => .obowiazujacy
  | "DU/2001/747" => .obowiazujacy
  | "DU/2001/764" => .uchylony
  | "DU/2001/784" => .uchylony
  | "DU/2001/811" => .obowiazujacy
  | "DU/2001/906" => .obowiazujacy
  | "DU/2001/907" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨5, "DU/2000/700"⟩, ⟨5, "DU/2000/958"⟩, ⟨5, "DU/2000/1228"⟩, ⟨5, "DU/2000/1315"⟩, ⟨5, "DU/1992/86"⟩, ⟨6, "DU/2000/703"⟩, ⟨6, "DU/2000/816"⟩, ⟨6, "DU/2000/1104"⟩, ⟨6, "DU/2000/1228"⟩, ⟨6, "DU/2000/1324"⟩, ⟨6, "DU/2001/27"⟩, ⟨6, "DU/2001/64"⟩, ⟨6, "DU/2001/539"⟩, ⟨6, "DU/1991/350"⟩, ⟨23, "DU/2001/906"⟩, ⟨61, "DU/1995/60"⟩, ⟨61, "DU/1995/418"⟩, ⟨61, "DU/1996/719"⟩, ⟨61, "DU/1997/504"⟩, ⟨61, "DU/1997/690"⟩, ⟨61, "DU/1997/770"⟩, ⟨61, "DU/1997/1044"⟩, ⟨61, "DU/1999/243"⟩, ⟨61, "DU/1999/702"⟩, ⟨61, "DU/1999/778"⟩, ⟨61, "DU/2000/1315"⟩, ⟨61, "DU/2001/744"⟩, ⟨63, "DU/2000/1041"⟩, ⟨63, "DU/2001/459"⟩, ⟨63, "DU/2001/574"⟩, ⟨69, "DU/1998/756"⟩, ⟨69, "DU/1998/887"⟩, ⟨69, "DU/1998/1116"⟩, ⟨69, "DU/1999/1255"⟩, ⟨69, "DU/2000/136"⟩, ⟨69, "DU/2000/1041"⟩, ⟨69, "DU/2001/64"⟩, ⟨69, "DU/2001/539"⟩, ⟨81, "DU/1999/360"⟩, ⟨81, "DU/1999/778"⟩, ⟨81, "DU/1999/1255"⟩, ⟨81, "DU/2000/69"⟩, ⟨81, "DU/2000/136"⟩, ⟨81, "DU/2000/1041"⟩, ⟨81, "DU/2000/1315"⟩, ⟨81, "DU/2001/497"⟩, ⟨86, "DU/1960/168"⟩, ⟨87, "DU/1960/168"⟩, ⟨88, "DU/1995/515"⟩, ⟨88, "DU/1997/471"⟩, ⟨88, "DU/1997/679"⟩, ⟨88, "DU/1997/971"⟩, ⟨88, "DU/1998/1126"⟩, ⟨88, "DU/1999/853"⟩, ⟨88, "DU/2000/552"⟩, ⟨88, "DU/2001/508"⟩, ⟨91, "DU/1999/690"⟩, ⟨91, "DU/2001/907"⟩, ⟨94, "DU/1997/741"⟩, ⟨97, "DU/1996/496"⟩, ⟨97, "DU/1997/554"⟩, ⟨97, "DU/1997/726"⟩, ⟨97, "DU/1998/668"⟩, ⟨97, "DU/2000/1268"⟩, ⟨112, "DU/1989/192"⟩, ⟨112, "DU/1990/198"⟩, ⟨112, "DU/1991/131"⟩, ⟨112, "DU/1991/335"⟩, ⟨112, "DU/1995/243"⟩, ⟨112, "DU/1996/496"⟩, ⟨112, "DU/1997/554"⟩, ⟨112, "DU/1998/668"⟩, ⟨112, "DU/2000/136"⟩, ⟨112, "DU/2000/1268"⟩, ⟨112, "DU/2001/43"⟩, ⟨112, "DU/2001/747"⟩, ⟨119, "DU/1996/561"⟩, ⟨119, "DU/1996/686"⟩, ⟨119, "DU/1997/518"⟩, ⟨119, "DU/1997/770"⟩, ⟨119, "DU/1998/486"⟩, ⟨119, "DU/1998/717"⟩, ⟨119, "DU/1994/163"⟩, ⟨121, "DU/1974/141"⟩, ⟨124, "DU/1974/141"⟩, ⟨128, "DU/1989/192"⟩, ⟨128, "DU/1990/206"⟩, ⟨128, "DU/1996/110"⟩, ⟨128, "DU/1996/461"⟩, ⟨128, "DU/1998/668"⟩, ⟨128, "DU/1998/1118"⟩, ⟨135, "DU/1994/385"⟩, ⟨135, "DU/1997/164"⟩, ⟨135, "DU/1997/691"⟩, ⟨135, "DU/2001/637"⟩, ⟨138, "DU/1996/496"⟩, ⟨138, "DU/1996/622"⟩, ⟨138, "DU/1997/770"⟩, ⟨138, "DU/1998/668"⟩, ⟨138, "DU/2000/136"⟩, ⟨138, "DU/2000/718"⟩, ⟨138, "DU/2001/497"⟩, ⟨138, "DU/2001/811"⟩, ⟨139, "DU/1999/690"⟩, ⟨152, "DU/2001/574"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨5, "DU/2000/654"⟩, ⟨5, "DU/2000/1100"⟩, ⟨6, "DU/2000/176"⟩, ⟨6, "DU/2000/270"⟩, ⟨6, "DU/2001/764"⟩, ⟨6, "DU/2001/784"⟩, ⟨63, "DU/1998/983"⟩, ⟨63, "DU/1998/1119"⟩, ⟨69, "DU/1997/153"⟩, ⟨69, "DU/1997/468"⟩, ⟨69, "DU/1998/929"⟩, ⟨69, "DU/1999/439"⟩, ⟨69, "DU/1999/483"⟩, ⟨69, "DU/1999/700"⟩, ⟨69, "DU/1999/777"⟩, ⟨69, "DU/1999/802"⟩, ⟨69, "DU/1999/1236"⟩, ⟨69, "DU/2000/230"⟩, ⟨69, "DU/2000/1311"⟩, ⟨81, "DU/1998/1014"⟩, ⟨81, "DU/1999/485"⟩, ⟨81, "DU/2000/550"⟩, ⟨81, "DU/2000/1251"⟩, ⟨81, "DU/2001/499"⟩, ⟨88, "DU/1995/368"⟩, ⟨88, "DU/1997/739"⟩, ⟨88, "DU/2000/5"⟩, ⟨88, "DU/2000/704"⟩, ⟨88, "DU/2000/1008"⟩, ⟨94, "DU/2000/543"⟩, ⟨97, "DU/1994/96"⟩, ⟨97, "DU/1997/885"⟩, ⟨97, "DU/2000/1157"⟩, ⟨112, "DU/1974/230"⟩, ⟨112, "DU/1980/6"⟩, ⟨112, "DU/1983/201"⟩, ⟨112, "DU/1989/139"⟩, ⟨112, "DU/1990/222"⟩, ⟨112, "DU/1993/183"⟩, ⟨112, "DU/1994/96"⟩, ⟨112, "DU/1997/299"⟩, ⟨112, "DU/1997/885"⟩, ⟨112, "DU/2000/991"⟩, ⟨112, "DU/2000/1157"⟩, ⟨119, "DU/1996/335"⟩, ⟨119, "DU/1996/647"⟩, ⟨128, "DU/1983/144"⟩, ⟨128, "DU/1991/422"⟩, ⟨128, "DU/1995/17"⟩, ⟨128, "DU/1975/105"⟩, ⟨135, "DU/1993/202"⟩, ⟨135, "DU/1997/298"⟩, ⟨135, "DU/2000/1319"⟩, ⟨136, "DU/2000/704"⟩, ⟨138, "DU/1994/196"⟩, ⟨138, "DU/1995/446"⟩, ⟨138, "DU/1997/296"⟩, ⟨138, "DU/1997/592"⟩, ⟨138, "DU/1997/885"⟩, ⟨138, "DU/1999/1178"⟩, ⟨138, "DU/2000/550"⟩, ⟨138, "DU/2000/1157"⟩, ⟨138, "DU/2001/452"⟩, ⟨138, "DU/2001/634"⟩, ⟨138, "DU/2001/764"⟩, ⟨138, "DU/1980/6"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_907

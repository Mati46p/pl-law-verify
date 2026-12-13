import PlLaw.Ext

/-! DU/2001/1085: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_1085
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/230" => .uchylony
  | "DU/1980/6" => .uchylony
  | "DU/1983/201" => .uchylony
  | "DU/1989/139" => .uchylony
  | "DU/1989/192" => .obowiazujacy
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/222" => .uchylony
  | "DU/1991/131" => .obowiazujacy
  | "DU/1991/335" => .obowiazujacy
  | "DU/1991/492" => .uchylony
  | "DU/1993/183" => .uchylony
  | "DU/1994/196" => .uchylony
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/415" => .uchylony
  | "DU/1994/627" => .obowiazujacy
  | "DU/1994/96" => .uchylony
  | "DU/1995/243" => .obowiazujacy
  | "DU/1995/433" => .obowiazujacy
  | "DU/1995/446" => .uchylony
  | "DU/1995/78" => .obowiazujacy
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/622" => .obowiazujacy
  | "DU/1996/775" => .obowiazujacy
  | "DU/1997/1079" => .obowiazujacy
  | "DU/1997/296" => .uchylony
  | "DU/1997/299" => .uchylony
  | "DU/1997/31" => .obowiazujacy
  | "DU/1997/369" => .uchylony
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/592" => .uchylony
  | "DU/1997/628" => .obowiazujacy
  | "DU/1997/678" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/885" => .uchylony
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/715" => .obowiazujacy
  | "DU/1999/1063" => .obowiazujacy
  | "DU/1999/1178" => .uchylony
  | "DU/1999/1279" => .uchylony
  | "DU/1999/139" => .uchylony
  | "DU/1999/412" => .obowiazujacy
  | "DU/2000/1041" => .obowiazujacy
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2000/1126" => .uchylony
  | "DU/2000/1157" => .uchylony
  | "DU/2000/1158" => .obowiazujacy
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/272" => .uchylony
  | "DU/2000/550" => .uchylony
  | "DU/2000/70" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2000/958" => .obowiazujacy
  | "DU/2000/959" => .obowiazujacy
  | "DU/2000/960" => .uchylony
  | "DU/2000/991" => .uchylony
  | "DU/2001/1079" => .uchylony
  | "DU/2001/124" => .uchylony
  | "DU/2001/18" => .obowiazujacy
  | "DU/2001/24" => .obowiazujacy
  | "DU/2001/42" => .obowiazujacy
  | "DU/2001/43" => .obowiazujacy
  | "DU/2001/452" => .uchylony
  | "DU/2001/497" => .obowiazujacy
  | "DU/2001/537" => .uchylony
  | "DU/2001/610" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/628" => .uchylony
  | "DU/2001/634" => .uchylony
  | "DU/2001/638" => .uchylony
  | "DU/2001/747" => .obowiazujacy
  | "DU/2001/761" => .obowiazujacy
  | "DU/2001/764" => .uchylony
  | "DU/2001/811" => .obowiazujacy
  | "DU/2001/84" => .uchylony
  | "DU/2001/875" => .obowiazujacy
  | "DU/2001/877" => .obowiazujacy
  | "DU/2001/907" => .obowiazujacy
  | "DU/2001/954" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/2001/627"⟩, ⟨5, "DU/1996/496"⟩, ⟨5, "DU/1996/622"⟩, ⟨5, "DU/1997/770"⟩, ⟨5, "DU/1998/668"⟩, ⟨5, "DU/2000/136"⟩, ⟨5, "DU/2000/718"⟩, ⟨5, "DU/2001/497"⟩, ⟨5, "DU/2001/811"⟩, ⟨5, "DU/2001/907"⟩, ⟨6, "DU/1998/668"⟩, ⟨6, "DU/1998/715"⟩, ⟨6, "DU/2000/136"⟩, ⟨7, "DU/2001/761"⟩, ⟨7, "DU/2001/811"⟩, ⟨7, "DU/2001/875"⟩, ⟨98, "DU/1989/192"⟩, ⟨98, "DU/1990/198"⟩, ⟨98, "DU/1991/131"⟩, ⟨98, "DU/1991/335"⟩, ⟨98, "DU/1995/243"⟩, ⟨98, "DU/1996/496"⟩, ⟨98, "DU/1997/554"⟩, ⟨98, "DU/1998/668"⟩, ⟨98, "DU/2000/136"⟩, ⟨98, "DU/2000/1268"⟩, ⟨98, "DU/2001/43"⟩, ⟨98, "DU/2001/747"⟩, ⟨107, "DU/1995/78"⟩, ⟨107, "DU/1997/370"⟩, ⟨107, "DU/1997/505"⟩, ⟨107, "DU/1997/1079"⟩, ⟨107, "DU/1998/668"⟩, ⟨107, "DU/2000/136"⟩, ⟨107, "DU/2000/1268"⟩, ⟨107, "DU/2001/875"⟩, ⟨152, "DU/1989/192"⟩, ⟨152, "DU/1990/198"⟩, ⟨152, "DU/1991/131"⟩, ⟨152, "DU/1991/335"⟩, ⟨152, "DU/1995/243"⟩, ⟨152, "DU/1996/496"⟩, ⟨152, "DU/1997/554"⟩, ⟨152, "DU/1998/668"⟩, ⟨152, "DU/2000/136"⟩, ⟨152, "DU/2000/1268"⟩, ⟨152, "DU/2001/43"⟩, ⟨152, "DU/2001/747"⟩, ⟨198, "DU/1991/335"⟩, ⟨198, "DU/1996/496"⟩, ⟨198, "DU/1997/770"⟩, ⟨198, "DU/1997/943"⟩, ⟨198, "DU/1998/668"⟩, ⟨198, "DU/2000/136"⟩, ⟨198, "DU/2001/811"⟩, ⟨252, "DU/2000/1268"⟩, ⟨252, "DU/2001/42"⟩, ⟨252, "DU/1994/414"⟩, ⟨256, "DU/1999/412"⟩, ⟨256, "DU/2000/136"⟩, ⟨256, "DU/2000/1268"⟩, ⟨256, "DU/2001/42"⟩, ⟨262, "DU/1994/627"⟩, ⟨262, "DU/1996/496"⟩, ⟨262, "DU/1996/775"⟩, ⟨262, "DU/1998/668"⟩, ⟨262, "DU/2000/958"⟩, ⟨267, "DU/1995/78"⟩, ⟨267, "DU/1997/370"⟩, ⟨267, "DU/1997/505"⟩, ⟨267, "DU/1997/1079"⟩, ⟨267, "DU/1998/668"⟩, ⟨267, "DU/2000/136"⟩, ⟨267, "DU/2000/1268"⟩, ⟨267, "DU/2001/875"⟩, ⟨275, "DU/1995/433"⟩, ⟨275, "DU/1996/496"⟩, ⟨275, "DU/1997/31"⟩, ⟨275, "DU/1997/506"⟩, ⟨275, "DU/1997/678"⟩, ⟨275, "DU/1998/668"⟩, ⟨275, "DU/1999/964"⟩, ⟨275, "DU/1999/1063"⟩, ⟨275, "DU/2000/70"⟩, ⟨275, "DU/2001/24"⟩, ⟨275, "DU/2001/877"⟩, ⟨276, "DU/1996/622"⟩, ⟨276, "DU/1997/770"⟩, ⟨301, "DU/1997/628"⟩, ⟨301, "DU/1998/1018"⟩, ⟨301, "DU/2000/986"⟩, ⟨304, "DU/2000/1041"⟩, ⟨304, "DU/2000/1158"⟩, ⟨304, "DU/2001/497"⟩, ⟨309, "DU/2000/959"⟩, ⟨309, "DU/2000/1099"⟩, ⟨310, "DU/2001/43"⟩, ⟨310, "DU/2001/610"⟩, ⟨310, "DU/2001/811"⟩, ⟨315, "DU/2001/18"⟩, ⟨318, "DU/2001/43"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨3, "DU/2001/628"⟩, ⟨5, "DU/1994/196"⟩, ⟨5, "DU/1995/446"⟩, ⟨5, "DU/1997/296"⟩, ⟨5, "DU/1997/592"⟩, ⟨5, "DU/1997/885"⟩, ⟨5, "DU/1999/1178"⟩, ⟨5, "DU/2000/550"⟩, ⟨5, "DU/2000/1157"⟩, ⟨5, "DU/2001/452"⟩, ⟨5, "DU/2001/634"⟩, ⟨5, "DU/2001/764"⟩, ⟨5, "DU/1980/6"⟩, ⟨6, "DU/1997/592"⟩, ⟨6, "DU/1999/1178"⟩, ⟨6, "DU/2000/272"⟩, ⟨6, "DU/2000/991"⟩, ⟨6, "DU/2000/1157"⟩, ⟨7, "DU/2000/1157"⟩, ⟨98, "DU/1974/230"⟩, ⟨98, "DU/1980/6"⟩, ⟨98, "DU/1983/201"⟩, ⟨98, "DU/1989/139"⟩, ⟨98, "DU/1990/222"⟩, ⟨98, "DU/1993/183"⟩, ⟨98, "DU/1994/96"⟩, ⟨98, "DU/1997/299"⟩, ⟨98, "DU/1997/885"⟩, ⟨98, "DU/2000/991"⟩, ⟨98, "DU/2000/1157"⟩, ⟨108, "DU/2001/1079"⟩, ⟨108, "DU/1991/492"⟩, ⟨152, "DU/1974/230"⟩, ⟨152, "DU/1980/6"⟩, ⟨152, "DU/1983/201"⟩, ⟨152, "DU/1989/139"⟩, ⟨152, "DU/1990/222"⟩, ⟨152, "DU/1993/183"⟩, ⟨152, "DU/1994/96"⟩, ⟨152, "DU/1997/299"⟩, ⟨152, "DU/1997/885"⟩, ⟨152, "DU/2000/991"⟩, ⟨152, "DU/2000/1157"⟩, ⟨198, "DU/1997/885"⟩, ⟨198, "DU/2000/1157"⟩, ⟨198, "DU/2001/452"⟩, ⟨198, "DU/2001/638"⟩, ⟨226, "DU/2001/1079"⟩, ⟨226, "DU/1991/492"⟩, ⟨252, "DU/2000/1126"⟩, ⟨252, "DU/2000/1157"⟩, ⟨256, "DU/1999/139"⟩, ⟨256, "DU/1999/1279"⟩, ⟨256, "DU/2000/1157"⟩, ⟨256, "DU/2001/124"⟩, ⟨256, "DU/1994/415"⟩, ⟨262, "DU/1997/885"⟩, ⟨262, "DU/2000/550"⟩, ⟨262, "DU/2000/1157"⟩, ⟨275, "DU/2000/550"⟩, ⟨276, "DU/1997/369"⟩, ⟨276, "DU/2000/272"⟩, ⟨304, "DU/2000/550"⟩, ⟨310, "DU/2000/960"⟩, ⟨310, "DU/2001/954"⟩, ⟨324, "DU/2001/84"⟩, ⟨325, "DU/2001/537"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_1085

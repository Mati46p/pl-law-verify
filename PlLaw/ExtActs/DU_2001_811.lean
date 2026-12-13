import PlLaw.Ext

/-! DU/2001/811: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_811
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1980/6" => .uchylony
  | "DU/1981/23" => .uchylony
  | "DU/1985/276" => .uchylony
  | "DU/1989/178" => .obowiazujacy
  | "DU/1991/335" => .obowiazujacy
  | "DU/1994/196" => .uchylony
  | "DU/1995/439" => .obowiazujacy
  | "DU/1995/446" => .uchylony
  | "DU/1995/724" => .uchylony
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/622" => .obowiazujacy
  | "DU/1996/775" => .obowiazujacy
  | "DU/1997/117" => .uchylony
  | "DU/1997/296" => .uchylony
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/592" => .uchylony
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/885" => .uchylony
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/1126" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/717" => .obowiazujacy
  | "DU/1999/1178" => .uchylony
  | "DU/1999/483" => .uchylony
  | "DU/1999/751" => .uchylony
  | "DU/1999/928" => .uchylony
  | "DU/2000/1157" => .uchylony
  | "DU/2000/1158" => .obowiazujacy
  | "DU/2000/1314" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/489" => .uchylony
  | "DU/2000/550" => .uchylony
  | "DU/2000/718" => .obowiazujacy
  | "DU/2000/816" => .obowiazujacy
  | "DU/2000/852" => .uchylony
  | "DU/2000/960" => .uchylony
  | "DU/2001/18" => .obowiazujacy
  | "DU/2001/248" => .uchylony
  | "DU/2001/43" => .obowiazujacy
  | "DU/2001/452" => .uchylony
  | "DU/2001/475" => .uchylony
  | "DU/2001/497" => .obowiazujacy
  | "DU/2001/563" => .uchylony
  | "DU/2001/610" => .obowiazujacy
  | "DU/2001/634" => .uchylony
  | "DU/2001/638" => .uchylony
  | "DU/2001/761" => .obowiazujacy
  | "DU/2001/764" => .uchylony
  | "DU/2001/809" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨122, "DU/1995/439"⟩, ⟨122, "DU/1996/775"⟩, ⟨122, "DU/1997/554"⟩, ⟨122, "DU/1997/769"⟩, ⟨122, "DU/1998/632"⟩, ⟨122, "DU/1998/668"⟩, ⟨447, "DU/1989/178"⟩, ⟨447, "DU/1996/110"⟩, ⟨447, "DU/1996/496"⟩, ⟨447, "DU/1998/717"⟩, ⟨447, "DU/1998/1126"⟩, ⟨447, "DU/2001/809"⟩, ⟨448, "DU/1991/335"⟩, ⟨448, "DU/1996/496"⟩, ⟨448, "DU/1997/770"⟩, ⟨448, "DU/1997/943"⟩, ⟨448, "DU/1998/668"⟩, ⟨448, "DU/2000/136"⟩, ⟨451, "DU/2000/136"⟩, ⟨451, "DU/2000/718"⟩, ⟨451, "DU/2000/816"⟩, ⟨451, "DU/2000/1158"⟩, ⟨451, "DU/2000/1314"⟩, ⟨451, "DU/2001/18"⟩, ⟨451, "DU/2001/43"⟩, ⟨451, "DU/2001/761"⟩, ⟨451, "DU/1997/943"⟩, ⟨454, "DU/2001/43"⟩, ⟨454, "DU/2001/610"⟩, ⟨457, "DU/2001/761"⟩, ⟨460, "DU/1996/496"⟩, ⟨460, "DU/1996/622"⟩, ⟨460, "DU/1997/770"⟩, ⟨460, "DU/1998/668"⟩, ⟨460, "DU/2000/136"⟩, ⟨460, "DU/2000/718"⟩, ⟨460, "DU/2001/497"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨383, "DU/1997/117"⟩, ⟨447, "DU/1985/276"⟩, ⟨447, "DU/1999/483"⟩, ⟨447, "DU/1981/23"⟩, ⟨448, "DU/1997/885"⟩, ⟨448, "DU/2000/1157"⟩, ⟨448, "DU/2001/452"⟩, ⟨448, "DU/2001/638"⟩, ⟨449, "DU/1999/751"⟩, ⟨449, "DU/1999/1178"⟩, ⟨449, "DU/2001/248"⟩, ⟨449, "DU/1995/446"⟩, ⟨450, "DU/2001/563"⟩, ⟨450, "DU/1995/724"⟩, ⟨451, "DU/1999/928"⟩, ⟨451, "DU/2000/489"⟩, ⟨451, "DU/2000/550"⟩, ⟨451, "DU/2000/852"⟩, ⟨451, "DU/2001/475"⟩, ⟨451, "DU/2001/634"⟩, ⟨454, "DU/2000/960"⟩, ⟨457, "DU/2000/1157"⟩, ⟨460, "DU/1994/196"⟩, ⟨460, "DU/1995/446"⟩, ⟨460, "DU/1997/296"⟩, ⟨460, "DU/1997/592"⟩, ⟨460, "DU/1997/885"⟩, ⟨460, "DU/1999/1178"⟩, ⟨460, "DU/2000/550"⟩, ⟨460, "DU/2000/1157"⟩, ⟨460, "DU/2001/452"⟩, ⟨460, "DU/2001/634"⟩, ⟨460, "DU/2001/764"⟩, ⟨460, "DU/1980/6"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_811

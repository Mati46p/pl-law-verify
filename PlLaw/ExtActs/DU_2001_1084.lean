import PlLaw.Ext

/-! DU/2001/1084: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_1084
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/344" => .uchylony
  | "DU/1996/62" => .uchylony
  | "DU/1997/272" => .obowiazujacy
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/685" => .uchylony
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/1014" => .uchylony
  | "DU/1998/1015" => .uchylony
  | "DU/1998/1063" => .uchylony
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/1126" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/1998/872" => .obowiazujacy
  | "DU/1999/1178" => .uchylony
  | "DU/1999/1255" => .obowiazujacy
  | "DU/1999/399" => .obowiazujacy
  | "DU/1999/483" => .uchylony
  | "DU/1999/95" => .uchylony
  | "DU/2000/1009" => .obowiazujacy
  | "DU/2000/1027" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1041" => .obowiazujacy
  | "DU/2000/1092" => .uchylony
  | "DU/2000/1191" => .uchylony
  | "DU/2000/1193" => .obowiazujacy
  | "DU/2000/1216" => .uchylony
  | "DU/2000/1252" => .obowiazujacy
  | "DU/2000/1312" => .obowiazujacy
  | "DU/2000/1316" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/228" => .obowiazujacy
  | "DU/2000/239" => .obowiazujacy
  | "DU/2000/306" => .obowiazujacy
  | "DU/2000/483" => .obowiazujacy
  | "DU/2000/552" => .obowiazujacy
  | "DU/2000/632" => .obowiazujacy
  | "DU/2000/70" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2000/819" => .uchylony
  | "DU/2000/985" => .obowiazujacy
  | "DU/2001/1084" => .obowiazujacy
  | "DU/2001/424" => .uchylony
  | "DU/2001/465" => .obowiazujacy
  | "DU/2001/497" => .obowiazujacy
  | "DU/2001/64" => .obowiazujacy
  | "DU/2001/877" => .obowiazujacy
  | "DU/2001/961" => .obowiazujacy
  | "DU/2001/971" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2001/465"⟩, ⟨0, "DU/2001/877"⟩, ⟨0, "DU/1990/179"⟩, ⟨62, "DU/1997/272"⟩, ⟨62, "DU/1997/554"⟩, ⟨62, "DU/1997/769"⟩, ⟨62, "DU/1997/934"⟩, ⟨62, "DU/1999/1255"⟩, ⟨62, "DU/2000/483"⟩, ⟨62, "DU/2000/552"⟩, ⟨62, "DU/2000/1193"⟩, ⟨62, "DU/2001/961"⟩, ⟨65, "DU/1997/939"⟩, ⟨65, "DU/1998/1118"⟩, ⟨65, "DU/1999/399"⟩, ⟨65, "DU/2000/1027"⟩, ⟨65, "DU/2000/1037"⟩, ⟨65, "DU/2000/1252"⟩, ⟨65, "DU/2000/1316"⟩, ⟨65, "DU/2001/64"⟩, ⟨70, "DU/1998/578"⟩, ⟨70, "DU/2000/136"⟩, ⟨70, "DU/2000/306"⟩, ⟨70, "DU/2000/552"⟩, ⟨70, "DU/2000/718"⟩, ⟨70, "DU/2000/985"⟩, ⟨70, "DU/2000/1009"⟩, ⟨70, "DU/2000/1041"⟩, ⟨70, "DU/2001/497"⟩, ⟨70, "DU/2001/971"⟩, ⟨73, "DU/1998/872"⟩, ⟨73, "DU/1998/1126"⟩, ⟨73, "DU/2000/70"⟩, ⟨73, "DU/2000/136"⟩, ⟨73, "DU/2000/228"⟩, ⟨73, "DU/2000/239"⟩, ⟨73, "DU/2000/632"⟩, ⟨73, "DU/2000/1041"⟩, ⟨73, "DU/2000/1312"⟩, ⟨73, "DU/2001/497"⟩, ⟨74, "DU/2001/1084"⟩, ⟨83, "DU/1990/179"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2000/1092"⟩, ⟨62, "DU/1996/62"⟩, ⟨62, "DU/1997/685"⟩, ⟨62, "DU/1998/1015"⟩, ⟨62, "DU/1999/483"⟩, ⟨62, "DU/1999/1178"⟩, ⟨62, "DU/2000/819"⟩, ⟨62, "DU/2000/1216"⟩, ⟨62, "DU/2001/424"⟩, ⟨62, "DU/1990/344"⟩, ⟨65, "DU/1998/1063"⟩, ⟨65, "DU/1999/95"⟩, ⟨65, "DU/2000/1191"⟩, ⟨65, "DU/2000/1216"⟩, ⟨70, "DU/1998/1014"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_1084

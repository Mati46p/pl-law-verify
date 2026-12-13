import PlLaw.Ext

/-! DU/2003/1153: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_1153
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/344" => .uchylony
  | "DU/1996/62" => .uchylony
  | "DU/1997/272" => .obowiazujacy
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/685" => .uchylony
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1998/1015" => .uchylony
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/610" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1999/1178" => .uchylony
  | "DU/1999/1255" => .obowiazujacy
  | "DU/1999/1256" => .obowiazujacy
  | "DU/1999/483" => .uchylony
  | "DU/2000/1193" => .obowiazujacy
  | "DU/2000/1216" => .uchylony
  | "DU/2000/483" => .obowiazujacy
  | "DU/2000/552" => .obowiazujacy
  | "DU/2000/702" => .obowiazujacy
  | "DU/2000/819" => .uchylony
  | "DU/2001/1080" => .uchylony
  | "DU/2001/1084" => .obowiazujacy
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2001/1793" => .obowiazujacy
  | "DU/2001/1800" => .obowiazujacy
  | "DU/2001/424" => .uchylony
  | "DU/2001/64" => .obowiazujacy
  | "DU/2001/961" => .obowiazujacy
  | "DU/2002/1271" => .obowiazujacy
  | "DU/2002/2052" => .uchylony
  | "DU/2002/2056" => .uchylony
  | "DU/2002/2074" => .obowiazujacy
  | "DU/2002/253" => .obowiazujacy
  | "DU/2002/365" => .obowiazujacy
  | "DU/2002/731" => .obowiazujacy
  | "DU/2002/804" => .obowiazujacy
  | "DU/2002/89" => .uchylony
  | "DU/2003/424" => .uchylony
  | "DU/2003/535" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨148, "DU/2001/1793"⟩, ⟨185, "DU/1997/934"⟩, ⟨185, "DU/1998/610"⟩, ⟨185, "DU/1998/668"⟩, ⟨185, "DU/1998/1118"⟩, ⟨185, "DU/1999/1256"⟩, ⟨185, "DU/2000/702"⟩, ⟨185, "DU/2001/64"⟩, ⟨185, "DU/2001/1189"⟩, ⟨185, "DU/2002/253"⟩, ⟨185, "DU/2002/1271"⟩, ⟨185, "DU/2002/2074"⟩, ⟨196, "DU/2001/1189"⟩, ⟨196, "DU/2001/1800"⟩, ⟨196, "DU/2002/731"⟩, ⟨196, "DU/2002/804"⟩, ⟨199, "DU/2002/1271"⟩, ⟨202, "DU/1997/272"⟩, ⟨202, "DU/1997/554"⟩, ⟨202, "DU/1997/769"⟩, ⟨202, "DU/1997/934"⟩, ⟨202, "DU/1999/1255"⟩, ⟨202, "DU/2000/483"⟩, ⟨202, "DU/2000/552"⟩, ⟨202, "DU/2000/1193"⟩, ⟨202, "DU/2001/961"⟩, ⟨202, "DU/2001/1084"⟩, ⟨202, "DU/2001/1189"⟩, ⟨202, "DU/2002/253"⟩, ⟨202, "DU/2002/365"⟩, ⟨202, "DU/2002/1271"⟩, ⟨202, "DU/2003/535"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨148, "DU/2001/1080"⟩, ⟨148, "DU/2002/89"⟩, ⟨148, "DU/2002/2056"⟩, ⟨199, "DU/2002/2052"⟩, ⟨202, "DU/1996/62"⟩, ⟨202, "DU/1997/685"⟩, ⟨202, "DU/1998/1015"⟩, ⟨202, "DU/1999/483"⟩, ⟨202, "DU/1999/1178"⟩, ⟨202, "DU/2000/819"⟩, ⟨202, "DU/2000/1216"⟩, ⟨202, "DU/2001/424"⟩, ⟨202, "DU/2003/424"⟩, ⟨202, "DU/1990/344"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_1153

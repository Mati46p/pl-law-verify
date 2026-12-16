import PlLaw.Ext

/-! DU/2001/1444: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_1444
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/779" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/872" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/1001" => .obowiazujacy
  | "DU/1999/1216" => .obowiazujacy
  | "DU/2000/1249" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/483" => .obowiazujacy
  | "DU/2000/550" => .uchylony
  | "DU/2000/649" => .obowiazujacy
  | "DU/2001/1080" => .uchylony
  | "DU/2001/1149" => .obowiazujacy
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2001/1194" => .obowiazujacy
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2001/1368" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2001/298" => .uchylony
  | "DU/2001/459" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/602"⟩, ⟨0, "DU/1997/779"⟩, ⟨0, "DU/1997/1086"⟩, ⟨0, "DU/1998/668"⟩, ⟨0, "DU/1998/872"⟩, ⟨0, "DU/1999/1216"⟩, ⟨0, "DU/2000/136"⟩, ⟨0, "DU/2000/483"⟩, ⟨0, "DU/2000/649"⟩, ⟨0, "DU/2001/1149"⟩, ⟨0, "DU/2001/1189"⟩, ⟨0, "DU/2001/1194"⟩, ⟨0, "DU/2001/1353"⟩, ⟨0, "DU/2001/1371"⟩, ⟨180, "DU/1997/776"⟩, ⟨180, "DU/1997/1082"⟩, ⟨180, "DU/1998/628"⟩, ⟨180, "DU/1998/668"⟩, ⟨180, "DU/1998/887"⟩, ⟨180, "DU/1998/1019"⟩, ⟨180, "DU/1998/1118"⟩, ⟨180, "DU/1999/486"⟩, ⟨180, "DU/1999/1001"⟩, ⟨180, "DU/1999/1101"⟩, ⟨180, "DU/1999/1280"⟩, ⟨180, "DU/2000/1249"⟩, ⟨180, "DU/2001/459"⟩, ⟨180, "DU/2001/1368"⟩, ⟨184, "DU/1997/602"⟩, ⟨184, "DU/1997/779"⟩, ⟨184, "DU/1997/1086"⟩, ⟨184, "DU/1998/668"⟩, ⟨184, "DU/1998/872"⟩, ⟨184, "DU/1999/1216"⟩, ⟨184, "DU/2000/136"⟩, ⟨184, "DU/2000/483"⟩, ⟨184, "DU/2000/649"⟩, ⟨184, "DU/2001/1149"⟩, ⟨184, "DU/2001/1189"⟩, ⟨184, "DU/2001/1194"⟩, ⟨184, "DU/2001/1353"⟩, ⟨184, "DU/2001/1371"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2001/298"⟩, ⟨180, "DU/2000/550"⟩, ⟨180, "DU/2001/1080"⟩, ⟨184, "DU/2001/298"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_1444

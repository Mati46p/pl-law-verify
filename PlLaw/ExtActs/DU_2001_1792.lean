import PlLaw.Ext

/-! DU/2001/1792: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_1792
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/506" => .uchylony
  | "DU/1993/78" => .obowiazujacy
  | "DU/1996/646" => .obowiazujacy
  | "DU/1997/1040" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/414" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/756" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/1001" => .obowiazujacy
  | "DU/1999/1215" => .obowiazujacy
  | "DU/1999/1256" => .obowiazujacy
  | "DU/1999/170" => .uchylony
  | "DU/1999/360" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/1999/802" => .uchylony
  | "DU/1999/885" => .uchylony
  | "DU/2000/1041" => .obowiazujacy
  | "DU/2000/1104" => .obowiazujacy
  | "DU/2000/118" => .obowiazujacy
  | "DU/2000/1249" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/238" => .obowiazujacy
  | "DU/2000/26" => .obowiazujacy
  | "DU/2000/550" => .uchylony
  | "DU/2000/678" => .obowiazujacy
  | "DU/2000/948" => .obowiazujacy
  | "DU/2001/1080" => .uchylony
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2001/1194" => .obowiazujacy
  | "DU/2001/1349" => .obowiazujacy
  | "DU/2001/1368" => .obowiazujacy
  | "DU/2001/1452" => .obowiazujacy
  | "DU/2001/298" => .uchylony
  | "DU/2001/459" => .obowiazujacy
  | "DU/2001/64" => .obowiazujacy
  | "DU/2001/748" => .obowiazujacy
  | "DU/2001/924" => .obowiazujacy
  | "DU/2001/961" => .obowiazujacy
  | "DU/2001/968" => .obowiazujacy
  | "DU/2001/973" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1998/668"⟩, ⟨0, "DU/1998/756"⟩, ⟨0, "DU/1998/1118"⟩, ⟨0, "DU/1999/1001"⟩, ⟨0, "DU/2000/136"⟩, ⟨0, "DU/2000/238"⟩, ⟨0, "DU/2001/748"⟩, ⟨0, "DU/2001/961"⟩, ⟨0, "DU/2001/1194"⟩, ⟨0, "DU/2001/1349"⟩, ⟨14, "DU/1997/776"⟩, ⟨42, "DU/1993/78"⟩, ⟨42, "DU/1995/334"⟩, ⟨42, "DU/1996/646"⟩, ⟨42, "DU/1997/943"⟩, ⟨42, "DU/1997/1040"⟩, ⟨42, "DU/1999/32"⟩, ⟨43, "DU/1997/776"⟩, ⟨43, "DU/1997/1082"⟩, ⟨43, "DU/1998/628"⟩, ⟨43, "DU/1998/668"⟩, ⟨43, "DU/1998/887"⟩, ⟨43, "DU/1998/1019"⟩, ⟨43, "DU/1998/1118"⟩, ⟨43, "DU/1999/486"⟩, ⟨43, "DU/1999/1001"⟩, ⟨43, "DU/1999/1101"⟩, ⟨43, "DU/1999/1280"⟩, ⟨43, "DU/2000/1249"⟩, ⟨43, "DU/2001/459"⟩, ⟨43, "DU/2001/1368"⟩, ⟨43, "DU/2001/1444"⟩, ⟨69, "DU/1998/887"⟩, ⟨69, "DU/1998/1118"⟩, ⟨69, "DU/1999/228"⟩, ⟨69, "DU/1999/636"⟩, ⟨69, "DU/1999/875"⟩, ⟨69, "DU/1999/1256"⟩, ⟨69, "DU/2000/118"⟩, ⟨69, "DU/2000/1041"⟩, ⟨69, "DU/2000/1104"⟩, ⟨69, "DU/2000/1249"⟩, ⟨69, "DU/2001/64"⟩, ⟨69, "DU/2001/459"⟩, ⟨69, "DU/2001/748"⟩, ⟨69, "DU/2001/1189"⟩, ⟨69, "DU/2001/1194"⟩, ⟨69, "DU/2001/1452"⟩, ⟨75, "DU/1998/1118"⟩, ⟨75, "DU/1999/360"⟩, ⟨75, "DU/1999/774"⟩, ⟨75, "DU/1999/801"⟩, ⟨75, "DU/1999/1215"⟩, ⟨75, "DU/2000/26"⟩, ⟨75, "DU/2000/118"⟩, ⟨75, "DU/2000/238"⟩, ⟨75, "DU/2000/678"⟩, ⟨75, "DU/2000/948"⟩, ⟨75, "DU/2001/64"⟩, ⟨75, "DU/2001/924"⟩, ⟨75, "DU/2001/968"⟩, ⟨75, "DU/2001/1194"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1998/414"⟩, ⟨0, "DU/1999/170"⟩, ⟨0, "DU/1999/885"⟩, ⟨0, "DU/2001/973"⟩, ⟨0, "DU/1990/506"⟩, ⟨42, "DU/1990/506"⟩, ⟨43, "DU/2000/550"⟩, ⟨43, "DU/2001/1080"⟩, ⟨69, "DU/1999/802"⟩, ⟨69, "DU/2001/298"⟩, ⟨69, "DU/2001/1080"⟩, ⟨75, "DU/2001/298"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_1792

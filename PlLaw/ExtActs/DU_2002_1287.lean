import PlLaw.Ext

/-! DU/2002/1287: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_1287
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1966/151" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/1994/1" => .uchylony
  | "DU/1998/1112" => .uchylony
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/1178" => .uchylony
  | "DU/1999/1256" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/1999/802" => .uchylony
  | "DU/1999/932" => .obowiazujacy
  | "DU/2000/1041" => .obowiazujacy
  | "DU/2000/1104" => .obowiazujacy
  | "DU/2000/118" => .obowiazujacy
  | "DU/2000/1193" => .obowiazujacy
  | "DU/2000/1249" => .obowiazujacy
  | "DU/2000/1250" => .obowiazujacy
  | "DU/2000/856" => .obowiazujacy
  | "DU/2000/948" => .obowiazujacy
  | "DU/2000/958" => .obowiazujacy
  | "DU/2001/1080" => .uchylony
  | "DU/2001/1115" => .obowiazujacy
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2001/1194" => .obowiazujacy
  | "DU/2001/1196" => .obowiazujacy
  | "DU/2001/1229" => .uchylony
  | "DU/2001/1323" => .obowiazujacy
  | "DU/2001/1452" => .obowiazujacy
  | "DU/2001/1643" => .uchylony
  | "DU/2001/1792" => .obowiazujacy
  | "DU/2001/1793" => .obowiazujacy
  | "DU/2001/1802" => .obowiazujacy
  | "DU/2001/298" => .uchylony
  | "DU/2001/41" => .uchylony
  | "DU/2001/459" => .obowiazujacy
  | "DU/2001/509" => .obowiazujacy
  | "DU/2001/603" => .uchylony
  | "DU/2001/64" => .obowiazujacy
  | "DU/2001/679" => .uchylony
  | "DU/2001/748" => .obowiazujacy
  | "DU/2002/1088" => .uchylony
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1178" => .obowiazujacy
  | "DU/2002/1271" => .obowiazujacy
  | "DU/2002/2" => .obowiazujacy
  | "DU/2002/253" => .obowiazujacy
  | "DU/2002/365" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2002/85" => .uchylony
  | "DU/2002/968" => .uchylony
  | "DU/2002/984" => .uchylony
  | "DU/2002/995" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨8, "DU/2000/958"⟩, ⟨8, "DU/2000/1193"⟩, ⟨8, "DU/2001/509"⟩, ⟨8, "DU/2001/1115"⟩, ⟨8, "DU/2002/2"⟩, ⟨8, "DU/2002/1112"⟩, ⟨16, "DU/2001/1802"⟩, ⟨17, "DU/1999/932"⟩, ⟨17, "DU/2000/1250"⟩, ⟨17, "DU/2001/805"⟩, ⟨18, "DU/2000/856"⟩, ⟨19, "DU/2000/948"⟩, ⟨19, "DU/2001/1086"⟩, ⟨19, "DU/2001/1802"⟩, ⟨20, "DU/2001/1196"⟩, ⟨151, "DU/2002/1090"⟩, ⟨151, "DU/2002/1178"⟩, ⟨151, "DU/2002/1271"⟩, ⟨151, "DU/1966/151"⟩, ⟨175, "DU/2001/1323"⟩, ⟨175, "DU/2001/1793"⟩, ⟨175, "DU/2002/253"⟩, ⟨175, "DU/2002/676"⟩, ⟨175, "DU/1991/464"⟩, ⟨192, "DU/1998/887"⟩, ⟨192, "DU/1998/1118"⟩, ⟨192, "DU/1999/228"⟩, ⟨192, "DU/1999/636"⟩, ⟨192, "DU/1999/875"⟩, ⟨192, "DU/1999/1256"⟩, ⟨192, "DU/2000/118"⟩, ⟨192, "DU/2000/1041"⟩, ⟨192, "DU/2000/1104"⟩, ⟨192, "DU/2000/1249"⟩, ⟨192, "DU/2001/64"⟩, ⟨192, "DU/2001/459"⟩, ⟨192, "DU/2001/748"⟩, ⟨192, "DU/2001/1189"⟩, ⟨192, "DU/2001/1194"⟩, ⟨192, "DU/2001/1452"⟩, ⟨192, "DU/2001/1792"⟩, ⟨192, "DU/2002/253"⟩, ⟨192, "DU/2002/365"⟩, ⟨192, "DU/2002/676"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨8, "DU/1999/1178"⟩, ⟨8, "DU/2001/679"⟩, ⟨8, "DU/2001/1643"⟩, ⟨8, "DU/2002/995"⟩, ⟨16, "DU/1998/1112"⟩, ⟨16, "DU/2001/41"⟩, ⟨17, "DU/2001/1080"⟩, ⟨151, "DU/2002/968"⟩, ⟨151, "DU/2002/984"⟩, ⟨175, "DU/2001/603"⟩, ⟨175, "DU/2001/1229"⟩, ⟨176, "DU/2002/85"⟩, ⟨176, "DU/2002/1088"⟩, ⟨176, "DU/1994/1"⟩, ⟨192, "DU/1999/802"⟩, ⟨192, "DU/2001/298"⟩, ⟨192, "DU/2001/1080"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_1287

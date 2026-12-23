import PlLaw.Ext

/-! DU/2002/1824: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_1824
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1966/151" => .obowiazujacy
  | "DU/1991/442" => .uchylony
  | "DU/1995/420" => .uchylony
  | "DU/1995/654" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/511" => .obowiazujacy
  | "DU/1998/1014" => .uchylony
  | "DU/1999/1255" => .obowiazujacy
  | "DU/1999/360" => .obowiazujacy
  | "DU/1999/485" => .uchylony
  | "DU/1999/572" => .uchylony
  | "DU/1999/778" => .obowiazujacy
  | "DU/1999/931" => .obowiazujacy
  | "DU/2000/1041" => .obowiazujacy
  | "DU/2000/1070" => .uchylony
  | "DU/2000/1103" => .obowiazujacy
  | "DU/2000/1158" => .obowiazujacy
  | "DU/2000/1216" => .uchylony
  | "DU/2000/1251" => .uchylony
  | "DU/2000/1252" => .obowiazujacy
  | "DU/2000/1315" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/443" => .obowiazujacy
  | "DU/2000/550" => .uchylony
  | "DU/2000/69" => .obowiazujacy
  | "DU/2000/693" => .obowiazujacy
  | "DU/2000/704" => .uchylony
  | "DU/2000/816" => .obowiazujacy
  | "DU/2000/958" => .obowiazujacy
  | "DU/2000/960" => .uchylony
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1082" => .uchylony
  | "DU/2001/1085" => .obowiazujacy
  | "DU/2001/1116" => .obowiazujacy
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2001/1195" => .obowiazujacy
  | "DU/2001/1300" => .uchylony
  | "DU/2001/1368" => .obowiazujacy
  | "DU/2001/143" => .obowiazujacy
  | "DU/2001/1441" => .uchylony
  | "DU/2001/1623" => .obowiazujacy
  | "DU/2001/167" => .obowiazujacy
  | "DU/2001/1800" => .obowiazujacy
  | "DU/2001/27" => .obowiazujacy
  | "DU/2001/43" => .obowiazujacy
  | "DU/2001/497" => .obowiazujacy
  | "DU/2001/499" => .uchylony
  | "DU/2001/610" => .obowiazujacy
  | "DU/2001/811" => .obowiazujacy
  | "DU/2001/876" => .obowiazujacy
  | "DU/2001/877" => .obowiazujacy
  | "DU/2001/954" => .uchylony
  | "DU/2001/961" => .obowiazujacy
  | "DU/2002/1143" => .uchylony
  | "DU/2002/1177" => .uchylony
  | "DU/2002/1178" => .obowiazujacy
  | "DU/2002/1271" => .obowiazujacy
  | "DU/2002/1300" => .uchylony
  | "DU/2002/1387" => .obowiazujacy
  | "DU/2002/1672" => .uchylony
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2002/1685" => .uchylony
  | "DU/2002/1802" => .obowiazujacy
  | "DU/2002/1806" => .obowiazujacy
  | "DU/2002/253" => .obowiazujacy
  | "DU/2002/363" => .uchylony
  | "DU/2002/365" => .obowiazujacy
  | "DU/2002/596" => .obowiazujacy
  | "DU/2002/655" => .uchylony
  | "DU/2002/676" => .obowiazujacy
  | "DU/2002/804" => .obowiazujacy
  | "DU/2002/968" => .uchylony
  | "DU/2002/984" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/484"⟩, ⟨0, "DU/1997/511"⟩, ⟨0, "DU/2000/693"⟩, ⟨0, "DU/2000/958"⟩, ⟨0, "DU/2001/167"⟩, ⟨0, "DU/2001/876"⟩, ⟨0, "DU/2002/253"⟩, ⟨0, "DU/2002/1032"⟩, ⟨69, "DU/2002/1090"⟩, ⟨69, "DU/2002/1178"⟩, ⟨69, "DU/2002/1271"⟩, ⟨69, "DU/2002/1387"⟩, ⟨69, "DU/2002/1679"⟩, ⟨69, "DU/1966/151"⟩, ⟨73, "DU/1999/931"⟩, ⟨73, "DU/2000/816"⟩, ⟨73, "DU/2000/1103"⟩, ⟨73, "DU/2001/143"⟩, ⟨73, "DU/2001/877"⟩, ⟨73, "DU/2001/1189"⟩, ⟨73, "DU/2002/365"⟩, ⟨73, "DU/2002/676"⟩, ⟨73, "DU/2002/804"⟩, ⟨73, "DU/2002/1178"⟩, ⟨73, "DU/2002/1271"⟩, ⟨73, "DU/2002/1387"⟩, ⟨77, "DU/2001/27"⟩, ⟨77, "DU/2001/167"⟩, ⟨77, "DU/2001/1800"⟩, ⟨77, "DU/2002/253"⟩, ⟨77, "DU/2002/1271"⟩, ⟨77, "DU/1995/654"⟩, ⟨85, "DU/1999/360"⟩, ⟨85, "DU/1999/778"⟩, ⟨85, "DU/1999/1255"⟩, ⟨85, "DU/2000/69"⟩, ⟨85, "DU/2000/136"⟩, ⟨85, "DU/2000/1041"⟩, ⟨85, "DU/2000/1315"⟩, ⟨85, "DU/2001/497"⟩, ⟨85, "DU/2001/961"⟩, ⟨85, "DU/2001/1070"⟩, ⟨85, "DU/2001/1116"⟩, ⟨85, "DU/2001/1368"⟩, ⟨85, "DU/2001/1623"⟩, ⟨85, "DU/2002/676"⟩, ⟨85, "DU/2002/1271"⟩, ⟨85, "DU/2002/1802"⟩, ⟨85, "DU/2002/1806"⟩, ⟨88, "DU/2000/443"⟩, ⟨89, "DU/2001/43"⟩, ⟨89, "DU/2001/610"⟩, ⟨89, "DU/2001/811"⟩, ⟨89, "DU/2001/1085"⟩, ⟨89, "DU/2002/1178"⟩, ⟨90, "DU/2000/1158"⟩, ⟨90, "DU/2002/253"⟩, ⟨90, "DU/2002/596"⟩, ⟨95, "DU/2000/1252"⟩, ⟨95, "DU/2001/1195"⟩, ⟨95, "DU/2002/1178"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2000/550"⟩, ⟨1, "DU/2000/704"⟩, ⟨1, "DU/2002/1177"⟩, ⟨69, "DU/2002/968"⟩, ⟨69, "DU/2002/984"⟩, ⟨69, "DU/2002/1672"⟩, ⟨73, "DU/1999/572"⟩, ⟨73, "DU/2000/1216"⟩, ⟨73, "DU/1991/442"⟩, ⟨76, "DU/2001/1300"⟩, ⟨76, "DU/1995/420"⟩, ⟨77, "DU/2000/1070"⟩, ⟨85, "DU/1998/1014"⟩, ⟨85, "DU/1999/485"⟩, ⟨85, "DU/2000/550"⟩, ⟨85, "DU/2000/1251"⟩, ⟨85, "DU/2001/499"⟩, ⟨85, "DU/2001/1082"⟩, ⟨85, "DU/2002/363"⟩, ⟨85, "DU/2002/984"⟩, ⟨85, "DU/2002/1300"⟩, ⟨85, "DU/2002/1685"⟩, ⟨89, "DU/2000/960"⟩, ⟨89, "DU/2001/954"⟩, ⟨89, "DU/2001/1441"⟩, ⟨89, "DU/2002/655"⟩, ⟨89, "DU/2002/1143"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_1824

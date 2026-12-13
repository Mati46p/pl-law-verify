import PlLaw.Ext

/-! DU/2002/1661: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_1661
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/19" => .uchylony
  | "DU/1990/344" => .uchylony
  | "DU/1993/211" => .obowiazujacy
  | "DU/1994/344" => .uchylony
  | "DU/1994/83" => .obowiazujacy
  | "DU/1995/420" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/62" => .uchylony
  | "DU/1997/272" => .obowiazujacy
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/685" => .uchylony
  | "DU/1997/754" => .uchylony
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1997/940" => .obowiazujacy
  | "DU/1998/1015" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/669" => .obowiazujacy
  | "DU/1999/1178" => .uchylony
  | "DU/1999/1255" => .obowiazujacy
  | "DU/1999/483" => .uchylony
  | "DU/1999/930" => .obowiazujacy
  | "DU/2000/1027" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1193" => .obowiazujacy
  | "DU/2000/1216" => .uchylony
  | "DU/2000/1250" => .obowiazujacy
  | "DU/2000/356" => .obowiazujacy
  | "DU/2000/483" => .obowiazujacy
  | "DU/2000/552" => .obowiazujacy
  | "DU/2000/580" => .obowiazujacy
  | "DU/2000/70" => .obowiazujacy
  | "DU/2000/702" => .obowiazujacy
  | "DU/2000/819" => .uchylony
  | "DU/2000/904" => .uchylony
  | "DU/2001/1084" => .obowiazujacy
  | "DU/2001/1085" => .obowiazujacy
  | "DU/2001/1117" => .obowiazujacy
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2001/1300" => .uchylony
  | "DU/2001/1350" => .uchylony
  | "DU/2001/1367" => .uchylony
  | "DU/2001/1402" => .obowiazujacy
  | "DU/2001/1789" => .obowiazujacy
  | "DU/2001/424" => .uchylony
  | "DU/2001/459" => .obowiazujacy
  | "DU/2001/508" => .obowiazujacy
  | "DU/2001/628" => .uchylony
  | "DU/2001/679" => .uchylony
  | "DU/2001/811" => .obowiazujacy
  | "DU/2001/84" => .uchylony
  | "DU/2001/961" => .obowiazujacy
  | "DU/2002/1007" => .obowiazujacy
  | "DU/2002/1068" => .obowiazujacy
  | "DU/2002/1070" => .obowiazujacy
  | "DU/2002/1102" => .obowiazujacy
  | "DU/2002/1145" => .obowiazujacy
  | "DU/2002/1146" => .obowiazujacy
  | "DU/2002/1178" => .obowiazujacy
  | "DU/2002/1187" => .uchylony
  | "DU/2002/1271" => .obowiazujacy
  | "DU/2002/1385" => .uchylony
  | "DU/2002/253" => .obowiazujacy
  | "DU/2002/365" => .obowiazujacy
  | "DU/2002/447" => .uchylony
  | "DU/2002/664" => .uchylony
  | "DU/2002/665" => .uchylony
  | "DU/2002/676" => .obowiazujacy
  | "DU/2002/804" => .obowiazujacy
  | "DU/2002/980" => .uchylony
  | "DU/2002/984" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨31, "DU/2002/1146"⟩, ⟨34, "DU/1999/930"⟩, ⟨35, "DU/1999/930"⟩, ⟨44, "DU/1997/272"⟩, ⟨44, "DU/1997/554"⟩, ⟨44, "DU/1997/769"⟩, ⟨44, "DU/1997/934"⟩, ⟨44, "DU/1999/1255"⟩, ⟨44, "DU/2000/483"⟩, ⟨44, "DU/2000/552"⟩, ⟨44, "DU/2000/1193"⟩, ⟨44, "DU/2001/961"⟩, ⟨44, "DU/2001/1084"⟩, ⟨44, "DU/2001/1189"⟩, ⟨44, "DU/2002/253"⟩, ⟨44, "DU/2002/365"⟩, ⟨44, "DU/2002/1271"⟩, ⟨46, "DU/2002/1070"⟩, ⟨46, "DU/2002/1178"⟩, ⟨46, "DU/2002/1208"⟩, ⟨46, "DU/2002/1271"⟩, ⟨46, "DU/1997/939"⟩, ⟨47, "DU/2001/508"⟩, ⟨47, "DU/2002/676"⟩, ⟨47, "DU/2002/945"⟩, ⟨47, "DU/2002/983"⟩, ⟨47, "DU/2002/1271"⟩, ⟨48, "DU/2000/1037"⟩, ⟨48, "DU/2001/1117"⟩, ⟨49, "DU/2000/1250"⟩, ⟨49, "DU/2001/1789"⟩, ⟨49, "DU/2002/365"⟩, ⟨49, "DU/2002/676"⟩, ⟨49, "DU/2002/804"⟩, ⟨50, "DU/2002/676"⟩, ⟨50, "DU/2002/1007"⟩, ⟨54, "DU/1997/940"⟩, ⟨54, "DU/1998/669"⟩, ⟨54, "DU/2000/70"⟩, ⟨54, "DU/2000/702"⟩, ⟨54, "DU/2001/148"⟩, ⟨54, "DU/2001/459"⟩, ⟨54, "DU/2002/1070"⟩, ⟨54, "DU/2002/1271"⟩, ⟨62, "DU/2001/1085"⟩, ⟨62, "DU/2002/1145"⟩, ⟨63, "DU/2002/365"⟩, ⟨64, "DU/2001/811"⟩, ⟨64, "DU/2002/253"⟩, ⟨64, "DU/2002/365"⟩, ⟨66, "DU/1993/211"⟩, ⟨66, "DU/1996/496"⟩, ⟨66, "DU/1997/554"⟩, ⟨66, "DU/1998/668"⟩, ⟨66, "DU/2000/356"⟩, ⟨66, "DU/2000/1027"⟩, ⟨66, "DU/2002/1068"⟩, ⟨66, "DU/2002/1102"⟩, ⟨67, "DU/2001/1402"⟩, ⟨67, "DU/2002/1068"⟩, ⟨67, "DU/1994/83"⟩, ⟨69, "DU/1999/930"⟩, ⟨70, "DU/1999/930"⟩, ⟨122, "DU/1993/211"⟩, ⟨122, "DU/1996/496"⟩, ⟨122, "DU/1997/554"⟩, ⟨122, "DU/1998/668"⟩, ⟨122, "DU/2000/356"⟩, ⟨122, "DU/2000/1027"⟩, ⟨122, "DU/2002/1068"⟩, ⟨122, "DU/2002/1102"⟩, ⟨124, "DU/2000/580"⟩, ⟨124, "DU/2001/579"⟩, ⟨124, "DU/2002/676"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨31, "DU/2002/980"⟩, ⟨31, "DU/1990/19"⟩, ⟨44, "DU/1996/62"⟩, ⟨44, "DU/1997/685"⟩, ⟨44, "DU/1998/1015"⟩, ⟨44, "DU/1999/483"⟩, ⟨44, "DU/1999/1178"⟩, ⟨44, "DU/2000/819"⟩, ⟨44, "DU/2000/1216"⟩, ⟨44, "DU/2001/424"⟩, ⟨44, "DU/1990/344"⟩, ⟨45, "DU/2001/1300"⟩, ⟨45, "DU/1995/420"⟩, ⟨46, "DU/2002/665"⟩, ⟨46, "DU/2002/1385"⟩, ⟨50, "DU/2001/679"⟩, ⟨53, "DU/2002/447"⟩, ⟨53, "DU/1997/754"⟩, ⟨62, "DU/2001/84"⟩, ⟨62, "DU/2001/1350"⟩, ⟨62, "DU/2001/1367"⟩, ⟨62, "DU/2002/1187"⟩, ⟨63, "DU/2001/628"⟩, ⟨63, "DU/2002/984"⟩, ⟨67, "DU/2000/904"⟩, ⟨123, "DU/2002/664"⟩, ⟨123, "DU/2002/984"⟩, ⟨123, "DU/1994/344"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_1661

import PlLaw.Ext

/-! DU/2001/459: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_459
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1982/147" => .obowiazujacy
  | "DU/1991/496" => .obowiazujacy
  | "DU/1991/92" => .obowiazujacy
  | "DU/1993/127" => .obowiazujacy
  | "DU/1993/50" => .uchylony
  | "DU/1993/599" => .uchylony
  | "DU/1994/388" => .obowiazujacy
  | "DU/1994/670" => .uchylony
  | "DU/1995/231" => .uchylony
  | "DU/1995/702" => .obowiazujacy
  | "DU/1996/640" => .uchylony
  | "DU/1997/1083" => .obowiazujacy
  | "DU/1997/1104" => .uchylony
  | "DU/1997/722" => .uchylony
  | "DU/1997/752" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/940" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/1076" => .uchylony
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/1119" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/669" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1998/905" => .obowiazujacy
  | "DU/1998/983" => .uchylony
  | "DU/1999/1001" => .obowiazujacy
  | "DU/1999/1062" => .obowiazujacy
  | "DU/1999/1100" => .uchylony
  | "DU/1999/1256" => .obowiazujacy
  | "DU/1999/499" => .uchylony
  | "DU/1999/596" => .uchylony
  | "DU/1999/636" => .obowiazujacy
  | "DU/1999/802" => .uchylony
  | "DU/1999/95" => .uchylony
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1041" => .obowiazujacy
  | "DU/2000/1104" => .obowiazujacy
  | "DU/2000/1107" => .uchylony
  | "DU/2000/118" => .obowiazujacy
  | "DU/2000/1216" => .uchylony
  | "DU/2000/1249" => .obowiazujacy
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/1315" => .obowiazujacy
  | "DU/2000/550" => .uchylony
  | "DU/2000/70" => .obowiazujacy
  | "DU/2000/702" => .obowiazujacy
  | "DU/2000/805" => .uchylony
  | "DU/2000/855" => .uchylony
  | "DU/2001/166" => .obowiazujacy
  | "DU/2001/298" => .uchylony
  | "DU/2001/64" => .obowiazujacy
  | "DU/2001/92" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/926"⟩, ⟨0, "DU/1997/1083"⟩, ⟨0, "DU/1998/668"⟩, ⟨0, "DU/1999/1062"⟩, ⟨0, "DU/2000/1037"⟩, ⟨0, "DU/2000/1268"⟩, ⟨0, "DU/2000/1315"⟩, ⟨0, "DU/2001/166"⟩, ⟨82, "DU/1960/168"⟩, ⟨83, "DU/1960/168"⟩, ⟨106, "DU/1982/147"⟩, ⟨106, "DU/1991/92"⟩, ⟨106, "DU/1991/496"⟩, ⟨106, "DU/1994/388"⟩, ⟨106, "DU/1996/499"⟩, ⟨106, "DU/1997/752"⟩, ⟨106, "DU/1997/926"⟩, ⟨106, "DU/1997/940"⟩, ⟨106, "DU/1998/668"⟩, ⟨111, "DU/1993/127"⟩, ⟨111, "DU/1995/702"⟩, ⟨111, "DU/1997/776"⟩, ⟨111, "DU/1997/926"⟩, ⟨111, "DU/1997/943"⟩, ⟨111, "DU/1998/905"⟩, ⟨112, "DU/1997/776"⟩, ⟨112, "DU/1997/1082"⟩, ⟨112, "DU/1998/628"⟩, ⟨112, "DU/1998/668"⟩, ⟨112, "DU/1998/887"⟩, ⟨112, "DU/1998/1019"⟩, ⟨112, "DU/1998/1118"⟩, ⟨112, "DU/1999/486"⟩, ⟨112, "DU/1999/1001"⟩, ⟨112, "DU/1999/1101"⟩, ⟨112, "DU/1999/1280"⟩, ⟨112, "DU/2000/1249"⟩, ⟨115, "DU/1997/940"⟩, ⟨115, "DU/1998/669"⟩, ⟨115, "DU/2000/70"⟩, ⟨115, "DU/2000/702"⟩, ⟨115, "DU/2001/148"⟩, ⟨116, "DU/1998/887"⟩, ⟨116, "DU/1998/1118"⟩, ⟨116, "DU/1999/228"⟩, ⟨116, "DU/1999/636"⟩, ⟨116, "DU/1999/875"⟩, ⟨116, "DU/1999/1256"⟩, ⟨116, "DU/2000/118"⟩, ⟨116, "DU/2000/1041"⟩, ⟨116, "DU/2000/1104"⟩, ⟨116, "DU/2000/1249"⟩, ⟨116, "DU/2001/64"⟩, ⟨119, "DU/2000/1041"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1999/95"⟩, ⟨0, "DU/2000/1216"⟩, ⟨106, "DU/2000/855"⟩, ⟨111, "DU/1993/50"⟩, ⟨111, "DU/1993/599"⟩, ⟨111, "DU/1994/670"⟩, ⟨111, "DU/1995/231"⟩, ⟨111, "DU/1996/640"⟩, ⟨111, "DU/1997/722"⟩, ⟨111, "DU/1997/1104"⟩, ⟨111, "DU/1998/1076"⟩, ⟨111, "DU/1999/499"⟩, ⟨111, "DU/1999/596"⟩, ⟨111, "DU/1999/1100"⟩, ⟨111, "DU/2000/805"⟩, ⟨111, "DU/2000/1107"⟩, ⟨111, "DU/2001/92"⟩, ⟨112, "DU/2000/550"⟩, ⟨116, "DU/1999/802"⟩, ⟨116, "DU/2001/298"⟩, ⟨119, "DU/1998/983"⟩, ⟨119, "DU/1998/1119"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_459

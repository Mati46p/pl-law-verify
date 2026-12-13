import PlLaw.Ext

/-! DU/2002/1800: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_1800
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1990/19" => .uchylony
  | "DU/1992/86" => .obowiazujacy
  | "DU/1993/127" => .obowiazujacy
  | "DU/1993/50" => .uchylony
  | "DU/1993/599" => .uchylony
  | "DU/1994/670" => .uchylony
  | "DU/1995/1" => .uchylony
  | "DU/1995/231" => .uchylony
  | "DU/1995/702" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1996/640" => .uchylony
  | "DU/1997/1104" => .uchylony
  | "DU/1997/722" => .uchylony
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/1076" => .uchylony
  | "DU/1998/1112" => .uchylony
  | "DU/1998/905" => .obowiazujacy
  | "DU/1999/1100" => .uchylony
  | "DU/1999/1178" => .uchylony
  | "DU/1999/499" => .uchylony
  | "DU/1999/596" => .uchylony
  | "DU/1999/932" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1100" => .uchylony
  | "DU/2000/1107" => .uchylony
  | "DU/2000/1193" => .obowiazujacy
  | "DU/2000/1228" => .obowiazujacy
  | "DU/2000/1250" => .obowiazujacy
  | "DU/2000/1315" => .obowiazujacy
  | "DU/2000/654" => .uchylony
  | "DU/2000/700" => .obowiazujacy
  | "DU/2000/805" => .uchylony
  | "DU/2000/856" => .obowiazujacy
  | "DU/2000/948" => .obowiazujacy
  | "DU/2000/958" => .obowiazujacy
  | "DU/2001/1080" => .uchylony
  | "DU/2001/1115" => .obowiazujacy
  | "DU/2001/1150" => .obowiazujacy
  | "DU/2001/1196" => .obowiazujacy
  | "DU/2001/1323" => .obowiazujacy
  | "DU/2001/1324" => .uchylony
  | "DU/2001/1363" => .uchylony
  | "DU/2001/1405" => .obowiazujacy
  | "DU/2001/1643" => .uchylony
  | "DU/2001/1793" => .obowiazujacy
  | "DU/2001/1802" => .obowiazujacy
  | "DU/2001/41" => .uchylony
  | "DU/2001/459" => .obowiazujacy
  | "DU/2001/475" => .uchylony
  | "DU/2001/509" => .obowiazujacy
  | "DU/2001/56" => .uchylony
  | "DU/2001/580" => .uchylony
  | "DU/2001/639" => .obowiazujacy
  | "DU/2001/679" => .uchylony
  | "DU/2001/858" => .uchylony
  | "DU/2001/92" => .uchylony
  | "DU/2001/973" => .uchylony
  | "DU/2001/995" => .uchylony
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1146" => .obowiazujacy
  | "DU/2002/1177" => .uchylony
  | "DU/2002/1179" => .obowiazujacy
  | "DU/2002/1272" => .uchylony
  | "DU/2002/1287" => .obowiazujacy
  | "DU/2002/1384" => .obowiazujacy
  | "DU/2002/1387" => .obowiazujacy
  | "DU/2002/1397" => .uchylony
  | "DU/2002/1672" => .uchylony
  | "DU/2002/1673" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2002/1684" => .obowiazujacy
  | "DU/2002/1730" => .obowiazujacy
  | "DU/2002/185" => .obowiazujacy
  | "DU/2002/2" => .obowiazujacy
  | "DU/2002/253" => .obowiazujacy
  | "DU/2002/365" => .obowiazujacy
  | "DU/2002/675" => .uchylony
  | "DU/2002/676" => .obowiazujacy
  | "DU/2002/794" => .obowiazujacy
  | "DU/2002/820" => .uchylony
  | "DU/2002/980" => .uchylony
  | "DU/2002/984" => .uchylony
  | "DU/2002/995" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/2000/958"⟩, ⟨3, "DU/2000/1193"⟩, ⟨3, "DU/2001/509"⟩, ⟨3, "DU/2001/1115"⟩, ⟨3, "DU/2002/2"⟩, ⟨3, "DU/2002/1112"⟩, ⟨19, "DU/2001/1802"⟩, ⟨20, "DU/1999/932"⟩, ⟨20, "DU/2000/1250"⟩, ⟨20, "DU/2001/805"⟩, ⟨21, "DU/2000/856"⟩, ⟨22, "DU/2000/948"⟩, ⟨22, "DU/2001/1086"⟩, ⟨22, "DU/2001/1802"⟩, ⟨22, "DU/2002/1730"⟩, ⟨23, "DU/2001/1196"⟩, ⟨24, "DU/2002/1287"⟩, ⟨29, "DU/1960/168"⟩, ⟨157, "DU/1960/168"⟩, ⟨231, "DU/2001/1323"⟩, ⟨231, "DU/2001/1405"⟩, ⟨231, "DU/2001/1793"⟩, ⟨231, "DU/2002/253"⟩, ⟨231, "DU/2002/1673"⟩, ⟨231, "DU/2002/1679"⟩, ⟨241, "DU/2002/1146"⟩, ⟨241, "DU/2002/1679"⟩, ⟨241, "DU/1974/141"⟩, ⟨290, "DU/2000/1037"⟩, ⟨291, "DU/2000/1037"⟩, ⟨319, "DU/2000/700"⟩, ⟨319, "DU/2000/958"⟩, ⟨319, "DU/2000/1228"⟩, ⟨319, "DU/2000/1315"⟩, ⟨319, "DU/2001/1150"⟩, ⟨319, "DU/2001/1190"⟩, ⟨319, "DU/2002/253"⟩, ⟨319, "DU/2002/676"⟩, ⟨319, "DU/2002/1179"⟩, ⟨319, "DU/2002/1384"⟩, ⟨319, "DU/2002/1684"⟩, ⟨319, "DU/1992/86"⟩, ⟨329, "DU/1996/561"⟩, ⟨345, "DU/1993/127"⟩, ⟨345, "DU/1995/702"⟩, ⟨345, "DU/1997/776"⟩, ⟨345, "DU/1997/926"⟩, ⟨345, "DU/1997/943"⟩, ⟨345, "DU/1998/905"⟩, ⟨345, "DU/2001/459"⟩, ⟨345, "DU/2001/639"⟩, ⟨345, "DU/2001/1150"⟩, ⟨345, "DU/2002/185"⟩, ⟨345, "DU/2002/365"⟩, ⟨345, "DU/2002/794"⟩, ⟨345, "DU/2002/1387"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨3, "DU/1999/1178"⟩, ⟨3, "DU/2001/679"⟩, ⟨3, "DU/2001/1643"⟩, ⟨3, "DU/2002/995"⟩, ⟨4, "DU/2002/1177"⟩, ⟨19, "DU/1998/1112"⟩, ⟨19, "DU/2001/41"⟩, ⟨20, "DU/2001/1080"⟩, ⟨231, "DU/2001/56"⟩, ⟨231, "DU/2001/475"⟩, ⟨231, "DU/2001/973"⟩, ⟨231, "DU/2001/1080"⟩, ⟨231, "DU/2002/675"⟩, ⟨231, "DU/2002/984"⟩, ⟨231, "DU/1995/1"⟩, ⟨241, "DU/2002/980"⟩, ⟨241, "DU/1990/19"⟩, ⟨319, "DU/2000/654"⟩, ⟨319, "DU/2000/1100"⟩, ⟨319, "DU/2001/1363"⟩, ⟨319, "DU/2002/820"⟩, ⟨319, "DU/2002/1672"⟩, ⟨329, "DU/2002/1397"⟩, ⟨345, "DU/1993/50"⟩, ⟨345, "DU/1993/599"⟩, ⟨345, "DU/1994/670"⟩, ⟨345, "DU/1995/231"⟩, ⟨345, "DU/1996/640"⟩, ⟨345, "DU/1997/722"⟩, ⟨345, "DU/1997/1104"⟩, ⟨345, "DU/1998/1076"⟩, ⟨345, "DU/1999/499"⟩, ⟨345, "DU/1999/596"⟩, ⟨345, "DU/1999/1100"⟩, ⟨345, "DU/2000/805"⟩, ⟨345, "DU/2000/1107"⟩, ⟨345, "DU/2001/92"⟩, ⟨345, "DU/2001/580"⟩, ⟨345, "DU/2001/858"⟩, ⟨345, "DU/2001/995"⟩, ⟨345, "DU/2001/1324"⟩, ⟨345, "DU/2002/1272"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_1800

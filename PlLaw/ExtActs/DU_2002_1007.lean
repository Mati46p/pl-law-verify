import PlLaw.Ext

/-! DU/2002/1007: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_1007
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1961/43" => .uchylony
  | "DU/1983/35" => .uchylony
  | "DU/1988/324" => .uchylony
  | "DU/1989/192" => .obowiazujacy
  | "DU/1991/28" => .uchylony
  | "DU/1994/535" => .obowiazujacy
  | "DU/1994/96" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1997/31" => .obowiazujacy
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/726" => .obowiazujacy
  | "DU/1997/740" => .obowiazujacy
  | "DU/1997/885" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/1999/1178" => .uchylony
  | "DU/1999/549" => .obowiazujacy
  | "DU/1999/95" => .uchylony
  | "DU/2000/1157" => .uchylony
  | "DU/2000/1193" => .obowiazujacy
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/489" => .uchylony
  | "DU/2000/958" => .obowiazujacy
  | "DU/2001/1115" => .obowiazujacy
  | "DU/2001/1229" => .uchylony
  | "DU/2001/1643" => .uchylony
  | "DU/2001/1800" => .obowiazujacy
  | "DU/2001/298" => .uchylony
  | "DU/2001/389" => .uchylony
  | "DU/2001/509" => .obowiazujacy
  | "DU/2001/636" => .obowiazujacy
  | "DU/2001/679" => .uchylony
  | "DU/2002/2" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2002/984" => .uchylony
  | "DU/2002/995" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨15, "DU/2001/636"⟩, ⟨15, "DU/2002/676"⟩, ⟨21, "DU/2000/958"⟩, ⟨21, "DU/2000/1193"⟩, ⟨21, "DU/2001/509"⟩, ⟨21, "DU/2001/1115"⟩, ⟨21, "DU/2002/2"⟩, ⟨26, "DU/1999/287"⟩, ⟨31, "DU/2001/636"⟩, ⟨31, "DU/2002/676"⟩, ⟨40, "DU/1999/549"⟩, ⟨40, "DU/2002/676"⟩, ⟨52, "DU/1996/496"⟩, ⟨52, "DU/1997/554"⟩, ⟨52, "DU/1997/726"⟩, ⟨52, "DU/1998/668"⟩, ⟨52, "DU/2000/1268"⟩, ⟨52, "DU/2001/1190"⟩, ⟨52, "DU/2001/1800"⟩, ⟨63, "DU/1994/535"⟩, ⟨63, "DU/1997/554"⟩, ⟨63, "DU/1997/731"⟩, ⟨63, "DU/1998/668"⟩, ⟨63, "DU/2000/1268"⟩, ⟨123, "DU/1960/168"⟩, ⟨153, "DU/1994/535"⟩, ⟨210, "DU/1960/168"⟩, ⟨467, "DU/1999/549"⟩, ⟨467, "DU/2002/676"⟩, ⟨471, "DU/2002/676"⟩, ⟨472, "DU/1989/192"⟩, ⟨472, "DU/1997/31"⟩, ⟨472, "DU/1997/554"⟩, ⟨472, "DU/1997/740"⟩, ⟨472, "DU/1999/549"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨14, "DU/2001/389"⟩, ⟨14, "DU/1991/28"⟩, ⟨15, "DU/2000/489"⟩, ⟨21, "DU/1999/1178"⟩, ⟨21, "DU/2001/679"⟩, ⟨21, "DU/2001/1643"⟩, ⟨21, "DU/2002/995"⟩, ⟨24, "DU/1999/1178"⟩, ⟨25, "DU/1999/1178"⟩, ⟨31, "DU/2000/489"⟩, ⟨40, "DU/2001/298"⟩, ⟨44, "DU/1999/1178"⟩, ⟨52, "DU/1994/96"⟩, ⟨52, "DU/1997/885"⟩, ⟨52, "DU/2000/1157"⟩, ⟨52, "DU/2001/1229"⟩, ⟨52, "DU/2002/984"⟩, ⟨63, "DU/1999/95"⟩, ⟨167, "DU/1994/96"⟩, ⟨255, "DU/2000/489"⟩, ⟨450, "DU/2000/489"⟩, ⟨460, "DU/1994/96"⟩, ⟨467, "DU/2001/298"⟩, ⟨471, "DU/2001/679"⟩, ⟨472, "DU/1961/43"⟩, ⟨472, "DU/1983/35"⟩, ⟨472, "DU/1988/324"⟩, ⟨472, "DU/2001/679"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_1007

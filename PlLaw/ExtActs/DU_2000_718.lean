import PlLaw.Ext

/-! DU/2000/718: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_718
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1950/524" => .uchylony
  | "DU/1980/6" => .uchylony
  | "DU/1982/52" => .uchylony
  | "DU/1988/195" => .uchylony
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/504" => .uchylony
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/28" => .uchylony
  | "DU/1991/420" => .uchylony
  | "DU/1991/442" => .uchylony
  | "DU/1992/450" => .obowiazujacy
  | "DU/1993/240" => .uchylony
  | "DU/1993/34" => .obowiazujacy
  | "DU/1993/50" => .uchylony
  | "DU/1994/196" => .uchylony
  | "DU/1995/152" => .uchylony
  | "DU/1995/446" => .uchylony
  | "DU/1995/564" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/622" => .obowiazujacy
  | "DU/1996/74" => .uchylony
  | "DU/1997/1085" => .uchylony
  | "DU/1997/118" => .uchylony
  | "DU/1997/272" => .obowiazujacy
  | "DU/1997/296" => .uchylony
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/43" => .obowiazujacy
  | "DU/1997/469" => .uchylony
  | "DU/1997/500" => .uchylony
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/590" => .uchylony
  | "DU/1997/592" => .uchylony
  | "DU/1997/675" => .uchylony
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/734" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/775" => .obowiazujacy
  | "DU/1997/885" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/938" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/1014" => .uchylony
  | "DU/1998/1060" => .obowiazujacy
  | "DU/1998/1063" => .uchylony
  | "DU/1998/1126" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/577" => .uchylony
  | "DU/1998/578" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1998/984" => .uchylony
  | "DU/1999/1178" => .uchylony
  | "DU/1999/461" => .uchylony
  | "DU/1999/778" => .obowiazujacy
  | "DU/1999/928" => .uchylony
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/268" => .obowiazujacy
  | "DU/2000/306" => .obowiazujacy
  | "DU/2000/489" => .uchylony
  | "DU/2000/550" => .uchylony
  | "DU/2000/552" => .obowiazujacy
  | "DU/2000/648" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨166, "DU/1996/496"⟩, ⟨166, "DU/1996/622"⟩, ⟨166, "DU/1997/770"⟩, ⟨166, "DU/1998/668"⟩, ⟨166, "DU/2000/136"⟩, ⟨167, "DU/1990/198"⟩, ⟨167, "DU/1994/536"⟩, ⟨167, "DU/1996/496"⟩, ⟨167, "DU/1997/348"⟩, ⟨167, "DU/1998/668"⟩, ⟨167, "DU/2000/136"⟩, ⟨168, "DU/1996/261"⟩, ⟨168, "DU/1996/496"⟩, ⟨168, "DU/1996/622"⟩, ⟨168, "DU/1997/43"⟩, ⟨168, "DU/1997/679"⟩, ⟨168, "DU/1997/686"⟩, ⟨168, "DU/1997/734"⟩, ⟨168, "DU/1997/775"⟩, ⟨168, "DU/1998/1126"⟩, ⟨168, "DU/2000/306"⟩, ⟨168, "DU/2000/552"⟩, ⟨168, "DU/1990/95"⟩, ⟨176, "DU/1996/496"⟩, ⟨176, "DU/1997/272"⟩, ⟨176, "DU/1997/554"⟩, ⟨176, "DU/1997/770"⟩, ⟨176, "DU/1997/926"⟩, ⟨176, "DU/1998/887"⟩, ⟨177, "DU/1996/496"⟩, ⟨177, "DU/1997/770"⟩, ⟨177, "DU/1998/668"⟩, ⟨178, "DU/1992/450"⟩, ⟨178, "DU/1999/1177"⟩, ⟨181, "DU/1997/938"⟩, ⟨181, "DU/2000/648"⟩, ⟨186, "DU/2000/136"⟩, ⟨186, "DU/1997/943"⟩, ⟨187, "DU/1998/576"⟩, ⟨187, "DU/1998/1060"⟩, ⟨187, "DU/1998/1126"⟩, ⟨187, "DU/2000/136"⟩, ⟨187, "DU/2000/306"⟩, ⟨192, "DU/1999/778"⟩, ⟨192, "DU/2000/136"⟩, ⟨192, "DU/2000/268"⟩, ⟨195, "DU/1998/578"⟩, ⟨195, "DU/2000/136"⟩, ⟨195, "DU/2000/306"⟩, ⟨195, "DU/2000/552"⟩, ⟨201, "DU/1993/34"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨166, "DU/1994/196"⟩, ⟨166, "DU/1995/446"⟩, ⟨166, "DU/1997/296"⟩, ⟨166, "DU/1997/592"⟩, ⟨166, "DU/1997/885"⟩, ⟨166, "DU/1999/1178"⟩, ⟨166, "DU/2000/550"⟩, ⟨166, "DU/1980/6"⟩, ⟨167, "DU/1988/195"⟩, ⟨167, "DU/1991/442"⟩, ⟨167, "DU/1993/50"⟩, ⟨167, "DU/1997/1085"⟩, ⟨167, "DU/1982/52"⟩, ⟨168, "DU/1996/74"⟩, ⟨168, "DU/1998/1014"⟩, ⟨176, "DU/1995/564"⟩, ⟨176, "DU/1997/675"⟩, ⟨176, "DU/1998/984"⟩, ⟨176, "DU/1999/461"⟩, ⟨176, "DU/1990/504"⟩, ⟨177, "DU/1991/28"⟩, ⟨177, "DU/1993/240"⟩, ⟨177, "DU/1995/152"⟩, ⟨177, "DU/1997/118"⟩, ⟨177, "DU/1997/469"⟩, ⟨177, "DU/1997/500"⟩, ⟨177, "DU/1997/590"⟩, ⟨181, "DU/1998/1063"⟩, ⟨186, "DU/1999/928"⟩, ⟨186, "DU/2000/489"⟩, ⟨186, "DU/2000/550"⟩, ⟨187, "DU/1998/1014"⟩, ⟨187, "DU/2000/550"⟩, ⟨192, "DU/1998/577"⟩, ⟨192, "DU/2000/550"⟩, ⟨195, "DU/1998/1014"⟩, ⟨201, "DU/1950/524"⟩, ⟨201, "DU/1991/420"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_718

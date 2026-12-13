import PlLaw.Ext

/-! DU/2001/497: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_497
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1980/6" => .uchylony
  | "DU/1990/124" => .uchylony
  | "DU/1990/253" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1994/195" => .uchylony
  | "DU/1994/196" => .uchylony
  | "DU/1994/396" => .obowiazujacy
  | "DU/1994/471" => .uchylony
  | "DU/1995/446" => .uchylony
  | "DU/1995/601" => .obowiazujacy
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/622" => .obowiazujacy
  | "DU/1996/74" => .uchylony
  | "DU/1997/153" => .uchylony
  | "DU/1997/296" => .uchylony
  | "DU/1997/43" => .obowiazujacy
  | "DU/1997/592" => .uchylony
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/734" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/775" => .obowiazujacy
  | "DU/1997/885" => .uchylony
  | "DU/1998/1014" => .uchylony
  | "DU/1998/1060" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/1126" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/577" => .uchylony
  | "DU/1998/578" => .obowiazujacy
  | "DU/1998/602" => .uchylony
  | "DU/1998/603" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/847" => .uchylony
  | "DU/1998/872" => .obowiazujacy
  | "DU/1999/1044" => .uchylony
  | "DU/1999/1178" => .uchylony
  | "DU/1999/1182" => .obowiazujacy
  | "DU/1999/1255" => .obowiazujacy
  | "DU/1999/360" => .obowiazujacy
  | "DU/1999/485" => .uchylony
  | "DU/1999/778" => .obowiazujacy
  | "DU/2000/1009" => .obowiazujacy
  | "DU/2000/1041" => .obowiazujacy
  | "DU/2000/1157" => .uchylony
  | "DU/2000/1158" => .obowiazujacy
  | "DU/2000/1165" => .obowiazujacy
  | "DU/2000/1251" => .uchylony
  | "DU/2000/1312" => .obowiazujacy
  | "DU/2000/1315" => .obowiazujacy
  | "DU/2000/1321" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/228" => .obowiazujacy
  | "DU/2000/239" => .obowiazujacy
  | "DU/2000/268" => .obowiazujacy
  | "DU/2000/306" => .obowiazujacy
  | "DU/2000/550" => .uchylony
  | "DU/2000/552" => .obowiazujacy
  | "DU/2000/632" => .obowiazujacy
  | "DU/2000/69" => .obowiazujacy
  | "DU/2000/70" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2000/985" => .obowiazujacy
  | "DU/2001/43" => .obowiazujacy
  | "DU/2001/452" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1996/261"⟩, ⟨0, "DU/1996/496"⟩, ⟨0, "DU/1996/622"⟩, ⟨0, "DU/1997/43"⟩, ⟨0, "DU/1997/679"⟩, ⟨0, "DU/1997/686"⟩, ⟨0, "DU/1997/734"⟩, ⟨0, "DU/1997/775"⟩, ⟨0, "DU/1998/1126"⟩, ⟨0, "DU/2000/306"⟩, ⟨0, "DU/2000/552"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2000/985"⟩, ⟨0, "DU/2000/1009"⟩, ⟨0, "DU/2000/1041"⟩, ⟨0, "DU/1990/95"⟩, ⟨141, "DU/1998/578"⟩, ⟨141, "DU/2000/136"⟩, ⟨141, "DU/2000/306"⟩, ⟨141, "DU/2000/552"⟩, ⟨141, "DU/2000/718"⟩, ⟨141, "DU/2000/985"⟩, ⟨141, "DU/2000/1009"⟩, ⟨141, "DU/2000/1041"⟩, ⟨213, "DU/1998/576"⟩, ⟨213, "DU/1998/1060"⟩, ⟨213, "DU/1998/1126"⟩, ⟨213, "DU/2000/136"⟩, ⟨213, "DU/2000/306"⟩, ⟨213, "DU/2000/718"⟩, ⟨213, "DU/2000/985"⟩, ⟨213, "DU/2000/1009"⟩, ⟨213, "DU/2000/1041"⟩, ⟨277, "DU/1999/778"⟩, ⟨277, "DU/2000/136"⟩, ⟨277, "DU/2000/268"⟩, ⟨277, "DU/2000/718"⟩, ⟨277, "DU/2000/1321"⟩, ⟨277, "DU/2001/43"⟩, ⟨282, "DU/1996/496"⟩, ⟨282, "DU/1996/622"⟩, ⟨282, "DU/1997/770"⟩, ⟨282, "DU/1998/668"⟩, ⟨282, "DU/2000/136"⟩, ⟨282, "DU/2000/718"⟩, ⟨283, "DU/1990/253"⟩, ⟨283, "DU/1997/43"⟩, ⟨283, "DU/1998/1118"⟩, ⟨283, "DU/1998/1126"⟩, ⟨283, "DU/2000/136"⟩, ⟨283, "DU/2000/306"⟩, ⟨283, "DU/2000/1165"⟩, ⟨284, "DU/1994/396"⟩, ⟨284, "DU/1995/601"⟩, ⟨284, "DU/2000/306"⟩, ⟨289, "DU/1998/1060"⟩, ⟨300, "DU/1998/603"⟩, ⟨300, "DU/1998/656"⟩, ⟨300, "DU/1999/1182"⟩, ⟨303, "DU/1998/872"⟩, ⟨303, "DU/1998/1126"⟩, ⟨303, "DU/2000/70"⟩, ⟨303, "DU/2000/136"⟩, ⟨303, "DU/2000/228"⟩, ⟨303, "DU/2000/239"⟩, ⟨303, "DU/2000/632"⟩, ⟨303, "DU/2000/1041"⟩, ⟨303, "DU/2000/1312"⟩, ⟨314, "DU/1999/360"⟩, ⟨314, "DU/1999/778"⟩, ⟨314, "DU/1999/1255"⟩, ⟨314, "DU/2000/69"⟩, ⟨314, "DU/2000/136"⟩, ⟨314, "DU/2000/1041"⟩, ⟨314, "DU/2000/1315"⟩, ⟨319, "DU/2000/1041"⟩, ⟨319, "DU/2000/1158"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1996/74"⟩, ⟨0, "DU/1998/1014"⟩, ⟨58, "DU/1998/602"⟩, ⟨75, "DU/1998/602"⟩, ⟨141, "DU/1998/1014"⟩, ⟨213, "DU/1998/1014"⟩, ⟨213, "DU/2000/550"⟩, ⟨277, "DU/1998/577"⟩, ⟨277, "DU/2000/550"⟩, ⟨282, "DU/1994/196"⟩, ⟨282, "DU/1995/446"⟩, ⟨282, "DU/1997/296"⟩, ⟨282, "DU/1997/592"⟩, ⟨282, "DU/1997/885"⟩, ⟨282, "DU/1999/1178"⟩, ⟨282, "DU/2000/550"⟩, ⟨282, "DU/2000/1157"⟩, ⟨282, "DU/2001/452"⟩, ⟨282, "DU/1980/6"⟩, ⟨283, "DU/1990/124"⟩, ⟨283, "DU/1994/471"⟩, ⟨283, "DU/1997/153"⟩, ⟨284, "DU/1994/195"⟩, ⟨284, "DU/1998/847"⟩, ⟨284, "DU/1999/1044"⟩, ⟨289, "DU/1998/602"⟩, ⟨314, "DU/1998/1014"⟩, ⟨314, "DU/1999/485"⟩, ⟨314, "DU/2000/550"⟩, ⟨314, "DU/2000/1251"⟩, ⟨319, "DU/2000/550"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_497

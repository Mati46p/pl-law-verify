import PlLaw.Ext

/-! DU/2002/253: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_253
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1962/48" => .uchylony
  | "DU/1964/296" => .obowiazujacy
  | "DU/1971/114" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1981/58" => .obowiazujacy
  | "DU/1982/80" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1987/127" => .uchylony
  | "DU/1990/344" => .uchylony
  | "DU/1990/504" => .uchylony
  | "DU/1991/253" => .uchylony
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/1991/493" => .obowiazujacy
  | "DU/1991/74" => .uchylony
  | "DU/1992/86" => .obowiazujacy
  | "DU/1993/202" => .uchylony
  | "DU/1993/34" => .obowiazujacy
  | "DU/1994/415" => .uchylony
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1995/433" => .obowiazujacy
  | "DU/1995/446" => .uchylony
  | "DU/1995/654" => .obowiazujacy
  | "DU/1995/724" => .uchylony
  | "DU/1996/113" => .uchylony
  | "DU/1996/32" => .obowiazujacy
  | "DU/1996/352" => .uchylony
  | "DU/1996/404" => .uchylony
  | "DU/1996/492" => .obowiazujacy
  | "DU/1996/493" => .uchylony
  | "DU/1996/561" => .obowiazujacy
  | "DU/1997/164" => .obowiazujacy
  | "DU/1997/468" => .uchylony
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/675" => .uchylony
  | "DU/1997/680" => .uchylony
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/754" => .uchylony
  | "DU/1997/932" => .uchylony
  | "DU/1997/933" => .uchylony
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/1121" => .uchylony
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/483" => .uchylony
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1158" => .obowiazujacy
  | "DU/2000/1216" => .uchylony
  | "DU/2000/550" => .uchylony
  | "DU/2000/852" => .uchylony
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2001/1405" => .obowiazujacy
  | "DU/2001/475" => .uchylony
  | "DU/2001/811" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨32, "DU/2000/1037"⟩, ⟨92, "DU/1964/296"⟩, ⟨95, "DU/1971/114"⟩, ⟨96, "DU/1981/58"⟩, ⟨98, "DU/1982/80"⟩, ⟨99, "DU/1985/60"⟩, ⟨153, "DU/1983/173"⟩, ⟨153, "DU/1991/493"⟩, ⟨208, "DU/1991/350"⟩, ⟨209, "DU/1991/444"⟩, ⟨212, "DU/1991/464"⟩, ⟨213, "DU/1992/86"⟩, ⟨217, "DU/1993/34"⟩, ⟨221, "DU/1994/591"⟩, ⟨228, "DU/1994/627"⟩, ⟨267, "DU/1995/433"⟩, ⟨271, "DU/1995/654"⟩, ⟨297, "DU/1996/32"⟩, ⟨332, "DU/1996/561"⟩, ⟨345, "DU/1997/484"⟩, ⟨352, "DU/1997/602"⟩, ⟨365, "DU/1997/741"⟩, ⟨377, "DU/1997/934"⟩, ⟨396, "DU/1997/939"⟩, ⟨418, "DU/1998/887"⟩, ⟨454, "DU/2000/1158"⟩, ⟨471, "DU/2001/811"⟩, ⟨472, "DU/2001/1405"⟩, ⟨475, "DU/2001/1371"⟩, ⟨503, "DU/1974/141"⟩, ⟨509, "DU/2006/1592"⟩, ⟨531, "DU/1996/492"⟩, ⟨533, "DU/1997/164"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨83, "DU/1962/48"⟩, ⟨131, "DU/1987/127"⟩, ⟨174, "DU/1990/344"⟩, ⟨199, "DU/1990/504"⟩, ⟨218, "DU/1994/415"⟩, ⟨268, "DU/1995/446"⟩, ⟨274, "DU/1995/724"⟩, ⟨298, "DU/1996/113"⟩, ⟨303, "DU/1996/404"⟩, ⟨328, "DU/1996/493"⟩, ⟨344, "DU/1997/468"⟩, ⟨355, "DU/1997/675"⟩, ⟨356, "DU/1997/754"⟩, ⟨370, "DU/1997/932"⟩, ⟨373, "DU/1997/680"⟩, ⟨376, "DU/1997/933"⟩, ⟨376, "DU/1990/344"⟩, ⟨421, "DU/1998/1121"⟩, ⟨422, "DU/2000/550"⟩, ⟨423, "DU/2000/852"⟩, ⟨463, "DU/2000/1216"⟩, ⟨470, "DU/2001/475"⟩, ⟨507, "DU/1999/483"⟩, ⟨533, "DU/1993/202"⟩, ⟨538, "DU/1991/74"⟩, ⟨539, "DU/1996/352"⟩, ⟨540, "DU/1991/253"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_253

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
  | "DU/1982/80" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1987/127" => .uchylony
  | "DU/1990/344" => .uchylony
  | "DU/1990/504" => .uchylony
  | "DU/1991/253" => .uchylony
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/1991/74" => .uchylony
  | "DU/1992/86" => .obowiazujacy
  | "DU/1993/202" => .uchylony
  | "DU/1993/34" => .obowiazujacy
  | "DU/1994/415" => .uchylony
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1995/1" => .uchylony
  | "DU/1995/433" => .obowiazujacy
  | "DU/1995/446" => .uchylony
  | "DU/1995/724" => .uchylony
  | "DU/1996/113" => .uchylony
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
  | "DU/1997/943" => .obowiazujacy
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
def okRefs : List ExtRef := [⟨31, "DU/2000/1037"⟩, ⟨91, "DU/1964/296"⟩, ⟨94, "DU/1971/114"⟩, ⟨97, "DU/1982/80"⟩, ⟨98, "DU/1985/60"⟩, ⟨189, "DU/1991/350"⟩, ⟨190, "DU/1991/444"⟩, ⟨193, "DU/1991/464"⟩, ⟨194, "DU/1992/86"⟩, ⟨201, "DU/1993/34"⟩, ⟨205, "DU/1994/591"⟩, ⟨212, "DU/1994/627"⟩, ⟨251, "DU/1995/433"⟩, ⟨314, "DU/1996/561"⟩, ⟨327, "DU/1997/484"⟩, ⟨334, "DU/1997/602"⟩, ⟨347, "DU/1997/741"⟩, ⟨359, "DU/1997/934"⟩, ⟨378, "DU/1997/939"⟩, ⟨382, "DU/1997/943"⟩, ⟨400, "DU/1998/887"⟩, ⟨432, "DU/2000/1158"⟩, ⟨449, "DU/2001/811"⟩, ⟨452, "DU/2001/1405"⟩, ⟨455, "DU/2001/1371"⟩, ⟨483, "DU/1974/141"⟩, ⟨489, "DU/2006/1592"⟩, ⟨511, "DU/1996/492"⟩, ⟨513, "DU/1997/164"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨82, "DU/1962/48"⟩, ⟨109, "DU/1987/127"⟩, ⟨157, "DU/1990/344"⟩, ⟨180, "DU/1990/504"⟩, ⟨202, "DU/1994/415"⟩, ⟨235, "DU/1995/1"⟩, ⟨252, "DU/1995/446"⟩, ⟨256, "DU/1995/724"⟩, ⟨280, "DU/1996/113"⟩, ⟨285, "DU/1996/404"⟩, ⟨310, "DU/1996/493"⟩, ⟨326, "DU/1997/468"⟩, ⟨337, "DU/1997/675"⟩, ⟨338, "DU/1997/754"⟩, ⟨352, "DU/1997/932"⟩, ⟨355, "DU/1997/680"⟩, ⟨358, "DU/1997/933"⟩, ⟨358, "DU/1990/344"⟩, ⟨404, "DU/2000/550"⟩, ⟨405, "DU/2000/852"⟩, ⟨441, "DU/2000/1216"⟩, ⟨448, "DU/2001/475"⟩, ⟨487, "DU/1999/483"⟩, ⟨513, "DU/1993/202"⟩, ⟨517, "DU/1991/74"⟩, ⟨518, "DU/1996/352"⟩, ⟨519, "DU/1991/253"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_253

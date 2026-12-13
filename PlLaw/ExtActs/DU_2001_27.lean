import PlLaw.Ext

/-! DU/2001/27: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_27
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/157" => .uchylony
  | "DU/1974/231" => .uchylony
  | "DU/1975/234" => .obowiazujacy
  | "DU/1982/210" => .obowiazujacy
  | "DU/1983/33" => .obowiazujacy
  | "DU/1984/241" => .uchylony
  | "DU/1985/86" => .obowiazujacy
  | "DU/1987/123" => .obowiazujacy
  | "DU/1988/324" => .uchylony
  | "DU/1989/175" => .uchylony
  | "DU/1989/21" => .uchylony
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/306" => .obowiazujacy
  | "DU/1990/318" => .obowiazujacy
  | "DU/1990/464" => .uchylony
  | "DU/1990/88" => .uchylony
  | "DU/1991/146" => .uchylony
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/496" => .obowiazujacy
  | "DU/1991/92" => .obowiazujacy
  | "DU/1992/265" => .uchylony
  | "DU/1992/89" => .uchylony
  | "DU/1993/53" => .obowiazujacy
  | "DU/1994/388" => .obowiazujacy
  | "DU/1994/509" => .uchylony
  | "DU/1994/654" => .uchylony
  | "DU/1995/288" => .uchylony
  | "DU/1995/417" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/189" => .obowiazujacy
  | "DU/1996/32" => .obowiazujacy
  | "DU/1996/350" => .obowiazujacy
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/703" => .obowiazujacy
  | "DU/1997/183" => .obowiazujacy
  | "DU/1997/313" => .uchylony
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/471" => .obowiazujacy
  | "DU/1997/538" => .uchylony
  | "DU/1997/643" => .uchylony
  | "DU/1997/723" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/752" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/882" => .uchylony
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/940" => .obowiazujacy
  | "DU/1997/944" => .uchylony
  | "DU/1998/1119" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/757" => .obowiazujacy
  | "DU/1998/787" => .uchylony
  | "DU/1999/1281" => .uchylony
  | "DU/1999/399" => .obowiazujacy
  | "DU/1999/532" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/1999/874" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1041" => .obowiazujacy
  | "DU/2000/1070" => .uchylony
  | "DU/2000/1104" => .obowiazujacy
  | "DU/2000/1191" => .uchylony
  | "DU/2000/1228" => .obowiazujacy
  | "DU/2000/1310" => .obowiazujacy
  | "DU/2000/1314" => .obowiazujacy
  | "DU/2000/1317" => .uchylony
  | "DU/2000/1319" => .uchylony
  | "DU/2000/1324" => .obowiazujacy
  | "DU/2000/176" => .uchylony
  | "DU/2000/269" => .obowiazujacy
  | "DU/2000/270" => .uchylony
  | "DU/2000/46" => .uchylony
  | "DU/2000/543" => .uchylony
  | "DU/2000/552" => .obowiazujacy
  | "DU/2000/665" => .obowiazujacy
  | "DU/2000/67" => .obowiazujacy
  | "DU/2000/703" => .obowiazujacy
  | "DU/2000/816" => .obowiazujacy
  | "DU/2000/852" => .uchylony
  | "DU/2000/903" => .uchylony
  | "DU/2000/946" => .uchylony
  | "DU/2000/988" => .uchylony
  | "DU/2001/27" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨13, "DU/1995/654"⟩, ⟨13, "DU/1996/32"⟩, ⟨13, "DU/1996/110"⟩, ⟨13, "DU/1996/189"⟩, ⟨13, "DU/1997/183"⟩, ⟨13, "DU/1997/723"⟩, ⟨13, "DU/1997/769"⟩, ⟨13, "DU/1999/399"⟩, ⟨13, "DU/1999/636"⟩, ⟨13, "DU/1999/874"⟩, ⟨13, "DU/1999/1151"⟩, ⟨13, "DU/1982/210"⟩, ⟨15, "DU/1994/388"⟩, ⟨95, "DU/2000/67"⟩, ⟨95, "DU/2000/1041"⟩, ⟨132, "DU/1964/93"⟩, ⟨139, "DU/1964/296"⟩, ⟨139, "DU/1965/113"⟩, ⟨139, "DU/1975/234"⟩, ⟨139, "DU/1982/82"⟩, ⟨139, "DU/1982/210"⟩, ⟨139, "DU/1983/33"⟩, ⟨139, "DU/1985/86"⟩, ⟨139, "DU/1987/123"⟩, ⟨139, "DU/1990/198"⟩, ⟨139, "DU/1990/306"⟩, ⟨139, "DU/1990/318"⟩, ⟨139, "DU/1991/24"⟩, ⟨139, "DU/1991/92"⟩, ⟨139, "DU/1991/496"⟩, ⟨139, "DU/1993/53"⟩, ⟨139, "DU/1995/417"⟩, ⟨139, "DU/1996/110"⟩, ⟨139, "DU/1996/189"⟩, ⟨139, "DU/1996/350"⟩, ⟨139, "DU/1996/703"⟩, ⟨139, "DU/1997/270"⟩, ⟨139, "DU/1997/348"⟩, ⟨139, "DU/1997/471"⟩, ⟨139, "DU/1997/752"⟩, ⟨139, "DU/1997/769"⟩, ⟨139, "DU/1997/934"⟩, ⟨139, "DU/1997/940"⟩, ⟨139, "DU/1998/668"⟩, ⟨139, "DU/1998/757"⟩, ⟨139, "DU/1999/532"⟩, ⟨139, "DU/2000/269"⟩, ⟨139, "DU/2000/552"⟩, ⟨139, "DU/2000/665"⟩, ⟨139, "DU/2000/1037"⟩, ⟨139, "DU/2000/1314"⟩, ⟨140, "DU/1995/654"⟩, ⟨140, "DU/1996/32"⟩, ⟨140, "DU/1996/110"⟩, ⟨140, "DU/1996/189"⟩, ⟨140, "DU/1997/183"⟩, ⟨140, "DU/1997/723"⟩, ⟨140, "DU/1997/769"⟩, ⟨140, "DU/1999/399"⟩, ⟨140, "DU/1999/636"⟩, ⟨140, "DU/1999/874"⟩, ⟨140, "DU/1999/1151"⟩, ⟨140, "DU/1982/210"⟩, ⟨169, "DU/2000/703"⟩, ⟨169, "DU/2000/816"⟩, ⟨169, "DU/2000/1104"⟩, ⟨169, "DU/2000/1228"⟩, ⟨169, "DU/2000/1324"⟩, ⟨169, "DU/1991/350"⟩, ⟨174, "DU/2000/67"⟩, ⟨174, "DU/2000/1041"⟩, ⟨174, "DU/2001/27"⟩, ⟨175, "DU/1995/654"⟩, ⟨176, "DU/1996/32"⟩, ⟨176, "DU/1996/496"⟩, ⟨176, "DU/1997/508"⟩, ⟨176, "DU/1997/652"⟩, ⟨176, "DU/2000/27"⟩, ⟨176, "DU/2000/1310"⟩, ⟨184, "DU/1997/741"⟩, ⟨187, "DU/1964/296"⟩, ⟨202, "DU/1964/93"⟩, ⟨233, "DU/1964/93"⟩, ⟨252, "DU/1964/296"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨13, "DU/1995/288"⟩, ⟨15, "DU/2000/903"⟩, ⟨95, "DU/1998/787"⟩, ⟨95, "DU/1998/1119"⟩, ⟨95, "DU/1999/1281"⟩, ⟨95, "DU/2000/46"⟩, ⟨95, "DU/2000/946"⟩, ⟨95, "DU/2000/988"⟩, ⟨95, "DU/2000/1317"⟩, ⟨95, "DU/1994/509"⟩, ⟨139, "DU/1974/157"⟩, ⟨139, "DU/1974/231"⟩, ⟨139, "DU/1984/241"⟩, ⟨139, "DU/1988/324"⟩, ⟨139, "DU/1989/21"⟩, ⟨139, "DU/1989/175"⟩, ⟨139, "DU/1990/88"⟩, ⟨139, "DU/1990/464"⟩, ⟨139, "DU/1994/509"⟩, ⟨139, "DU/1997/643"⟩, ⟨139, "DU/1997/882"⟩, ⟨139, "DU/1997/944"⟩, ⟨139, "DU/2000/852"⟩, ⟨139, "DU/2000/1191"⟩, ⟨139, "DU/2000/1319"⟩, ⟨140, "DU/1995/288"⟩, ⟨169, "DU/2000/176"⟩, ⟨169, "DU/2000/270"⟩, ⟨174, "DU/1998/787"⟩, ⟨174, "DU/1998/1119"⟩, ⟨174, "DU/1999/1281"⟩, ⟨174, "DU/2000/46"⟩, ⟨174, "DU/2000/946"⟩, ⟨174, "DU/2000/988"⟩, ⟨174, "DU/2000/1317"⟩, ⟨174, "DU/1994/509"⟩, ⟨175, "DU/2000/1070"⟩, ⟨179, "DU/1997/538"⟩, ⟨184, "DU/2000/543"⟩, ⟨253, "DU/1991/146"⟩, ⟨253, "DU/1992/89"⟩, ⟨253, "DU/1992/265"⟩, ⟨253, "DU/1994/654"⟩, ⟨253, "DU/1997/313"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_27

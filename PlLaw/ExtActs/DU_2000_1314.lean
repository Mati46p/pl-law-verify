import PlLaw.Ext

/-! DU/2000/1314: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_1314
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/157" => .uchylony
  | "DU/1974/231" => .uchylony
  | "DU/1975/234" => .obowiazujacy
  | "DU/1982/210" => .obowiazujacy
  | "DU/1983/33" => .obowiazujacy
  | "DU/1984/241" => .uchylony
  | "DU/1985/137" => .uchylony
  | "DU/1985/86" => .obowiazujacy
  | "DU/1987/123" => .obowiazujacy
  | "DU/1988/324" => .uchylony
  | "DU/1989/175" => .uchylony
  | "DU/1989/21" => .uchylony
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/306" => .obowiazujacy
  | "DU/1990/318" => .obowiazujacy
  | "DU/1990/385" => .uchylony
  | "DU/1990/464" => .uchylony
  | "DU/1990/88" => .uchylony
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/496" => .obowiazujacy
  | "DU/1991/92" => .obowiazujacy
  | "DU/1992/254" => .obowiazujacy
  | "DU/1992/314" => .uchylony
  | "DU/1993/53" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/25" => .uchylony
  | "DU/1994/3" => .obowiazujacy
  | "DU/1994/355" => .uchylony
  | "DU/1994/421" => .uchylony
  | "DU/1994/509" => .uchylony
  | "DU/1994/591" => .obowiazujacy
  | "DU/1995/163" => .uchylony
  | "DU/1995/406" => .uchylony
  | "DU/1995/417" => .obowiazujacy
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/189" => .obowiazujacy
  | "DU/1996/34" => .uchylony
  | "DU/1996/350" => .obowiazujacy
  | "DU/1996/367" => .obowiazujacy
  | "DU/1996/703" => .obowiazujacy
  | "DU/1997/153" => .uchylony
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/471" => .obowiazujacy
  | "DU/1997/590" => .uchylony
  | "DU/1997/591" => .uchylony
  | "DU/1997/604" => .obowiazujacy
  | "DU/1997/643" => .uchylony
  | "DU/1997/661" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/751" => .uchylony
  | "DU/1997/752" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/782" => .obowiazujacy
  | "DU/1997/882" => .uchylony
  | "DU/1997/884" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/940" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1997/944" => .uchylony
  | "DU/1998/1064" => .uchylony
  | "DU/1998/1115" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/310" => .uchylony
  | "DU/1998/607" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/757" => .obowiazujacy
  | "DU/1999/1178" => .uchylony
  | "DU/1999/1255" => .obowiazujacy
  | "DU/1999/180" => .obowiazujacy
  | "DU/1999/532" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/1999/853" => .obowiazujacy
  | "DU/1999/928" => .uchylony
  | "DU/1999/931" => .obowiazujacy
  | "DU/1999/934" => .uchylony
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1158" => .obowiazujacy
  | "DU/2000/1191" => .uchylony
  | "DU/2000/1193" => .obowiazujacy
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/269" => .obowiazujacy
  | "DU/2000/489" => .uchylony
  | "DU/2000/550" => .uchylony
  | "DU/2000/551" => .obowiazujacy
  | "DU/2000/552" => .obowiazujacy
  | "DU/2000/580" => .obowiazujacy
  | "DU/2000/665" => .obowiazujacy
  | "DU/2000/678" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2000/816" => .obowiazujacy
  | "DU/2000/852" => .uchylony
  | "DU/2000/948" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1992/254"⟩, ⟨0, "DU/1994/3"⟩, ⟨0, "DU/1994/163"⟩, ⟨0, "DU/1994/591"⟩, ⟨0, "DU/1996/110"⟩, ⟨0, "DU/1997/661"⟩, ⟨0, "DU/1997/770"⟩, ⟨0, "DU/1997/943"⟩, ⟨0, "DU/1998/668"⟩, ⟨0, "DU/1998/1115"⟩, ⟨0, "DU/2000/1268"⟩, ⟨8, "DU/1998/668"⟩, ⟨8, "DU/2000/1268"⟩, ⟨11, "DU/1998/668"⟩, ⟨11, "DU/2000/948"⟩, ⟨11, "DU/2000/1268"⟩, ⟨21, "DU/1997/884"⟩, ⟨21, "DU/1997/1043"⟩, ⟨21, "DU/1998/714"⟩, ⟨21, "DU/1999/401"⟩, ⟨21, "DU/2000/486"⟩, ⟨64, "DU/1964/296"⟩, ⟨64, "DU/1965/113"⟩, ⟨64, "DU/1975/234"⟩, ⟨64, "DU/1982/82"⟩, ⟨64, "DU/1982/210"⟩, ⟨64, "DU/1983/33"⟩, ⟨64, "DU/1985/86"⟩, ⟨64, "DU/1987/123"⟩, ⟨64, "DU/1990/198"⟩, ⟨64, "DU/1990/306"⟩, ⟨64, "DU/1990/318"⟩, ⟨64, "DU/1991/24"⟩, ⟨64, "DU/1991/92"⟩, ⟨64, "DU/1991/496"⟩, ⟨64, "DU/1993/53"⟩, ⟨64, "DU/1995/417"⟩, ⟨64, "DU/1996/110"⟩, ⟨64, "DU/1996/189"⟩, ⟨64, "DU/1996/350"⟩, ⟨64, "DU/1996/703"⟩, ⟨64, "DU/1997/270"⟩, ⟨64, "DU/1997/348"⟩, ⟨64, "DU/1997/471"⟩, ⟨64, "DU/1997/752"⟩, ⟨64, "DU/1997/769"⟩, ⟨64, "DU/1997/934"⟩, ⟨64, "DU/1997/940"⟩, ⟨64, "DU/1998/668"⟩, ⟨64, "DU/1998/757"⟩, ⟨64, "DU/1999/532"⟩, ⟨64, "DU/2000/269"⟩, ⟨64, "DU/2000/552"⟩, ⟨64, "DU/2000/665"⟩, ⟨64, "DU/2000/1037"⟩, ⟨69, "DU/1996/367"⟩, ⟨69, "DU/1997/471"⟩, ⟨69, "DU/1997/604"⟩, ⟨69, "DU/1997/679"⟩, ⟨69, "DU/1997/769"⟩, ⟨69, "DU/1997/782"⟩, ⟨69, "DU/1998/607"⟩, ⟨69, "DU/1998/1118"⟩, ⟨69, "DU/1999/180"⟩, ⟨69, "DU/1999/636"⟩, ⟨69, "DU/1999/853"⟩, ⟨69, "DU/1999/931"⟩, ⟨69, "DU/1999/1255"⟩, ⟨69, "DU/2000/551"⟩, ⟨69, "DU/2000/580"⟩, ⟨69, "DU/2000/678"⟩, ⟨69, "DU/2000/1193"⟩, ⟨69, "DU/2000/1268"⟩, ⟨70, "DU/2000/136"⟩, ⟨70, "DU/2000/718"⟩, ⟨70, "DU/2000/816"⟩, ⟨70, "DU/2000/1158"⟩, ⟨70, "DU/1997/943"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1990/385"⟩, ⟨0, "DU/1992/314"⟩, ⟨0, "DU/1994/509"⟩, ⟨0, "DU/1996/34"⟩, ⟨0, "DU/1997/153"⟩, ⟨0, "DU/1997/590"⟩, ⟨0, "DU/1998/310"⟩, ⟨8, "DU/1997/590"⟩, ⟨11, "DU/1997/591"⟩, ⟨11, "DU/1999/934"⟩, ⟨22, "DU/1999/1178"⟩, ⟨64, "DU/1974/157"⟩, ⟨64, "DU/1974/231"⟩, ⟨64, "DU/1984/241"⟩, ⟨64, "DU/1988/324"⟩, ⟨64, "DU/1989/21"⟩, ⟨64, "DU/1989/175"⟩, ⟨64, "DU/1990/88"⟩, ⟨64, "DU/1990/464"⟩, ⟨64, "DU/1994/509"⟩, ⟨64, "DU/1997/643"⟩, ⟨64, "DU/1997/882"⟩, ⟨64, "DU/1997/944"⟩, ⟨64, "DU/2000/852"⟩, ⟨64, "DU/2000/1191"⟩, ⟨69, "DU/1994/25"⟩, ⟨69, "DU/1994/355"⟩, ⟨69, "DU/1994/421"⟩, ⟨69, "DU/1994/509"⟩, ⟨69, "DU/1995/163"⟩, ⟨69, "DU/1995/406"⟩, ⟨69, "DU/1997/751"⟩, ⟨69, "DU/1997/882"⟩, ⟨69, "DU/1998/1064"⟩, ⟨69, "DU/1985/137"⟩, ⟨70, "DU/1999/928"⟩, ⟨70, "DU/2000/489"⟩, ⟨70, "DU/2000/550"⟩, ⟨70, "DU/2000/852"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_1314

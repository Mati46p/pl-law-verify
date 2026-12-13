import PlLaw.Ext

/-! DU/2002/185: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_185
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1971/114" => .obowiazujacy
  | "DU/1981/124" => .uchylony
  | "DU/1982/125" => .obowiazujacy
  | "DU/1983/203" => .obowiazujacy
  | "DU/1983/35" => .uchylony
  | "DU/1984/275" => .uchylony
  | "DU/1985/100" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1986/193" => .obowiazujacy
  | "DU/1988/135" => .obowiazujacy
  | "DU/1988/324" => .uchylony
  | "DU/1989/180" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/297" => .uchylony
  | "DU/1990/422" => .obowiazujacy
  | "DU/1990/504" => .uchylony
  | "DU/1991/332" => .uchylony
  | "DU/1991/408" => .uchylony
  | "DU/1992/101" => .obowiazujacy
  | "DU/1993/127" => .obowiazujacy
  | "DU/1993/50" => .uchylony
  | "DU/1993/599" => .uchylony
  | "DU/1994/600" => .obowiazujacy
  | "DU/1994/670" => .uchylony
  | "DU/1995/231" => .uchylony
  | "DU/1995/702" => .obowiazujacy
  | "DU/1996/640" => .uchylony
  | "DU/1997/1104" => .uchylony
  | "DU/1997/349" => .obowiazujacy
  | "DU/1997/369" => .uchylony
  | "DU/1997/539" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/661" => .obowiazujacy
  | "DU/1997/677" => .uchylony
  | "DU/1997/722" => .uchylony
  | "DU/1997/724" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/779" => .obowiazujacy
  | "DU/1997/884" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/942" => .uchylony
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/1076" => .uchylony
  | "DU/1998/717" => .obowiazujacy
  | "DU/1998/905" => .obowiazujacy
  | "DU/1999/1100" => .uchylony
  | "DU/1999/1178" => .uchylony
  | "DU/1999/499" => .uchylony
  | "DU/1999/596" => .uchylony
  | "DU/1999/931" => .obowiazujacy
  | "DU/2000/1107" => .uchylony
  | "DU/2000/1228" => .obowiazujacy
  | "DU/2000/271" => .uchylony
  | "DU/2000/805" => .uchylony
  | "DU/2000/852" => .uchylony
  | "DU/2000/855" => .uchylony
  | "DU/2001/1081" => .uchylony
  | "DU/2001/1149" => .obowiazujacy
  | "DU/2001/1150" => .obowiazujacy
  | "DU/2001/1324" => .uchylony
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2001/1409" => .uchylony
  | "DU/2001/1438" => .obowiazujacy
  | "DU/2001/459" => .obowiazujacy
  | "DU/2001/580" => .uchylony
  | "DU/2001/639" => .obowiazujacy
  | "DU/2001/858" => .uchylony
  | "DU/2001/92" => .uchylony
  | "DU/2001/995" => .uchylony
  | "DU/2002/58" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1993/127"⟩, ⟨0, "DU/1995/702"⟩, ⟨0, "DU/1997/776"⟩, ⟨0, "DU/1997/926"⟩, ⟨0, "DU/1997/943"⟩, ⟨0, "DU/1998/905"⟩, ⟨0, "DU/2001/459"⟩, ⟨0, "DU/2001/639"⟩, ⟨0, "DU/2001/1150"⟩, ⟨51, "DU/1997/926"⟩, ⟨104, "DU/1990/179"⟩, ⟨107, "DU/1971/114"⟩, ⟨107, "DU/1982/125"⟩, ⟨107, "DU/1983/203"⟩, ⟨107, "DU/1985/60"⟩, ⟨107, "DU/1985/100"⟩, ⟨107, "DU/1986/193"⟩, ⟨107, "DU/1988/135"⟩, ⟨107, "DU/1989/180"⟩, ⟨107, "DU/1990/422"⟩, ⟨107, "DU/1992/101"⟩, ⟨107, "DU/1994/600"⟩, ⟨107, "DU/1995/29"⟩, ⟨107, "DU/1995/310"⟩, ⟨107, "DU/1997/349"⟩, ⟨107, "DU/1997/539"⟩, ⟨107, "DU/1997/602"⟩, ⟨107, "DU/1997/661"⟩, ⟨107, "DU/1997/724"⟩, ⟨107, "DU/1997/779"⟩, ⟨107, "DU/1997/884"⟩, ⟨107, "DU/1998/717"⟩, ⟨107, "DU/1999/931"⟩, ⟨107, "DU/2000/1228"⟩, ⟨107, "DU/2001/1149"⟩, ⟨107, "DU/2001/1371"⟩, ⟨107, "DU/2001/1438"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1993/50"⟩, ⟨0, "DU/1993/599"⟩, ⟨0, "DU/1994/670"⟩, ⟨0, "DU/1995/231"⟩, ⟨0, "DU/1996/640"⟩, ⟨0, "DU/1997/722"⟩, ⟨0, "DU/1997/1104"⟩, ⟨0, "DU/1998/1076"⟩, ⟨0, "DU/1999/499"⟩, ⟨0, "DU/1999/596"⟩, ⟨0, "DU/1999/1100"⟩, ⟨0, "DU/2000/805"⟩, ⟨0, "DU/2000/1107"⟩, ⟨0, "DU/2001/92"⟩, ⟨0, "DU/2001/580"⟩, ⟨0, "DU/2001/858"⟩, ⟨0, "DU/2001/995"⟩, ⟨0, "DU/2001/1324"⟩, ⟨104, "DU/2002/58"⟩, ⟨107, "DU/1981/124"⟩, ⟨107, "DU/1983/35"⟩, ⟨107, "DU/1984/275"⟩, ⟨107, "DU/1988/324"⟩, ⟨107, "DU/1990/297"⟩, ⟨107, "DU/1990/504"⟩, ⟨107, "DU/1991/332"⟩, ⟨107, "DU/1991/408"⟩, ⟨107, "DU/1997/369"⟩, ⟨107, "DU/1997/677"⟩, ⟨107, "DU/1997/942"⟩, ⟨107, "DU/1999/1178"⟩, ⟨107, "DU/2000/271"⟩, ⟨107, "DU/2000/852"⟩, ⟨107, "DU/2000/855"⟩, ⟨107, "DU/2001/1081"⟩, ⟨107, "DU/2001/1409"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_185

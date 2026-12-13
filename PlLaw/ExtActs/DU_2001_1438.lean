import PlLaw.Ext

/-! DU/2001/1438: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_1438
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
  | "DU/1990/297" => .uchylony
  | "DU/1990/422" => .obowiazujacy
  | "DU/1990/504" => .uchylony
  | "DU/1991/27" => .obowiazujacy
  | "DU/1991/332" => .uchylony
  | "DU/1991/408" => .uchylony
  | "DU/1992/101" => .obowiazujacy
  | "DU/1994/2" => .uchylony
  | "DU/1994/369" => .uchylony
  | "DU/1994/473" => .obowiazujacy
  | "DU/1994/600" => .obowiazujacy
  | "DU/1997/255" => .obowiazujacy
  | "DU/1997/349" => .obowiazujacy
  | "DU/1997/369" => .uchylony
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/539" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/661" => .obowiazujacy
  | "DU/1997/677" => .uchylony
  | "DU/1997/724" => .obowiazujacy
  | "DU/1997/774" => .uchylony
  | "DU/1997/779" => .obowiazujacy
  | "DU/1997/884" => .obowiazujacy
  | "DU/1997/942" => .uchylony
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/717" => .obowiazujacy
  | "DU/1999/1178" => .uchylony
  | "DU/1999/752" => .uchylony
  | "DU/1999/931" => .obowiazujacy
  | "DU/2000/1228" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/271" => .uchylony
  | "DU/2000/547" => .uchylony
  | "DU/2000/852" => .uchylony
  | "DU/2000/855" => .uchylony
  | "DU/2000/983" => .obowiazujacy
  | "DU/2001/1081" => .uchylony
  | "DU/2001/1149" => .obowiazujacy
  | "DU/2001/1350" => .uchylony
  | "DU/2001/1363" => .uchylony
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2001/1409" => .uchylony
  | "DU/2001/19" => .uchylony
  | "DU/2001/320" => .obowiazujacy
  | "DU/2001/452" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/27"⟩, ⟨0, "DU/1995/576"⟩, ⟨0, "DU/1998/668"⟩, ⟨0, "DU/2000/1189"⟩, ⟨0, "DU/2001/1089"⟩, ⟨5, "DU/2001/320"⟩, ⟨104, "DU/1998/668"⟩, ⟨104, "DU/2000/136"⟩, ⟨139, "DU/1971/114"⟩, ⟨139, "DU/1982/125"⟩, ⟨139, "DU/1983/203"⟩, ⟨139, "DU/1985/60"⟩, ⟨139, "DU/1985/100"⟩, ⟨139, "DU/1986/193"⟩, ⟨139, "DU/1988/135"⟩, ⟨139, "DU/1989/180"⟩, ⟨139, "DU/1990/422"⟩, ⟨139, "DU/1992/101"⟩, ⟨139, "DU/1994/600"⟩, ⟨139, "DU/1995/29"⟩, ⟨139, "DU/1995/310"⟩, ⟨139, "DU/1997/349"⟩, ⟨139, "DU/1997/539"⟩, ⟨139, "DU/1997/602"⟩, ⟨139, "DU/1997/661"⟩, ⟨139, "DU/1997/724"⟩, ⟨139, "DU/1997/779"⟩, ⟨139, "DU/1997/884"⟩, ⟨139, "DU/1998/717"⟩, ⟨139, "DU/1999/931"⟩, ⟨139, "DU/2000/1228"⟩, ⟨139, "DU/2001/1149"⟩, ⟨139, "DU/2001/1371"⟩, ⟨140, "DU/1994/473"⟩, ⟨140, "DU/1997/255"⟩, ⟨140, "DU/1997/484"⟩, ⟨140, "DU/1997/943"⟩, ⟨140, "DU/1998/668"⟩, ⟨140, "DU/2000/983"⟩, ⟨140, "DU/2001/320"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1997/369"⟩, ⟨5, "DU/1999/752"⟩, ⟨5, "DU/2001/1350"⟩, ⟨5, "DU/1997/369"⟩, ⟨104, "DU/1997/774"⟩, ⟨139, "DU/1981/124"⟩, ⟨139, "DU/1983/35"⟩, ⟨139, "DU/1984/275"⟩, ⟨139, "DU/1988/324"⟩, ⟨139, "DU/1990/297"⟩, ⟨139, "DU/1990/504"⟩, ⟨139, "DU/1991/332"⟩, ⟨139, "DU/1991/408"⟩, ⟨139, "DU/1997/369"⟩, ⟨139, "DU/1997/677"⟩, ⟨139, "DU/1997/942"⟩, ⟨139, "DU/1999/1178"⟩, ⟨139, "DU/2000/271"⟩, ⟨139, "DU/2000/852"⟩, ⟨139, "DU/2000/855"⟩, ⟨139, "DU/2001/1081"⟩, ⟨139, "DU/2001/1409"⟩, ⟨140, "DU/1994/2"⟩, ⟨140, "DU/1994/369"⟩, ⟨140, "DU/2000/547"⟩, ⟨140, "DU/2001/19"⟩, ⟨140, "DU/2001/452"⟩, ⟨140, "DU/2001/1363"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_1438
